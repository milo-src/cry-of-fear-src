"""Build a portable Russian function ledger from the saved Ghidra exports.

Only reads saved text/metadata. Does not execute or import game binaries.
Human reviews live in FUNCTION_CATALOG.txt, inside REVIEW blocks, and survive
regeneration. Optional --notes JSON files add structured analyst reviews.
"""

from __future__ import annotations

import argparse
from collections import Counter, defaultdict
import csv
import hashlib
import json
import os
from pathlib import Path
import re
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
CATALOG = ROOT / "decompiled/FUNCTION_CATALOG.txt"
MODULE_NAMES = {
    "server": "hl.dll — серверная игровая логика",
    "client": "client.dll — клиент, HUD, ввод, эффекты",
    "gameui": "GameUI.dll — меню и интерфейс",
    "engine": "hw.dll — движок",
    "opengl": "opengl32.dll — графическая DLL из исследованной установки",
    "vgui2": "vgui2.dll — библиотека интерфейса",
}
# Keep quoted text intact while removing comments, including URL-like strings.
TOKEN = re.compile(r'"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'|//[^\n]*|/\*.*?\*/', re.S)
CALL = re.compile(r"\b([A-Za-z_$][\w$]*(?:::[A-Za-z_$][\w$]*)*)\s*\(")
REVIEW = re.compile(r"^\[REVIEW ([\w]+:0x[0-9a-f]+)\]\n(.*?)^\[/REVIEW\]", re.M | re.S)
FUNCTION = re.compile(r"^\[FUNCTION (\w+:0x[0-9a-f]+)\]\n.*?^\[/FUNCTION\]", re.M | re.S)
WORKBOARD = re.compile(r"^\[WORKBOARD\]\n(.*?)^\[/WORKBOARD\]", re.M | re.S)
# Navigation groups use the analyst's subsystem field, not guessed semantics
# from binary strings. These labels describe where to read, not port readiness.
TOPICS = {
    "foundation": ("ABI и сущности", "abi, entity, callbacks, Use, Think, private data",
                   "Сверить engine callbacks и calling convention → описать private data → переносить lifecycle сущности. Вычисления map entities: analysis/server-calculation-resolvers/contract.md → analysis/server-calc-position/contract.md → analysis/server-calc-ratio/contract.md → analysis/server-calc-subvelocity/contract.md → analysis/server-calc-velocity-path/contract.md → analysis/server-calc-velocity-polar/contract.md → analysis/server-locus-alias/contract.md → analysis/server-locus-beam/contract.md → analysis/server-beam-lifecycle/contract.md → analysis/server-lightning/contract.md → analysis/server-laser/contract.md → analysis/server-sprite/contract.md → analysis/server-sprite-consumers/contract.md → analysis/server-tape-recorder/contract.md → analysis/server-env-shooter-shot/contract.md → analysis/server-gib-shooter-dispatch/contract.md → analysis/server-gib-shooter-lifecycle/contract.md → analysis/server-gib-collision/contract.md → analysis/server-pushable-foundation/contract.md → analysis/server-pushable-lifecycle/contract.md → analysis/server-breakable-damage/contract.md → analysis/server-explosion-lifecycle/contract.md → analysis/server-spark-shower/contract.md → analysis/server-environment-exports/contract.md → analysis/server-blood-lifecycle/contract.md → analysis/server-bubbling-lifecycle/contract.md → analysis/server-funnel-lifecycle/contract.md → analysis/server-env-sound/contract.md → analysis/server-ambient-routing/contract.md → analysis/server-ambient-lifecycle/contract.md → analysis/server-ambient-modulation/contract.md → analysis/server-speaker/contract.md → analysis/server-trigger-sound/contract.md → analysis/server-scene-brushes/contract.md → analysis/server-trainbutts/contract.md; числовой разбор, context lookup и порядок float операций сохранять по native.",
                   "Размеры структур, владение указателями, виртуальные слоты и сохранение полей.",
                   "analysis/abi/capture.json"),
    "doors": ("Двери, кнопки и взаимодействия", "door, дверь, button, unlock, ключ, Use",
              "Найти вход Use/Touch → guards и ключ → переход состояния → завершение и target. Ключи: analysis/server-inventory-key-use/contract.md; кнопки: analysis/server-button-dispatch/contract.md → analysis/server-button-lifecycle/contract.md → analysis/server-button-variants/contract.md → analysis/server-momentary-button-lifecycle/contract.md; межуровневые двери factory/configuration/save: analysis/server-interdoor-lifecycle/contract.md → Use/Unlock/transfer/end: analysis/server-interdoor-use-chain/contract.md; producer ending flags: analysis/server-ending-flags/contract.md (cof_ending, selector0/1/2, existing ending_exit1..5 consumer); сценарная смерть: analysis/server-scripted-player-kill/contract.md — trigger/manager authored links, shared targetname kill/fade, activator propagation ещё проверить; полный вентиль: analysis/server-valve-lifecycle/contract.md; головоломка пяти планок lifecycle: analysis/server-puzzle-bars-lifecycle/contract.md → BarCheck/Use: analysis/server-puzzle-bars/contract.md → кнопка/ввод/lifecycle: analysis/server-puzzle-bar-button/contract.md; статуи Use/lifecycle: analysis/server-statue-use/contract.md → команды/повороты/комбинация: analysis/server-statue-directions/contract.md → Spawn/keys/save/restore/completion: analysis/server-statue-lifecycle/contract.md → factories/exports/Precache/ObjectCaps: analysis/server-statue-foundation/contract.md → выбор анимаций: analysis/server-statue-sequence-selection/contract.md; маятник: analysis/server-pendulum-lifecycle/contract.md → analysis/server-pendulum-control/contract.md.",
              "Заблокированная дверь, повторное использование, окончание анимации, сюжетные ограничения.",
              "analysis/doors/review.md"),
    "inventory": ("Инвентарь и предметы", "inventory, item, slot, key, drop, combine",
                  "Сопоставить серверную команду, изменение слота, сообщение и обновление клиентской панели. Unlink/selection/weapon-box: analysis/server-inventory-release/contract.md; pending consumer и отмена выбора различаются. World/GUI drop и Create: analysis/server-inventory-drop/contract.md; GUI dispatcher/selector/text: analysis/server-inventory-dispatch/contract.md; combine/fullness/lookup: analysis/server-inventory-combine/contract.md; key-use/valve/button unlock: analysis/server-inventory-key-use/contract.md. Consumer drop marker666: analysis/server-entity-restore-cache/contract.md — snapshot/recreate выбранных world items, не обход inventory list.",
                  "Пустой/полный инвентарь, неверный слот, подбор/использование, перенос между картами.",
                  "analysis/inventory/behavior.md"),
    "movement": ("Движение, бег, прыжок и приседание", "movement, PM_Move, walk, run, sprint, jump, duck, dodge, движение, бег, прыжок",
                 "Начать с analysis/movement/overview.md → ввод/CL_CreateMove → серверные ограничения скорости → общий PM_Move → HUD/prediction. Формулы и offsets: analysis/movement/physics.md. Инвалидное кресло: analysis/server-wheelchair-lifecycle/contract.md → analysis/server-wheelchair-possession/contract.md → analysis/server-wheelchair-driving/contract.md → analysis/server-wheelchair-exit/contract.md.",
                 "Повторяемые usercmd, шаг времени, диагональ, ускорение/трение, onground, удержание прыжка, высота jh, приседание, падение; runtime parity пока не проверено.",
                 "analysis/movement/overview.md"),
    "vitals": ("HP, стамина и ограничения спринта", "health, HP, stamina, sprint, exhaustion, syringe, здоровье, стамина, выносливость",
               "Игрок: health/stamina fields → updater 0x100f4d70 → damage/healing → Health/Stamina сообщения → клиентский HUD. Общий damage core: analysis/server-monster-damage/contract.md; player armour/truncation остаётся отдельным caller. Вход смерти, suit queue и dual-viewmodel: analysis/server-player-death-entry/contract.md; Обычный PlayerDeathThink: analysis/server-player-death-think/contract.md — pDeathScene, deadline/latch, CustomDoc/VGUIMenu payload, FP торможение, framerate/effects/button и CancelThink с прямым вызовом из PreThink; scene owners/reset/client остаются; Сцена Sawer: analysis/server-thirdperson-interaction/contract.md — four read/OR/write death bits, HP0, Killed(scene entvars,1), ThirdPerson/CameraZoom и собственный save block; Урон Sawer: analysis/server-sawer-combat/contract.md — TraceAttack/AddMultiDamage, group9 flat skill damage, exact bits2 force/30%, skin gates и no-gib lifecycle; Taller: analysis/server-taller-combat/contract.md — event2 death bits|6/3a8/HP0/Killed(player entvars,1), event1 waitingToFall и view impulse; downstream/reset отдельно; Сценарный producer: analysis/server-scripted-player-kill/contract.md — cof_killplayer broadcast, m_iDeathBits OR, HP=0 и direct Killed(own entvars,1), связи 12 карт; reset/другие writers/consumers остаются; MP death100e9230 продолжена в analysis/server-player-multiplayer-death/contract.md → survival entity lifecycle/timer: analysis/server-survival-lifecycle/contract.md → coop game-over entity: analysis/server-coop-gameover/contract.md → multiplayer disconnect: analysis/server-coop-disconnect/contract.md → PlayerUse/CPR start/ThirdPerson: analysis/server-player-use-revive/contract.md → body/gait и weapon idle selection: analysis/server-player-animation-selector/contract.md → запрос по имени/deadlines/reset: analysis/server-player-animation-request/contract.md; дальнейший respawn/revive требует отдельных контрактов. Не смешивать HP и очередь лечения.",
               "Начало/конец спринта, истощение, восстановление стоя/сидя, Nightmare, смерть, лечебная очередь и сохранение.",
               "analysis/movement/health-stamina.md"),
    "ladders": ("Лестницы и карабканье руками", "ladder, climb, cof_ladder_manager, func_ladder, лестница, карабканье",
                "Сначала определить тип: func_ladder → PM; cof_ladder_manager → AttachCam/camera_model → анимации и forwardpressed/backpressed → topent/bottoment.",
                "Подъём/спуск, отпускание клавиш, разворот, начало/конец лестницы, занятый менеджер, восстановление камеры/флагов, отсутствующие endpoints.",
                "analysis/movement/ladders.md"),
    "combat": ("Оружие, урон и лечение", "weapon, damage, melee, ammo, morphine, syringe, здоровье",
               "Начать с analysis/server-spread-settings/contract.md → analysis/server-spread-application/contract.md: parser → binding → recovery/accumulator → equalization/cone/punch → mode/attack dispatch. Persistence/RNG: server-spread-callers → server-bullet-traces → server-monster-damage. Предметы: server-player-equipment → server-item-lifecycle → server-item-pickup → server-player-inventory / server-item-rules → server-inventory-removal; unlock-settings → server-unlock-callers → server-coop-stats-lifecycle (создание/Spawn; Use/RestartCampaign разобраны ранее) → server-unlock-actions / server-stats-score → server-stats-lifecycle → server-state-reader / server-state-restore → server-state-capture / server-state-lifecycle / server-map-equipment-parser (caller audit: server-state-reachability); гранаты: server-grenade-lifecycle → server-radius-damage → server-monster-damage. Конкретный Glock: analysis/server-glock-attacks/contract.md — primary/reload, native model-duration timers и shell; unlink/selection/pack: analysis/server-inventory-release/contract.md. Frame/reload completion/input dispatch: analysis/server-glock-frame/contract.md; CBookLaser: analysis/server-booklaser/contract.md (factory/lifecycle, continuous6pellet fire, cancellation, DWORD shooting persistence); CBookSimonSledgehammer: analysis/server-booksimon-sledgehammer/contract.md (factory/lifecycle, MonsterThink flare, animation execution, exact-bullet linked damage, owner death); CCrab: analysis/server-crab/contract.md (slower2/krypande lifecycle, melee punch and voices, impulse/pain/trace, bone-controller think; separate CGib ObjectCaps); Resource selectors: analysis/server-resource-selectors/contract.md (USE_TYPE diagnostic names; string-pool model/sound tail adapters and custom-or-default selection); CTriggerRelay: analysis/server-trigger-relay/contract.md (factory/export, triggerstate mapping, no-op Spawn, ObjectCaps callback, Save/Restore fields and Use dispatch/removal); Trigger change: analysis/server-trigger-change/contract.md (ChangeTarget/Value class ownership, single-result target/value mutation, locus, KeyValueData, Save/Restore); Patrol/TextWindow triggers: analysis/server-trigger-patrol-textwindow/contract.md (two-lookup patrol dispatch, path persistence, player fallback and TextWindow server/client bridge); OnSight trigger: analysis/server-trigger-onsight/contract.md (observer/target selection, range/FOV/LOS, state query and late edge latch); CDAudio entities: analysis/server-cdaudio-entities/contract.md (radius/Touch/Use, first-client cd command, late removal and bounded original engine audio bridge); CVar and MP3 boundaries: analysis/server-cvar-mp3-boundaries/contract.md (temporary setting/restore command ordering, stored character field, MP3 caps/export aliases); InOut occupancy: analysis/server-inout-occupancy/contract.md (sentinel registration/pruning, per-member enter/exit targets, control timing and persistence); Motion controls: analysis/server-motion-controls/contract.md (manager-created worker versus Point export, translation and rotation formulas, trigger direct writes, lifecycle and persistence); State watchers: analysis/server-state-watchers/contract.md (target-state cardinality, fresh getters and transitions, count changes and original threshold inequalities, watch parsing and persistence); Timer trigger: analysis/server-timer-trigger/contract.md (mutable PlayerTouch, local wall-clock diagnostics through ProFont and console, original removal order and CRT support); Cooperative interdoors: analysis/server-coop-interdoors/contract.md (configuration and persistence, transition sequences, locked/disabled gates, music queue, model bounds and original callbacks); Cutscene models: analysis/server-cutscene-model/contract.md (30 animation keys, original counter quirks, 33 persisted slots, model lifecycle and exact animation sequencing); Weapon persistence: analysis/server-weapon-persistence/contract.md (15 Save/Restore pairs, native descriptors and original serialization quirks); Rifle controls: analysis/server-rifle-controls/contract.md (reload callbacks, zoom chain, brass/melee/scripted controls) → analysis/server-rifle-frame-attack/contract.md (full native Frame/Primary/Reload; corrected JustJumped descriptor10218c98; runtime parity open); Revolver controls: analysis/server-revolver-controls/contract.md (cylinder reload/insertion frame, aim, melee/scripted callbacks and native identity/ABI); Shotgun controls: analysis/server-shotgun-controls/contract.md (per-shell frame, aim, shell/melee/scripted callbacks and native identity/ABI); Switchblade controls: analysis/server-switchblade-controls/contract.md (stances, attacks, blood body, animation quirks, trace refinement and native class aliases); Syringe controls: analysis/server-syringe-controls/contract.md (factory, lifecycle, animation deadlines and deferred self/other healing links); M16 controls: analysis/server-m16-controls/contract.md (original CM16 firing, burst, aiming, frame and factory alias controls); Lantern and Flier completion: analysis/server-lantern-flier-completion/contract.md (original Lantern methods and remaining Flier motion, directional animation and sound helpers); Original Flashlight and flare boundaries: analysis/server-flashlight-flare-boundaries/contract.md (weapon lifecycle, frame animations, melee/toggle, Ammo ownership, exact native timers and flare sender); Stranger player effect: analysis/server-stranger-player-effect/contract.md (proximity fade, shared heartbeat latch, timer and damage); Stranger: analysis/server-stranger/contract.md (CStranger animation events, enemy/player flag, voice-loop stop, damage and spawn); Spitter: analysis/server-spitter/contract.md (CSpitter dormant activation, projectile Think, damage/death, persistence and uncatalogued sound helper); Slowerstuck: analysis/server-slowerstuck/contract.md (CSlowerstuck fixed hull, zero yaw, custom death/TakeDamage, inherited TraceAttack/Think); Zombie/slower: analysis/server-zombie-slower/contract.md (CZombie dual exports, native melee/damage/Think and uncatalogued head-burst helper); Sewer boss: analysis/server-sewerboss/contract.md (CSewerboss shock-only damage, electrocution timer, save/restore, melee and lifecycle); Crazy/saw monsters: analysis/server-crazy-saw-monsters/contract.md (CRCrazy/CSawCrazy/CSawrunner native attacks, damage, lifecycle, sounds; SawTouch binding unresolved); Roof boss: analysis/server-roofboss/contract.md (Boss/Head/Target identity, native Think/tracking/collision, lifecycle/resources and persistence; unindexed1006a220 unresolved); Faceless and Faster monsters: analysis/server-faceless-faster/contract.md (native class identity, sounds, attack events, damage, variant valve drop, death and original head-impact quirks); Developer commentary and door view: analysis/server-commentary-doorview/contract.md (full commentary start/eligibility/end callbacks, volume and state cleanup, model lifecycle and text-only door view callback); world drop: analysis/server-inventory-drop/contract.md. Concrete Glock actions: analysis/server-glock-actions/contract.md; enter-iron и descriptor parser: analysis/server-glock-iron-entry/contract.md; полный отложенный WeaponMelee/vocal/recoil: analysis/server-weapon-melee/contract.md; Glock Deploy/Holster/ItemInfo/taclight и generic DefaultDeploy: analysis/server-glock-deploy/contract.md; persistence/KeyValue/CurWeapon/guards: analysis/server-glock-persistence-sync/contract.md; suicide/taclight/hint: analysis/server-glock-suicide-taclight/contract.md → death/suit/dual-viewmodel: analysis/server-player-death-entry/contract.md → ordinary PlayerDeathThink: analysis/server-player-death-think/contract.md → ladder/MDL camera creation, StartNextAnimation и wheelchair chr=1: analysis/server-camera-cutscene/contract.md → MDLCutscene factory/Spawn/KeyValue/persistence/GetTargetEnt: analysis/server-cutscene-lifecycle/contract.md (animation13/count asymmetry) → client AttachCam hook/decode/reset: analysis/client-camera-attach/contract.md (original 3-byte wire / ignored bad-read) → studio attachment A0/A1/A3 и bounded view cache/SetViewAngles, VectorAngles и CoopCamAnim: analysis/client-camera-view/contract.md (mode reset, не доказанная интерполяция) → strangle controller/player/boss/HealthCap/input mask и original camera model: analysis/server-strangle-scene/contract.md → client attack down/up и server scene.button, P21d4 heal queue / P435 low gate: analysis/scene-attack-input/contract.md (3 native-only callbacks не входят в C-счётчик; detach/reset/map cleanup остаются) → PVS/PAS view selection и legacy spectator callbacks: analysis/server-visibility-spectator/contract.md (engine sets/transport, прочие input producers, map cleanup и lifetime отдельно; camera_model own methods: server-entity-lifecycle) → multiplayer death/ThirdPerson/survival factory: analysis/server-player-multiplayer-death/contract.md → survival entity lifecycle/timer: analysis/server-survival-lifecycle/contract.md → coop game-over entity: analysis/server-coop-gameover/contract.md → multiplayer disconnect: analysis/server-coop-disconnect/contract.md → PlayerUse/CPR start/ThirdPerson: analysis/server-player-use-revive/contract.md → body/gait и weapon idle selection: analysis/server-player-animation-selector/contract.md → запрос по имени/deadlines/reset: analysis/server-player-animation-request/contract.md. Фотоаппарат: analysis/server-camera-photo/contract.md — PrimaryAttack, network/timers, ray/area freeze и map aliases; analysis/server-camera-lifecycle/contract.md — Spawn/Precache/Deploy/Holster/Info и idle. analysis/server-camera-frame/contract.md — полный ItemPostFrame10026db0, jump/motion animation и concrete shared caller1cc; runtime/model и другие callers отдельно. Кувалда: analysis/server-sledgehammer/contract.md — factory/export/lifecycle, primary stamina gate и delayed player Think, jump/motion frame и idle; полный hit callback100e7da0: analysis/server-sledgehammer-hit/contract.md — trace32/debit8/damage mask0d001000/sound/shake ABI; scheduler/derived/engine dependencies отдельно. Топор: analysis/server-axe/contract.md — lifecycle, primary0.26/duration, jump/motion и random idle RNG без анимации; полный native hit100e6bc0: analysis/server-axe-hit/contract.md — trace40/float skill/pitch RNG/one-two shake; engine/derived/scheduler dependencies отдельно. Дубинка/hammer alias: analysis/server-nightstick/contract.md — shared factory/lifecycle, primary three sequences→one hit100e7140, random idle и motion. Hits/dual launch: analysis/server-nightstick-hit/contract.md — три callbacks, trace32, recoil, skill damage, эффекты и delayed events; полный right frame/routes/helpers: analysis/server-dual-frame/contract.md — deferred/idle/sound, DualAnim wire, factory; общий ItemPostFrame: analysis/server-dual-item-frame/contract.md — inventory/right ordering, flare/phone/SMS, recovery/cone и AL predicate; phone text: analysis/server-dual-sms/contract.md — language/line selection, oversized-counter bug, unconditional ProFont fanout и отсутствие mobile suppression; VP70: analysis/server-dual-vp70/contract.md — launcher/полный shot, bullet ABI, clip sync, interval/model tables и deferred overwrite; Spawn/Precache/Deploy/ammo import: analysis/server-dual-deploy/contract.md — iuser IDs, Glock skill ints, right idle fields, last-match clip и flare; right factory/Spawn/Save/Restore: analysis/server-dual-right-lifecycle/contract.md — 18 descriptors, relative-time durations, DWORD loop flag и owner omission; main Holster/CanHolster/Save/Restore: analysis/server-dual-holster-save/contract.md — две animation tables, flare scheduler/final timer overwrite и 7 descriptors; ThrowRemove/FlareRedeploy: analysis/server-dual-flare-cleanup/contract.md — selection→quick slots→GUI/unlink→deferred removal, exact redeploy timers и six-head predicate; dual flare action/Ignite: analysis/server-dual-flare-ignite/contract.md — mode0 gate, scheduler order, sk_flare_burn_time, sounds/Particle; world throw: analysis/server-flare-world-throw/contract.md — partial ClientCommand throwflare, два launch paths/trace10, повторный Spawn/owner/expiry, ammo/WpnInfo/velocity; world lifecycle: analysis/server-flare-world-lifecycle/contract.md — Spawn/FlareThink/Precache/ObjectCaps, owner gate, strict expiry, ground pickup и пять Particle; animation bridge: analysis/flare-animation-bridge/contract.md — standalone Holster/PrimaryAttack, original mdl sequences7/8 event5051→client ServerCmd→throwflare; Spawn defaultAmmo использует frags168 (исправление прежнего health); standalone delayed: analysis/server-flare-delayed-actions/contract.md — Ignite/ThrowRemove/Redeploy, player bit gate/Particle, inventory cleanup и primary deadline differences; standalone frame: analysis/server-flare-item-frame/contract.md — motion sequences/duration ABI, expiry ammo/Particle/Redeploy без ammo gate, sound/player bit и shared frame; standalone hand actions: analysis/server-flare-hand-actions/contract.md — Deploy first-draw/Particle/WORD1f8 reset, secondary player scheduler/trace preview→WeaponMelee, zero-duration idle; flare metadata/save: analysis/server-flare-descriptor-save/contract.md — ItemInfo flags untouched, overlapping native bool/time fields, 24 shared slots и rules(P,W)/self-extract ABI; rules/flare tail: analysis/server-rules-next-weapon/contract.md — SP/MP same-weight/best policy, deferred switch P2538, separate fidget RNG и все118 checked slots reviewed; pending consumer/camera producer: analysis/player-pending-weapon-consumer/contract.md — partial PostThink100edf36..100ee067, swap-before-Deploy/ignored failure/clear waiting, camera AL→global latch; далее полнота PostThink/cancellation/pending persistence, остальные W1f9/W1fa/global10226477 writers, client Aurora/renderfx, global-instance save caller, upstream iuser/другие state writers, остальные concrete dual attacks и cancellation. Затем прочие derived атаки, боеприпас/урон/лечение, анимация и сообщение.",
               "Числовые аргументы урона/дальности, cooldown, расход предмета, режимы и отказ действия.", ""),
    "monsters": ("Монстры и создание NPC", "monster, AI, spawn, schedule, task, boss",
                 "Начать с analysis/server-monster-scheduler/contract.md → state/navigation → analysis/server-monster-pathfinding/contract.md. Продолжение: server-graph-helpers → server-graph-lifecycle → server-graph-precompute → server-graph-ordering → server-graph-entities → server-graph-builder. Анимация: server-animation-state → named sequence/yaw hook: server-monster-named-sequence → server-studio-controls → server-studio-events → server-monster-events → server-cinematic-lifecycle; эффекты server-event-effects, реплики server-sentence-groups → server-sentence-lifecycle, слуховой пул server-sound-entity → consumers/producers server-monster-senses → RunAI/AI triggers server-monster-hearing → Look/box/cone/BookSimon count server-monster-sight; lifecycle/init/MonsterThink: server-monster-initialization → concrete Generic/chest-code: server-generic-monster-lifecycle → shared virtual hooks: server-monster-shared-hooks → health ratio/AI diagnostics/stubs: server-monster-diagnostics-hooks → CHeadCrab leap/combat: server-headcrab-leap-combat → lifecycle/sounds/geometry/damage: server-headcrab-lifecycle; concrete Move/step: server-monster-movement; route advance/stop/threshold и flying execution: server-monster-route-execution → ближайший доступный маршрут: server-monster-nearest-route → four-corner ground probe: server-monster-ground-probe; flying probe/bank/yaw/local move/event/contents: server-flying-monster-behavior → concrete CFlier lifecycle/sounds: server-flier-lifecycle → attack/schedule/task policy: server-flier-combat → animation/projectile lifecycle: server-flier-projectile → concrete movement/tasks: server-flier-tasks-movement → concrete damage/death/native thunks: server-flier-death-damage; CWheelchair lifecycle/persistence → possession/damage/death → driving/animation → exit markers: server-wheelchair-lifecycle → server-wheelchair-possession → server-wheelchair-driving → server-wheelchair-exit; squad slots/member/enemy/recruit: server-squad-coordination → overrides/persistence/friendly-fire: server-squad-lifecycle → base CheckEnemy/conditions: server-monster-enemy-assessment → enemy/aim/yaw/sound/readiness: server-monster-attack-policy; hint/cover/enemy history/loot: server-monster-decisions; route completion/doors/реплики: server-monster-controls; melee hull trace / point view-cone: server-monster-melee-geometry; Sawer attack → постановочная смерть: analysis/server-thirdperson-interaction/contract.md — CChainsawBoss event creator, CThirdPersonInteraction double Spawn/actors/events/blood/camera/save и original chainsawguy2 model events; AI/cleanup/client остаются; Sawer combat: analysis/server-sawer-combat/contract.md — own Spawn/Think/Precache/Killed, hitgroup tables, counter50/70/120, eye skin/activity и original chainsawguy events; inherited AI/persistence/runtime остаются; Taller: analysis/server-taller-combat/contract.md — attack/stamp/step events, player knockdown/death flags, multiplayer last-hit trace, requested/selected activity, own lifecycle и original taller model; player reset/inherited AI/runtime остаются; общие TraceAttack/TakeDamage/dead/force: server-monster-damage → Killed/TraceBleed/gib: server-monster-death → выбор death/flinch activity: server-monster-death-activity → политика/создание gib: server-monster-gib-policy → generic/sticky producers (достижимость не подтверждена): server-monster-gore-creation → server-derived-death → server-monster-groups → server-follower-behavior → server-follower-gates / server-follower-tasks / server-follower-speech-policy → server-follower-initialization / server-follower-schedule-io / server-follower-runtime-helpers. Базовые damage/death/decal/FVisible и vector helpers: analysis/server-entity-damage-visibility/contract.md. CDoctorBoss: analysis/server-doctor-boss-support/contract.md — export/factory/RTTI, inherited event/keys, pain cooldown, box activity classifier, Killed target/remove и precache; activity/decisions/damage: analysis/server-doctor-boss-decision/contract.md — 23 mappings/26 original model records, named activity duration, RNG/global idle counter, iuser2 damage gate; полный Think: analysis/server-doctor-boss-think/contract.md — strict reload/fire, bone9 vs attachment1, positive jitter, damage stored target, mydlight и camera bone-controller gate; lifecycle: analysis/server-doctor-boss-lifecycle/contract.md — Spawn/player-init118 (неUse), Helper damage→owner health, no-op death, Shoot TraceAttack cooldown/box/activity→permit→damage→blood, inherited save bindings; selector/map/skill bridge: analysis/server-doctor-weapon-selection/contract.md — Set Use→first-player5b0, Trigger Use→target/message, two original BSPs box/selector values и3 existing skill writers; далее helper owner/spawn callers, remaining permit/selector/skill writers, initial/reset/save extras иraw-target/global counter lifetime. Не путать activity B214 с pev.sequence.",
                 "Think/AI по конкретной vtable, условия создания, расписания, маршруты, кеш/граф и переходы жив/мёртв.", "analysis/server-monster-pathfinding/contract.md"),
    "saving": ("Сохранения и жизненный цикл игрока", "save, restore, death, revive, respawn",
               "Типизировать таблицу полей → формат чтения/записи → восстановление ссылок и состояния игрока. Native inherited Delay/Toggle persistence и state/wait accessors: analysis/server-toggle-persistence/contract.md; общий serializer: analysis/server-serializer/contract.md. World-item cache: analysis/server-entity-restore-cache/contract.md — cof_entityrestore, 50 записей вplayer, armorvalue666 world scan, clip−666, восстановление с очисткой даже приfailure и дополнительным weapon Spawn; cache save/reset/map callers остаются отдельно. Сюжетные flags: analysis/server-ending-flags/contract.md — cof_ending broadcast RoofBossKilled/GivenP345/DeliveredPackage, authored managers и связь с InterDoor/Credits; reset/save/alias/latejoin/event reachability остаются.",
               "Отсутствующие/неизвестные поля, ссылки на сущности, смерть, загрузка и совместимость формата.", ""),
    "chat": ("Текстовый чат", "chat, say, say_team, SayText, messagemode",
             "Ввод → серверная маршрутизация → формат сообщения → клиентские строки, прокрутка и срок показа.",
             "Предел длины, режим чата, получатели, фильтрация, истечение строки и закрытие ввода.",
             "analysis/ui/chat-server.md"),
    "voice": ("Голосовая связь", "voice, vban, mute, VoiceMask, ReqState, sv_alltalk",
              "Регистрация сообщений → состояние клиента → ban/allow masks → разрешение listener/speaker.",
              "Диапазон клиента, mute, sv_alltalk, смена маски; захват/кодек звука этим разбором не восстановлены.", ""),
    "menu": ("Игровые меню и диалоги", "menu, VGUIMenu, dialog, puzzle, pause",
             "Найти сообщение/command → нужную панель → обработчик кнопки → серверный ответ и закрытие.",
             "Различия client VGUI и GameUI, номера панелей, захват ввода, повторное открытие и уничтожение.",
             "analysis/menu/vgui.md"),
    "options": ("Настройки", "options, cvar, video, audio, settings",
                "Чтение значения → виджет → apply/reset → фактический cvar/команда.",
                "Диапазоны, дефолты, отмена изменений, жизненный цикл панели и перезапуск, если требуется.",
                "analysis/ui/options.md"),
    "console": ("Консоль", "console, GameConsole, print, history, command",
                "Создание интерфейса → показ/скрытие → ввод/история → выполнение и вывод.",
                "Отдельно различать Hide, Clear и Show; владение текстом, focus и autocomplete.",
                "analysis/ui/console.md"),
    "input": ("Ввод и элементы управления", "input, key, mouse, keyboard, controls, button",
              "Маршрутизатор события → состояние панели/игрока → действие; отделить UI widget от игровой команды.",
              "Нажатие/отпускание, повтор, переключение меню, блокировка gameplay и соответствие key codes.",
              "analysis/ui/controls.md"),
    "hud": ("HUD и клиентские сообщения", "HUD, message, health, stamina, status",
            "Регистрация → декодирование payload → состояние → Draw/Redraw/Reset.",
            "Длины и типы полей, порядок байтов, видимость, разрешение экрана и сброс при карте.",
            "analysis/ui/hud.md"),
    "graphics": ("Рендер и шейдеры", "render, graphics, OpenGL, Cg, water, shader",
                 "Определить точку в кадре → необходимые состояния/ресурсы → draw → восстановление состояния.",
                 "ABI графических callbacks, форматы текстур, состояние GL, зависимости pass и владение ресурсами.",
                 "analysis/graphics/client-renderer.md"),
    "lighting": ("Освещение", "light, flashlight, lightmap, attenuation",
                 "Источник/сообщение света → параметры и область влияния → lightmap/динамический проход.",
                 "Координаты, радиус, затухание, гамма, выключение/удаление и обновление текстур.",
                 "analysis/graphics/lighting.md"),
    "weather": ("Туман, дождь и погода", "fog, rain, weather, particle",
                "Brush fogfield: analysis/server-fogfield/contract.md — factory/Spawn/Use/Think → sprite attempts → classname sphere gate → analysis/server-entity-fade/contract.md (полные fade state machine и отдельное прямое monster removal). Остальные entity/wire-поля связать с клиентским состоянием и временем жизни эффекта.",
                "Включение/выключение, масштаб параметров, границы области, утечки и сброс при смене карты.",
                "analysis/graphics/weather.md"),
    "models": ("Модели и анимация", "model, animation, sequence, bounds",
               "Сервер: analysis/server-animation-state/contract.md → общая named sequence/yaw hook: analysis/server-monster-named-sequence/contract.md → analysis/server-studio-controls/contract.md → analysis/server-studio-events/contract.md → analysis/server-monster-events/contract.md; player body/gait/weapon idle: analysis/server-player-animation-selector/contract.md → запрос по имени/deadlines/reset: analysis/server-player-animation-request/contract.md; клиентский draw разобран отдельно в analysis/graphics/studio-existing-audit.md.",
               "Sequence/activity, native model layout, controller/blending, события, bounds, engine attachments и время жизни модели.", "analysis/server-studio-controls/contract.md"),
    "camera": ("Камера и вид игрока", "camera, refdef, view, cutscene, FOV",
               "Входной режим → origin/angles/FOV → ограничения → возврат обычного управления.",
               "Переходы режимов, интерполяция, столкновения, сохранение и восстановление управления.", ""),
    "assets": ("Шрифты и UI-ресурсы", "font, glyph, texture, bitmap, asset, resource",
               "Загрузка → метрики/геометрия → отрисовка → кэш и уничтожение.",
               "Кодировка, alpha, размеры, владение буферами и повторная загрузка.",
               "analysis/menu/fonts.md"),
    "audio": ("Звук и музыка", "sound, music, sentence, volume, wav",
              "Sentence groups → analysis/server-sentence-lifecycle/contract.md: suit/radio, comparator, HudText. AI sound pool: analysis/server-sound-entity/contract.md → analysis/server-monster-senses/contract.md; precache/materials: analysis/server-resource-precache/contract.md. Субтитры: analysis/server-subtitle-multiple-lifecycle/contract.md → server-subtitle-multiple-keyvalue/contract.md: lifecycle и64 ключа, native overlap time32/current index. Телефонные звонки: analysis/server-phone-call-lifecycle/contract.md → server-phone-call-keyvalue/contract.md → server-phone-call-callbacks/contract.md: factory,65 ключей, Wait/Change/End, save/restore. Subtitle_main: analysis/server-subtitle-main-lifecycle/contract.md → server-subtitle-playback/contract.md; анимации: analysis/server-weapon-animation/contract.md. CMobile: analysis/server-mobile-lifecycle/contract.md → server-mobile-actions/contract.md → server-mobile-frame/contract.md (frame, SMS, camera guard); удар: analysis/server-punch-resolution/contract.md (dual delegate,32-unit trace,8-corner hull fallback). Map-trigger/SMS/player callbacks: analysis/server-mobile-player-state/contract.md. Skill sources: analysis/server-skill-refresh/contract.md (111 ordered reads,101 float slots); прочие producers/config execution/runtime значения отдельно. Музыка: analysis/graphics/music-server-protocol.md.",
              "Отсутствующий ресурс, sentence lookup, расход pool до EmitSound, zero-index asymmetry, sentinel/length guards, ready/mode между картами.", "analysis/server-sentence-groups/contract.md"),
    "world": ("Мир, запуск карты и ресурсы", "worldspawn, world, precache, bootstrap, bodyque, ammo, lightstyle, decal",
              "analysis/server-booksimon-trigger/contract.md: armed trigger factory/Spawn/Touch, named spawn resolution, consumption and wheelchair possession links; затем analysis/server-booksimon-think/contract.md: complete local Think, wheelchair targeting, appear/idle/disappear, exact bullet/audio/muzzle/yaw paths; затем analysis/server-booksimon-combat/contract.md: exact damage/knockback, target redirection, integer budget, SetActivity unreachable branch and attack gates; затем analysis/server-booksimon-lifecycle/contract.md: Book Simon factory/spawn/use, weapon setup, boss ownership, sequence deadline and seven save fields; затем analysis/world-settings-model-bridge/contract.md: full 24 world keys, nosimon order dependence, slot-model to client MPModel/fingers cache invalidation; затем analysis/server-client-admission/contract.md: connection/count gate, name sanitation/logging, forced MP slot models, kill deadline and file-consistency callbacks; затем analysis/server-delta-baseline/contract.md: baseline inline bounds/byte render conversion, custom/entity/player delta callbacks, shared-cache mismatch, hull/weapon/OOB callbacks; затем analysis/server-fullpack/contract.md: full entity packing/PVS/group, CmdStart/End/custom cmd/seed2288, PlayerByIndex; затем analysis/server-clientdata/contract.md: UpdateClientData base/weapon tail, conditional untouched fields, physics string и CoF extra1dc с client prediction corroboration (engine allocation/zeroing/delta отдельно); затем analysis/player-role-mp5/contract.md: extra1dc role chain от client startup/donatorcheck через cmd+34/P+c4, CMP5Ammo factory/Spawn/Precache/30-round AddAmmo и различие MP5 weapon removal/ammo replacement (Steam runtime/transport/callers118 отдельно); затем analysis/server-mp5-lifecycle/contract.md: CMp5 factory/Spawn/ItemInfo/Deploy/Holster/Idle, clip−666/frags/custom scripts, metadata cap300 против pickup90 и idle model/sequence ABI; analysis/server-mp5-aim-melee/contract.md: enter/exit IronSights, CameraZoom350, vuser2.x, script повторные lookup, pressed22b0 bit40 toggle и отложенный WeaponMelee; analysis/server-mp5-frame/contract.md: полный1005ab10/отпускание/reload/scripted/jump/run порядок и chain index1005c390=1 (неItemInfo.iSlot4); analysis/server-mp5-scripted/contract.md: begin1005bf40/cancel1005c0c0/shot1005c1b0 полностью, EAT307/death-call/vector/SFX/empty tail ABI; analysis/server-mp5-precache-reload/contract.md: полный Precache1005b2e0/resource wrappers и Reload1005bb60/deferred iron/clip reset/model-derived timer, 3.0 аргумент не используется; analysis/server-mp5-primary/contract.md: полный PrimaryAttack1005b400, water/empty, shell/messages/events, recoil/bullet/loop и last-clip cooldown1 вместо0.06; analysis/server-mp5-mode-persistence/contract.md: cof_mp5modesaverestore/type health selector, rules float clip/reserve cache, Create-before-player restore, 3 native entity exports; analysis/server-real-camera/contract.md: real_camera/view_point factories/Spawn/exports, first-player binding, GetBonePosition bone2→fuser1–3, camera-before-weapon ItemPostFrame и sequence reset/error ABI; analysis/server-player-frame-utilities/contract.md: ItemPreFrame deadline/virtual154, illumination weaponFlash clamp, inventorycheck no-op, dualweapon ID switch, dynamic Steam predicate, spawn state2/sphere128 и CDeadHEV pose/factory/Spawn/export; analysis/server-player-spawn-selection/contract.md: EntSelectSpawnPoint numbered coop→rules fallback/cache, DM occupied-point damage300, cof_spawnpointonoff iuser1/flag teleport, Spawn/RTTI/factories/master state и7 exports; analysis/server-player-placement-restore/contract.md: rules placement/MP target output и полный Restore100f14c0, no-landmark view overwrite, hull/physics/jump/music/deferred timers, reader failure side effects; analysis/server-player-state-hooks/contract.md: Precache/14 ammo mirrors, TraceAttack hitgroup scale и8/9 constant damage, score forwarding/no-op, TeamID/Classify/prone flag, Save EAX/post-write lock clear; analysis/server-player-environment/contract.md: WaterMove/drown recovery,8 timed-damage counters,Geiger suit/delta/random reset,world-entvars adapter,TE_BUBBLES PAS/water-height bisection,train HUD ratio; analysis/server-player-prethink-effects/contract.md: global kick latches/10 accuracy bands beforedecay,ThirdPerson reset,respawn reload/Spawn,vomit Particle/voices,low-health selection,rifle/player GetClassPtr reuse/failure ABI; analysis/server-vp70-burst/contract.md: VP70 event→Shoot→burst Think, prior AccuracyVector despite kick increment, shell/Particle/bullet/sound order, melee player scheduler, aim toggle/random idle/Holster/factory exports; analysis/server-vp70-lifecycle/contract.md: VP70 Spawn/Precache/ItemInfo/Deploy, deferred iron Reload, enter/exit messages, full derived ItemPostFrame jump/sprint and random-idle binding, separate idle noop; analysis/server-vp70-special-ammo/contract.md: VP70 Begin/End/SuicideShot→Killed/PlaySFX,inventory index1 (не capability),ammo pickup18/cap54-or180,factory/export/Spawn/Precache; analysis/server-dual-reload/contract.md: virtual1c0 cwd gate, delayed Left/Right transfer cap15/8/8,AL ID predicate и getcwd260 forwarder; single VP70 skill source уже server-skill-refresh; analysis/server-dual-lifecycle/contract.md: flashlight action/ItemInfo/Idle/three sequence tables/predicate/export,ID10/13 idle no deadline refresh; analysis/server-dual-deferred-actions/contract.md: phone Think vs event8/9,switchblade player Think both hands,branch Think/event10,four conditional wrappers; analysis/server-player-branch-knife/contract.md: four full player hits resolved,branch40/knife32,variant damage/view/counter differences,trace and decal policy; analysis/server-dual-pistol-shots/contract.md: Glock/P345/revolver full shots,stable mode snapshot,asymmetric dry/water timers,bullet17-DWORD ABI/debit/sync/animation order,seq3 revolver; analysis/server-famas-lifecycle/contract.md: FAMAS creation/melee/iron-edge/idle/suicide/chain index full static bodies; flare10031ab0 already closed by server-dual-flare-ignite and cleanup10036100 by server-dual-flare-cleanup (not pending); analysis/server-famas-frame/contract.md: FAMAS Deploy/ItemInfo/Holster/random-idle/Enter/Exit/ItemPostFrame closed,exact state order and fixed sprint-exit timers; analysis/server-famas-fire-reload/contract.md: Primary/Reload fully refined,water/empty/loaded ordering,integer damage15,ID23 reserve-free refill,ignored2.5/3.6 durations; analysis/server-player-pushback/contract.md: MeleePushBack fully refined,sphere40 saved eyes,no local facing/LOS filter,single15 stamina debit,class-specific alive/damage and volume-dependent impulse; analysis/server-ammo-derived/contract.md: nine ammo chains closed,44 new entries; fixed quantity/carry policy,shotgun message/iuser1 special path,exact CP1251 name pointers; analysis/server-g43-lifecycle/contract.md:15 G43 lifecycle/action entries closed,clip-dependent animations,MP player model,Holster iron reset and double1.05 delay,m16_melee player sequence; analysis/server-g43-frame/contract.md:3 G43 iron/frame entries closed,pending reload before release/special states,hold-release edge masks,script/FOV byte conversion,actual model-duration sprint exit; analysis/server-g43-fire-reload/contract.md: Primary/Reload refined,pressed-edge attack,water/empty shared click,skill damage writer,discard magazine and reserve debit,model-derived reload timing; analysis/server-action-weapon/contract.md:11 CAction entries closed,manual/default deploy split,frags integer idle dispatch vs exact frame checks,state20 cooldown,ID17 shared Idle routing; analysis/server-player-action-routing/contract.md: scoped PostThink water/run/punch producers, callback scheduling, BOOL inventory lookup versus saved return-item pointer, head-only eligibility, mode guard/write mismatch; analysis/server-player-knockdown/contract.md: pain helper closed,PostThink fall/land/lie/SP-MP recovery and pending-item ranges refined,v_angle74/fuser3+260 corrected,existing punch-resolution linked; analysis/server-bar-shoot/contract.md:7 CBarShoot entries closed,always sparks/ricochet,strict cooldown/nonrepeat voice and recipient/deadline ordering; known three P2538 direct writers linked to pending-item consumer (not new reviews); analysis/server-boat-boarding/contract.md:5 CBoat boarding/exit/sequence bodies closed,scheduled freeze/fade/message/handle ordering,last matching sphere exit selected,music one-shot and integer coordinate conversion; analysis/server-boat-motion/contract.md:4 CBoat Think/row/stub bodies closed,independent water samples/no-op transitions,strict damping/caps and Ripple RNG/payload ordering,last-notified exit114,fixed event window and asymmetric row timers; correction10023030/70 are Save/Restore leads; analysis/server-boat-steering/contract.md:3 CBoat factory/turn entries closed and bounded boatdisembark/boatup/boatdown/boatleft/boatright command links,serial-valid handle vs private pointer distinction,always angular±0.25/vector cap20/animation timer0.2 and latch5 retention; analysis/server-boat-lifecycle/contract.md:6 full lifecycle/event/save/restore/sequence-bbox bodies,Spawn fixed hull/resource chain,animation event3 row sound and conditional quarter-volume,4 FIELD_TIME child descriptors and inherited state,EAX/error propagation; analysis/server-boat-markers/contract.md:6 marker factory/Spawn/export entries,dc allocation and failure/reuse semantics,RTTI slots,exports393/394,true5-byte thunks,solid0/effects128,copy shared vector to v_angle not angles and preserve map exit metadata; analysis/client-boat-bridge/contract.md:5 newly captured Boat/Ripple wrappers/decoders/type2 FX creator;native hook/API/cvar binding,signed entity index/short-read detach,COORD/SHORT payload,weather pool4000 and cl_ripples gate,bounded held rowing commands with no debounce; analysis/client-ripple-lifecycle/contract.md:1 new sprite helper,2 weather expiry/draw refinements;native full bodies,type2/3 exact float paths,horizontal quads,sound,count asymmetry,NaN and bounded weather call order; analysis/client-weather-pools/contract.md:6 new FX init/reset/state clear/drip/ungated creators;native-only exit callback,exact reset ranges,bounded four-argument drip producer and cadence; analysis/client-wet-state/contract.md:3 bounded refinements bind viewmodel water probe10s,wet reset/ref_params waterlevel,nonchrome sleeve/glove RGB divisor3-to2-to1 and separate cvar/owner gate; analysis/client-use-input/contract.md:1 new KeyUp C,2 full native-only registered Use callbacks,boat exit/telescope cancel/key latch/mask20 ordering andtwo-key release; analysis/client-boat-view/contract.md: 3 bounded refinements bind boat attachment0 cache, curstate angles, zero-vector guard versus renderfx92 culling, cl_propdistance flag and 800/1000 limits; analysis/client-view-control/contract.md: ViewEntity hook/decode/nonlocal-index predicate and complete observer button-mask handler, bounded renderfx93/94 distances1000/600; analysis/client-observer-modes/contract.md: complete native FindNextTarget/SetModes/NextInset, six lost jump-table cases, player-info refresh1..63 versus target search1..64, cvar-before-gate/crosshair/text ordering; analysis/server-hurt-viewentity/contract.md:6 trigger_hurt factory/export/Spawn/ToggleUse/contact/radiation bodies, pre-cooldown view reset and NoDeadFade, half damage/heal ABI, multiplayer timestamp/mask, Geiger range producer; bounded ViewEntity variable registration/two delta-send blocks link SetView index to signed client SHORT. Далее engine follownext dispatch (no server literal is not unreachable proof), remaining ViewEntity index/cache aliases; analysis/server-trigger-activation/contract.md:17 trigger hurt KV/multiple/once/counter lifecycle entries, native damage-mask and count producers, category/netname contact filter, master/secret/targets/wait ordering, inherited Save/Restore bindings; analysis/server-teleport-gravity/contract.md:9 teleport/gravity/helper entries, absolute vs landmark-relative coordinates/velocity/view asymmetry, native vector comparison, factories/Spawn/save metadata; analysis/server-trigger-physics/contract.md:20 friction/monsterjump/push entries, direct vs generic virtual dispatch, percent/expressions/impulse/basevelocity/forced launch parameters and custom persistence; analysis/server-cof-teleport/contract.md:12 CoF teleport entries, named-to-self/player-vs-message transfer, yaw-only vs full view reset, origin cache bit-copy, missing-destination one-shot removal and bounded damage flag bridge; далее engine/pmove consumption and reset of friction/basevelocity, CoF teleport callers and player1ea4/618 consumers, secret enemy/alternate activation writers and engine Touch/Use scheduling, observer cached target/vector producers and mode readers, camera100b24a0/text100918b0/100919d0, full studio/refdef ordering, other boat consumers/reset aliases,ungated creator incoming references,drop-pool init/CRT lifecycle,full viewmodel scheduling,100230d0 incoming ownership reachability,remaining PostThink regions,other P50c writers/resets,indirect/alias/save pending-item writers,action mode3/12/13 writers,unreviewed weapon/monster classes,event/P2814/spread producers,engine sphere internals/P21e8 producer,shell quantity writers/save semantics,dual configuration/spread/damage producers,analysis/server-branch-weapon/contract.md closes standalone CBranch producers/lifecycle/motion (.37 BranchHit versus dual .34, secondary .30 generic melee); remaining Think cancellation/aliases, virtual1cc name and alternate knife producers/P1f08 consumers,derived victim/decal policy,selector A/B/C caller/phase mapping,renderer flag consumers,reload callers/accessibility,alternate routes/inventory clip sync/external Think cancellation,event producers, rules lifetime/save, оставшиеся player Spawn/PreThink/PostThink, kick global reset/other shot consumers, range/antidote/bubble sprite иspecial hitgroup producers, cache indirect lifetime, player camera lifetime, client fuser/effects consumers и runtime parity отдельно; затем analysis/server-entity-small-methods/contract.md: GiveFnptrsToDll144 slots, entity getters/BodyTarget и native m_tSneaking; затем analysis/server-map-callback-links/contract.md: env_debris/spark alias, global/state/multisource export links, player/button callbacks; затем analysis/server-entity-use-bounds/contract.md: Use→Touch ABI, DeadRemoveThink, AABB/IsDormant, handle SetEdict и sequence model bounds; затем analysis/telephone-client-bridge/contract.md: digit map/15 цифр/string compare/Telephone0..3/audio/freeze1024; затем analysis/server-telephone/contract.md: CCofTelephone callbacks/сохранение/dispatch и исправление telescope health164/frags168; затем analysis/telescope-client-bridge/contract.md: marker162/trace128..4096/finish/latch, decoder и cancel sites; затем analysis/server-telescope-camera/contract.md: CFixedCamera lifecycle и telescopecancel/telescopefinish, запись кода/marker; затем analysis/server-telescope-checkbrush/contract.md: телескоп/вход-выход/frags marker (исправление PASS111), brush master/cooldown/code reader; затем analysis/server-yesno/contract.md: CCofYesNo requirement gates/ответы/cvars/ryesno, завершение CodeNote lifecycle; затем analysis/server-legacy-keypad/contract.md: старая cof_keypad/2/3/4, code279x/5247/9999, Submit, CodeNote; CKeypadNew отдельно server-entity-lifecycle; затем analysis/server-padlock/contract.md: замок, digit-angle, Rotate/Check/Finished/Cancel, первые player и scheduler2s; затем analysis/server-document/contract.md: CCoFDocument lifecycle, Use, closedocument/recalldocument, архив из16 слотов и NoteDoc/AddNote payload; затем analysis/server-password-note/contract.md: CPasswordNote, document factory, Padlock Use/GetState, producer кода и исправление 80h=FL_NOTARGET; затем analysis/server-computer-login/contract.md: CCofComputer lifecycle, случайные credentials, Computer UI, login check и кодовая записка; затем analysis/server-player-client-update/contract.md: полный player UpdateClientData, порядок HUD/камер/дождя/целей/оружейных кэшей, SetView и reset трёх полей; затем analysis/player-map-bootstrap/contract.md: полный initial map/menu bootstrap100f1f30, 68 unlock queries, survival/boss Use и32-of-33 first-deploy fill, all-entity118(P) dispatch и door scheduling, caller2810 one-shot даже при early return; затем analysis/server-graph-debug-utilities/contract.md: graph ShowConnections, particle uint conversion, sphere continuation, MoveToOrigin и parametric trace; затем analysis/server-debug-impulses/contract.md: fullupdate/debug impulse/trace8192/CBloodSplat и state labels; затем analysis/server-spraycan/contract.md: impulse201/CSprayCan/frame trace/player decal и полный impulse dispatcher; затем analysis/server-player-ammo-customization/contract.md: AmmoX delta/cache, fallback weapon, MoValue/framerate и custom decal callbacks; затем analysis/server-wheelchair-browning/contract.md:13 CBrowningWheelchair lifecycle entries, redeploy/accuracy/idle stack ABI and three own save fields; analysis/server-wheelchair-browning-control/contract.md: direct client-command coordinates→shot source/end and reload→next-frame redeploy linked; base factory10018440 is ensure-private, not type check; remaining alias/bulk writers, client senders and external sprint reset; затем analysis/server-weaponstrip/contract.md: player_weaponstrip mask/19 settings/reserve/clip/native traversal; затем analysis/server-loadsaved/contract.md: player_loadsaved fade/message/reload/persistence and broadcast helpers; затем analysis/server-postrestore-placement/contract.md: restore monster origin/save marker/full strstr and private strchr; затем analysis/server-pushable-van/contract.md: van spawn/use/two-player push/release/geometry; затем analysis/server-changelevel-activation/contract.md: ChangeLevelNow/player1/save-lock/FireAndDie/two-stage delay; затем analysis/server-changelevel-lifecycle/contract.md: ChangeLevel parser/Spawn/InitTrigger/Save/Restore/Use/Touch; затем analysis/server-transition-selection/contract.md: BuildChangeList/PVS/volume/save flags; затем analysis/server-weaponbox-persistence/contract.md: CWeaponBox Save/Restore и CGlockAmmo AddAmmo; затем analysis/server-weaponbox-lifecycle/contract.md: CWeaponBox factory/packing/Touch/cleanup и отсутствие rollback; затем analysis/server-ammo-lifecycle/contract.md: Ammo Touch/Materialize/Respawn, Save/Restore caps и Spawn bounds; затем analysis/server-world-bootstrap/contract.md: factory → Spawn → Precache, rules/sound/bodyqueue/sentences/resources → graph → world flags. Продолжение: server-rules-bootstrap → server-multiplayer-flow → server-mapcycle; отключение игрока: analysis/server-state-lifecycle/contract.md → analysis/server-coop-disconnect/contract.md; начало CPR и Use dispatch: analysis/server-player-use-revive/contract.md; выдача предметов server-player-equipment → server-item-lifecycle → server-item-pickup → server-player-inventory / server-item-rules → server-inventory-removal; разблокировки server-unlock-settings → server-unlock-callers → server-coop-stats-lifecycle (создание/Spawn; Use/RestartCampaign разобраны ранее) → server-unlock-actions / server-stats-score → server-stats-lifecycle → server-state-reader / server-state-restore → server-state-capture / server-state-lifecycle / server-map-equipment-parser (caller audit: server-state-reachability); ресурсы server-resource-precache → server-spread-settings; звук server-sound-entity → server-monster-senses и server-sentence-lifecycle; сценарные actor: server-cinematic-lifecycle. Объекты карты: analysis/server-staticdecal-lifecycle/contract.md (factory/export/Spawn and known dispatch links) → analysis/server-customdecal-senders/contract.md (CStaticDecal direction/first-hit send, world-only broadcast, server→engine→client wire) → analysis/client-texture-probe-cache/contract.md (TGA probe, generic cache256, integer UV scale, existing parser/material bridge; alias/lifecycle remains) → analysis/client-decal-input-detail-cache/contract.md (customdecal message, pastedecal command/trace, detail cache and second-owner lookup; parser/material/UV links follow in client-texture-probe-cache; lifetime remains) → analysis/client-decal-basis-owners/contract.md (normalized decal basis, registration, owner constructors/recursive cleanup; handlers/detail cache follow in client-decal-input-detail-cache; lifecycle remains) → analysis/client-decal-geometry/contract.md (per-record draw/UV, exact single-outside-run clipper, line-plane intersection, two-owner teardown; basis/owner constructors/destructors follow in client-decal-basis-owners; lifecycle remains) → analysis/client-decal-pools-draw/contract.md (1024/256pools,pending replay,GLdrawdriver,teardowntailchain;per-recorddraw/clipper/firstteardowncallee follow in client-decal-geometry) → analysis/client-decal-lifecycle/contract.md (decal group ownership/cleanup,geometry counter reset,128slotTGA cache and16byte name issue;pools/driver follow in client-decal-pools-draw;full outer lifecycle queued) → analysis/client-particle-decal-bootstrap/contract.md (particle transformed Vertex3f/clear,config decalinfo loader/exact group lookup;group ownership and texture cache follow in client-decal-lifecycle) → analysis/client-particle-update/contract.md (puff lifetime/motion/quad API,manager removal,view cache,unnormalized basis;corner submission follows in client-particle-decal-bootstrap;outer lifecycle queued) → analysis/client-impact-objects/contract.md (material lookup,smoke constructor/list insertion,custom decal selection;particle update follows in client-particle-update;decal clipper/pools still queued) → analysis/client-event-material/contract.md (material response/particles and shot trace gate;four consumer bodies follow in client-impact-objects) → analysis/client-event-bullets/contract.md (full local bullet/impact bodies;material/shot gate follow-up in client-event-material) → analysis/client-event-impact/contract.md (TEMPENTITY pose lock,tracer frequency/return semantics,decal name;bullet/impact follow-up in client-event-bullets) → analysis/client-event-view/contract.md (observer gun origin,viewmodel flash/API wrappers,native finishladder single-store reset) → analysis/client-event-shell/contract.md (CoF shell random vectors, ejection and local/spectator predicates; gun position in client-event-view,engine physics queued) → analysis/client-studio-weapon/contract.md (memberwise entity snapshot and deferred muzzle flash; shell wrapper in client-event-shell, pointer owner in client-camera-attach) → analysis/client-studio-player/contract.md (player draw/gait/attachments/weapon bones; snapshot and weapon event follow-up in client-studio-weapon) → analysis/client-studio-decode/contract.md (bone controllers, compressed rotation/position, mutable quaternion blend and math; former 7-slot queue addressed by client-studio-player) → analysis/client-studio-animation/contract.md (frame/interpolant, animation cache, pose dispatch, blend and root effects; 10 studio methods plus quaternion helper queued) → analysis/client-studio-pose/contract.md (entity transforms, pose/gait/sequence transition, bone cache and affine math; 16 methods queued) → analysis/client-studio-lifetime/contract.md (renderer constructor/RTTI/vtable/lifetime; 19 method bodies queued) → analysis/client-overlay-render/contract.md (shared entity layout, transition/reset/render, body and bounded flash consumer) → analysis/client-dual-messages/contract.md (DualWield/Anim/Flash, missing wire SHORT, shared state and MDL deadline) → analysis/client-scene-messages/contract.md (ModelAttach/HeadShield wire, native camera gates, model sequences and server bridge) → analysis/server-env-customize/contract.md (env_customize selection, model/bounds, visibility/AI, persistence and cabin bindings) → analysis/server-trigger-camera/contract.md (trigger_camera lifecycle, view/control/HUD, path motion and cabin shots) → analysis/server-env-model-state/contract.md (env_model save/state, co-op visibility, cabin models) → analysis/server-screen-fade-entity/contract.md (env_fade state/wire flags and cabin transitions) → analysis/server-multi-manager/contract.md (multi_manager lifecycle, timing/modes/clone/save and cabin scheduling) → analysis/server-credits-lifecycle/contract.md (credits lifecycle/clamp and cabin multiwin receivers) → analysis/server-trigger-on-controller/contract.md (cof_triggeron clears named contact gate; cabin coop-chain followup) → analysis/server-player-model-controller/contract.md (cof_customiseplayer class/Use binding; model settings and custom-texture messages) → analysis/server-coop-player-count/contract.md (count1..4 output dispatch; count3 guards player1trigger; direct Use and KeyValue/Spawn) → analysis/server-coop-changelevel-ready/contract.md (ready producer, exact counts/scheduler and three BSP button bindings) → analysis/server-coop-player-area/contract.md (coop button reader/cooldown/save and separate PlayerCheckArea count/target/removal) → analysis/server-bowling-ball/contract.md (six full bodies: ensure-private100/RTTI, Precache, BBOX placement/z+1/DropToFloor, impulse-use caps and callback with only activator player factory; no local throw/pickup physics) → analysis/server-scene-brushes/contract.md → server-trainbutts → analysis/server-brush-shine/contract.md (CFuncShine lifecycle/AddShine и common brush caps/state/RET4) → analysis/server-brush-exports/contract.md (six PE export→factory→RTTI chains).",
              "Порядок mode writer и loader, shared globals между картами, failure paths, временные entities и borrowed ItemInfo names, ammo32, resource indices WORD.", "analysis/server-world-bootstrap/contract.md"),
    "runtime": ("Служебные обёртки и runtime", "CRT, allocation, formatter, iterator, helper",
                "Отделить игровое действие от контейнера/CRT; подтвердить ABI перед заменой стандартной реализацией.",
                "Семантика памяти, varargs, ограничения буфера и ложные библиотечные имена Ghidra.", ""),
}
SUBSYSTEM_TOPIC = {
    "movement": "movement", "player-movement": "movement", "movement-input": "movement", "prediction": "movement",
    "stamina": "vitals", "health": "vitals", "health-stamina": "vitals", "vitals": "vitals",
    "ladders": "ladders", "ladder": "ladders", "movement_ladders": "ladders",
    "abi": "foundation", "entity-core": "foundation", "commands": "foundation", "network": "foundation",
    "doors": "doors", "inventory": "inventory", "weapons": "combat", "combat": "combat", "healing": "combat",
    "monsters": "monsters", "spawning": "monsters", "saving": "saving", "player-lifecycle": "saving",
    "chat": "chat", "chat-input": "chat", "menu": "menu", "options": "options", "console": "console",
    "controls": "input", "input": "input", "hud": "hud", "graphics": "graphics", "client-renderer": "graphics",
    "lighting": "lighting", "lights": "lighting", "fog": "weather", "rain": "weather", "weather": "weather",
    "models": "models", "camera": "camera", "player-view": "camera", "assets": "assets", "fonts": "assets",
    "music": "audio", "audio": "audio", "subtitles": "audio", "world": "world", "multiplayer": "world",
}
NON_CALLS = set("if while for switch return sizeof alignof defined catch __except __try "
                "int uint long ulong short ushort char uchar float double void bool "
                "undefined undefined1 undefined2 undefined4 undefined8 code CONCAT11 "
                "CONCAT22 CONCAT44 SUB41 SUB42 SUB81 SUB82 SUB84 ZEXT48 SEXT48".split())


STATUS_KEYS = {
    "разобрана статически": "reviewed", "шаблон": "structural_template",
    "метка Ghidra": "ghidra_library_label", "символ": "symbol_only",
    "не разобрана": "unreviewed_unknown",
}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def clean(text):
    return TOKEN.sub(lambda m: "\n" * m[0].count("\n") if m[0].startswith(("//", "/*")) else m[0], text)


def compact(text):
    return " ".join(text.split())


def declaration_name(header):
    anonymous = re.search(r"\b((?:thunk_)?FUN_[0-9a-fA-F]+)\s*\(", header)
    if anonymous:
        return anonymous[1]
    prefix = re.sub(r"\s*::\s*", "::", header.split("(", 1)[0]).strip()
    convention = re.split(r"\b__(?:cdecl|thiscall|stdcall|fastcall|vectorcall)\b", prefix)
    if len(convention) > 1:
        return compact(convention[-1])
    return prefix.split()[-1]


def fields(text):
    code = clean(text)
    header, sep, rest = code.partition("{")
    if not sep or "(" not in header:
        raise ValueError("Cannot identify function declaration")
    name = declaration_name(header)
    body = rest.rsplit("}", 1)[0]
    strings = list(dict.fromkeys(m[0] for m in TOKEN.finditer(body) if m[0].startswith('"')))
    # Preserve offsets for return expressions containing quoted semicolons.
    bare = TOKEN.sub(lambda m: " " * len(m[0]), body)
    calls = list(dict.fromkeys(x for x in CALL.findall(bare)
                              if x not in NON_CALLS and not re.fullmatch(r"(?:CONCAT|SUB|ZEXT|SEXT|undefined|uint|int|float)\d+", x)))
    classes = sorted(set(re.findall(r"([\w:]+)::vftable", bare)))
    globals_ = sorted(set(re.findall(r"\b(?:DAT|PTR|PTR_DAT|FLOAT|DOUBLE|INT|UINT|BYTE|WORD|DWORD|QWORD)_[0-9a-fA-F]+\b", bare)))
    string_labels = sorted(set(re.findall(r"\b(?:PTR_)?s_[A-Za-z0-9_]+_[0-9a-fA-F]{6,16}\b", bare)))
    pointer_labels = sorted(set(re.findall(r"\bPTR_[A-Za-z0-9_]+_[0-9a-fA-F]{6,16}\b", bare)) - set(string_labels) - set(globals_))
    return {
        "name": name, "signature": compact(header), "body": compact(body),
        "calls": calls, "strings": strings, "classes": classes, "globals": globals_,
        "string_labels": string_labels, "pointer_labels": pointer_labels,
        "ranges": re.findall(r"^// range: (.+)$", text, re.M),
        "if": len(re.findall(r"\bif\s*\(", bare)),
        "loops": len(re.findall(r"\b(?:for|while)\s*\(", bare)),
        "switch": len(re.findall(r"\bswitch\s*\(", bare)),
        "returns": list(dict.fromkeys(compact(body[m.start(1):m.end(1)])
                                      for m in re.finditer(r"\breturn\b([^;]*);", bare))),
        "indirect": "code **" in bare or bool(re.search(r"\(\*+\s*(?:DAT_|PTR_|[a-zA-Z_]\w*\))", bare)),
        "warnings": list(dict.fromkeys(compact(x) for x in re.findall(r"/\*\s*(WARNING:.*?)\*/", text, re.S))),
        "library_match": "Library Function -" in text,
    }


def confirmed_capture_entry(meta, function, documents):
    """Use retained procedure_info, never a selector or unverified metadata label."""
    if not function.get("actual_entry"):
        return None
    evidence_path = function.get("procedure_info_portable_evidence", function.get("portable_evidence"))
    assert evidence_path and function.get("procedure_info_evidence_id"), "Actual entry needs portable info"
    if evidence_path not in documents:
        documents[evidence_path] = json.loads((ROOT / evidence_path).read_text(encoding="utf-8"))
    matches = [row["result"]["structuredContent"]
               for row in documents[evidence_path]["records"].values()
               if row["result"].get("structuredContent", {}).get("evidence_id")
               == function["procedure_info_evidence_id"]]
    assert len(matches) == 1, "Missing or duplicate procedure_info evidence"
    info = matches[0]
    assert info["operation"] == "procedure_info"
    assert info["subject"]["digest"]["sha256"] == meta["binary_sha256"]
    assert info["parameters"]["procedure"] == function["procedure"]
    assert info["normalized_result"]["body"] == function["body"]
    entry = info["normalized_result"]["entrypoint"].lower()
    assert entry == function["actual_entry"].lower()
    return entry


def load_sources():
    sources = []
    identities = defaultdict(set)
    documents = {}
    for path in sorted((ROOT / "decompiled").rglob("capture.json")):
        meta = json.loads(path.read_text(encoding="utf-8"))
        module = path.relative_to(ROOT / "decompiled").parts[0]
        identities[module].add(meta["binary_sha256"])
        for f in meta["functions"]:
            entry = confirmed_capture_entry(meta, f, documents)
            sources.append({"path": path.parent / f["file"], "module": module,
                            "requested": f["procedure"].split(":")[-1].lower(),
                            "sha256": f["sha256"], "evidence": f.get("evidence_id"),
                            "metadata": path.relative_to(ROOT).as_posix(), "entry": entry,
                            "address_basis": "procedure_info из сохранённого Evidence" if entry else None})
    path = ROOT / "decompiled/server/partial-pass/index.json"
    meta = json.loads(path.read_text(encoding="utf-8"))
    identities["server"].add(meta["target_sha256"])
    for f in meta["functions"]:
        sources.append({"path": path.parent / f["relative_path"], "module": "server",
                        "requested": f["address"], "entry": f["address"],
                        "provider_name": f["name"], "sha256": f["sha256"],
                        "evidence": None, "metadata": path.relative_to(ROOT).as_posix()})
    assert all(len(v) == 1 for v in identities.values()), "Different builds require separate address spaces"
    actual = set((ROOT / "decompiled").rglob("*.c"))
    assert {s["path"] for s in sources} == actual, "Metadata does not cover all C files"
    assert len(sources) == len(actual), "A file is indexed more than once"
    for s in sources:
        assert sha(s["path"]) == s["sha256"], f"Source changed: {s['path']}"
        s.update(fields(s["path"].read_text(encoding="utf-8")))
    return sources, identities, meta["selected_function_count"]


def load_exports():
    exports = defaultdict(list)
    for module, stem in (("server", "hl"), ("client", "client"), ("gameui", "GameUI")):
        path = ROOT / "analysis/exports" / (stem + ".csv")
        with path.open(encoding="utf-8-sig", newline="") as f:
            for row in csv.DictReader(f):
                exports[(module, row["address"].lower())].append(row)
    return exports


def resolve(sources, exports):
    by_name = defaultdict(set)
    for s in sources:
        # A captured thunk may have its target's name. Its confirmed address
        # must not relocate other captures with the same forwarded symbol.
        if s["entry"] and s.get("address_basis") != "procedure_info из сохранённого Evidence":
            by_name[(s["module"], s["name"])].add(s["entry"])
    for (module, addr), rows in exports.items():
        for row in rows:
            by_name[(module, row["name"])].add(addr)
            if row["demangled"]:
                found = CALL.findall(row["demangled"])
                if found:
                    by_name[(module, found[0])].add(addr)
    groups = defaultdict(list)
    for s in sources:
        if s["entry"]:
            s["address_basis"] = s.get("address_basis") or "индекс Ghidra"
        elif re.fullmatch(r"(?:thunk_)?FUN_[0-9a-fA-F]+", s["name"]):
            s["entry"] = "0x" + s["name"].split("_")[-1].lower()
            s["address_basis"] = "имя FUN в объявлении тела"
        elif len(by_name[(s["module"], s["name"])]) == 1:
            s["entry"] = next(iter(by_name[(s["module"], s["name"])]))
            s["address_basis"] = "совпадение символа с индексом/экспортом"
        else:
            s["entry"] = s["requested"]
            s["address_basis"] = "селектор запроса; начало тела отдельно не подтверждено"
        groups[(s["module"], s["entry"])].append(s)
    return groups, by_name


def observation(s, exported):
    """Narrow structural descriptions, never inferred full gameplay semantics."""
    b, c = s["body"], s["classes"]
    if (exported and c and "0x20c" in b and "DAT_10223044" in b
            and re.search(r"\w+\[1\] = param_1", b)):
        return "шаблон", ("Фабрика сущности: получает/проверяет private data, вызывает выделение через "
                "DAT_10223044, записывает vtable " + ", ".join(c) +
                " и привязывает param_1. Это создание объекта; его игровое поведение здесь не реализовано.")
    if re.fullmatch(r"\s*return\s*;?\s*", b):
        return "шаблон", "Пустая реализация: сразу возвращает управление. Назначение слота требует вызывающего кода."
    if re.fullmatch(r"\s*return\s+[^;]+;\s*", b):
        return "шаблон", "Возвращает выражение " + s["returns"][0] + ". Смысл значения требует контекста вызывающего кода."
    if c and not s["calls"] and not s["if"] and not s["loops"] and len(b) < 800:
        return "шаблон", ("Записывает vtable " + ", ".join(c) +
                "; возможно инициализация/завершение объекта. Направление жизненного цикла и смысл полей не установлены.")
    if len(s["calls"]) == 1 and not s["indirect"] and not s["if"] and not s["loops"] and len(b) < 180:
        return "шаблон", "Короткая обёртка с вызовом " + s["calls"][0] + "; назначение наследуется только после разбора вызываемой функции."
    if s["library_match"]:
        return "метка Ghidra", ("Ghidra пометила тело как библиотечное (" + s["name"] +
                "). Совпадение сигнатуры не доказывает исходное имя/библиотеку; роль по телу ещё не разобрана.")
    if not re.fullmatch(r"(?:thunk_)?FUN_[0-9a-fA-F]+", s["name"]):
        return "символ", ("Символ " + s["name"] +
                " задаёт точку поиска. Конкретное поведение ещё требует разбора тела; имя не считается доказательством семантики.")
    return "не разобрана", "Конкретное игровое назначение пока не установлено. Ниже сохранены наблюдаемые связи и данные для следующего разбора."


def review_blocks(paths, identities=None):
    blocks = {}
    if CATALOG.exists():
        existing = CATALOG.read_text(encoding="utf-8")
        if identities is not None:
            saved = dict(re.findall(r"^  (\w+): [^\n]*\n    SHA-256: ([0-9a-f]{64})$", existing, re.M))
            expected = {module: next(iter(hashes)) for module, hashes in identities.items()}
            assert saved == expected, "Binary identities changed: archive/revalidate human reviews before regeneration"
        matches = list(REVIEW.finditer(existing))
        assert len(matches) == len(re.findall(r"^\[REVIEW ", existing, re.M)), "Malformed review block; refusing to discard notes"
        assert len({m[1] for m in matches}) == len(matches), "Duplicate review block"
        blocks.update({m[1]: m[2].rstrip() for m in matches})
    for path in paths:
        data = json.loads(Path(path).read_text(encoding="utf-8-sig"))
        for r in data["functions"]:
            key = r["module"] + ":" + r["address"].lower()
            details = r.get("details_ru", [])
            if isinstance(details, str):
                details = [details]
            confidence = {"high": "высокая для описанного статического поведения",
                          "medium": "средняя; часть смысла восстановлена по контексту"}.get(r["confidence"], r["confidence"])
            lines = ["  Предлагаемое имя: " + r["proposed_name"],
                     "  Подсистема: " + r["subsystem"],
                     "  Назначение: " + r["summary_ru"],
                     "  Уверенность: " + confidence]
            lines += ["  Разбор: " + d for d in details]
            for p in r.get("evidence_paths", []):
                assert (ROOT / p).is_file(), f"Review evidence missing: {p}"
                lines.append("  Основание: " + p.replace("\\", "/"))
            blocks[key] = "\n".join(lines)
    return blocks


def review_field(block, label):
    prefix = "  " + label + ": "
    return next((line[len(prefix):] for line in block.splitlines() if line.startswith(prefix)), "")


def topic_for(block):
    subsystem = review_field(block, "Подсистема")
    if subsystem in SUBSYSTEM_TOPIC:
        return SUBSYSTEM_TOPIC[subsystem]
    for prefix, topic in (("Голосовая", "voice"), ("Контейнер битовой", "voice"),
                          ("Сущности", "foundation"), ("Engine ABI", "foundation"),
                          ("Монстры", "monsters"), ("Save/restore", "saving"),
                          ("Кнопки", "doors"), ("Звук", "audio"), ("Ресурсы / модели", "models")):
        if subsystem.startswith(prefix):
            return topic
    return "runtime"


def line_ref(kind, key):
    return f"@LINE({kind} {key})"


def review_percentages(row):
    """Fractions of the saved corpus; an empty denominator is unknown, not 100%."""
    return {
        "reviewed_c_files_percent": (
            round(100 * row["c_files_in_reviewed_records"] / row["c_files"], 2)
            if row["c_files"] else None),
        "reviewed_address_records_percent": (
            round(100 * row["reviewed"] / row["unique_address_records"], 2)
            if row["unique_address_records"] else None),
    }


def corpus_progress(sources, groups, classification, blocks, identities, partial):
    """Count saved address records, not game completeness or inferred semantics."""
    modules = {}
    for module in sorted(identities):
        keys = [key for key in groups if key[0] == module]
        files = [source for source in sources if source["module"] == module]
        statuses = Counter(STATUS_KEYS[classification[key][0]] for key in keys)
        reviewed = sum(module + ":" + address in blocks for _, address in keys)
        reviewed_files = sum(len(groups[key]) for key in keys
                             if module + ":" + key[1] in blocks)
        assert statuses["reviewed"] == reviewed
        modules[module] = {
            "binary_sha256": next(iter(identities[module])),
            "c_files": len(files), "unique_address_records": len(keys),
            "reviewed": reviewed, "unreviewed": len(keys) - reviewed,
            "c_files_in_reviewed_records": reviewed_files,
            "c_files_in_unreviewed_records": len(files) - reviewed_files,
            "status_counts": {key: statuses[key] for key in STATUS_KEYS.values()},
            "additional_c_files_for_existing_addresses": len(files) - len(keys),
            "addresses_with_multiple_c_files": sum(len(groups[key]) > 1 for key in keys),
            "selector_mismatch_files": sum(s["entry"] != s["requested"] for s in files),
            "unconfirmed_entry_records": sum(
                all("не подтверждено" in s["address_basis"] for s in groups[key]) for key in keys),
            "discovered_function_total": None,
            "not_captured_function_total": None,
        }
        modules[module].update(review_percentages(modules[module]))
    total_fields = ("c_files", "unique_address_records", "reviewed", "unreviewed",
                    "additional_c_files_for_existing_addresses", "addresses_with_multiple_c_files",
                    "selector_mismatch_files", "unconfirmed_entry_records",
                    "c_files_in_reviewed_records", "c_files_in_unreviewed_records")
    totals = {field: sum(row[field] for row in modules.values()) for field in total_fields}
    # Divide aggregate counts, never average module percentages.
    totals.update(review_percentages(totals))
    totals["status_counts"] = {status: sum(row["status_counts"][status] for row in modules.values())
                               for status in STATUS_KEYS.values()}
    pass_files = [s for s in sources if s["module"] == "server" and "partial-pass" in s["path"].parts]
    assert len(pass_files) == partial["exported_function_count"], "Partial pass metadata count changed"
    selected = partial["selected_function_count"]
    assert selected >= len(pass_files)
    return {
        "schema_version": 1,
        "scope": "saved_decompiled_c_corpus",
        "definitions": {
            "unique_address_records": "Grouped by module and resolved entry; unconfirmed selectors are counted explicitly.",
            "reviewed": "Has a REVIEW, possibly partial; not necessarily fully understood, implemented or runtime verified.",
            "unreviewed": "Saved address record without REVIEW, including structural templates and symbol/library labels.",
            "c_files_in_reviewed_records": "Saved C files attached to an address with REVIEW, including repeated captures; not an assertion that every variant is fully understood.",
            "reviewed_c_files_percent": "100 * c_files_in_reviewed_records / c_files, rounded to 2 decimals; null for an empty corpus.",
            "reviewed_address_records_percent": "100 * reviewed / unique_address_records, rounded to 2 decimals; repeated captures do not add records; null for an empty corpus.",
            "additional_c_files_for_existing_addresses": "Repeated captures or typing variants; not additional functions and not necessarily byte-identical files.",
            "discovered_function_total": "null: no authoritative complete function inventory for this module in the generator inputs.",
            "not_captured_function_total": "null: unknown; saved C counts cannot measure all absent functions.",
        },
        "totals": totals, "modules": modules,
        "source_reconstruction": {
            "percent": None,
            "status": "not_assessed",
            "reason": "No audited inventory of reconstructed compilable implementations and their verified equivalence to the original. Static REVIEW coverage cannot supply this percentage.",
        },
        "server_partial_pass": {
            "source": "decompiled/server/partial-pass/index.json",
            "binary_sha256": partial["target_sha256"],
            "selected_functions": selected, "exported_c_files": len(pass_files),
            "not_exported_in_this_pass": selected - len(pass_files),
            "scope": "Historical selection only; not all server/game functions. Missing entries may have later individual captures; their full selected address list is unavailable.",
        },
        "limitations": [
            "No whole-game completion percentage or remaining implementation effort is inferred.",
            "Assembly-only evidence and other uncaptured functions are outside this C corpus count.",
            "Reviews vary in depth; reviewed functions may retain unresolved branches, ABI or fields.",
            "Discovered != captured != reviewed != implemented != verified original behavior.",
            "decompiled/inventory.json is a historical file-count snapshot, not the current denominator.",
        ],
    }


def progress_lines(progress):
    total = progress["totals"]
    def percent(value):
        return "не определён (пустой корпус)" if value is None else f"{value:.2f}%"
    lines = ["[SECTION progress]", "ПРОГРЕСС СОХРАНЁННОГО КОРПУСА — не процент восстановления всей игры.",
             f"  Статический разбор по C-файлам: {percent(total['reviewed_c_files_percent'])} = {total['c_files_in_reviewed_records']} / {total['c_files']} × 100; считаются файлы адресов с REVIEW, включая повторные captures.",
             f"  Статический разбор по адресным записям: {percent(total['reviewed_address_records_percent'])} = {total['reviewed']} / {total['unique_address_records']} × 100; повторные captures не увеличивают число записей.",
             "  Восстановленные собираемые исходники с подтверждённым поведением оригинала: процент пока не оценён (не 0%); отдельной проверенной описи реализаций нет.",
             "  Это доля записей с разбором, не доля строк кода или трудозатрат. REVIEW может быть частичным; при расширении корпуса процент может снижаться.",
             f"  C-файлов: {total['c_files']}; адресных записей: {total['unique_address_records']}; с REVIEW: {total['reviewed']}; без REVIEW: {total['unreviewed']}.",
             "  Модуль | C-файлы | адресные записи | REVIEW | без REVIEW | дополнительные C того же адреса"]
    for module, row in progress["modules"].items():
        lines.append(f"  {module} | {row['c_files']} | {row['unique_address_records']} | {row['reviewed']} | {row['unreviewed']} | {row['additional_c_files_for_existing_addresses']}")
        lines.append(f"    Разбор: C-файлы {percent(row['reviewed_c_files_percent'])} ({row['c_files_in_reviewed_records']}/{row['c_files']}); адресные записи {percent(row['reviewed_address_records_percent'])} ({row['reviewed']}/{row['unique_address_records']}).")
        lines.append("    Статусы: " + "; ".join(f"{label}={row['status_counts'][key]}" for label, key in STATUS_KEYS.items()))
    partial = progress["server_partial_pass"]
    lines += [f"  В старом server partial-pass: {partial['exported_c_files']} C из {partial['selected_functions']} выбранных; {partial['not_exported_in_this_pass']} не выгружены именно тем проходом.",
              "  Это не число отсутствующих сегодня функций: отдельные captures и внешние импорты учитываются отдельно в analysis/corpus-coverage/inventory.md и inventory.json.",
              f"  Повторные captures/варианты: {total['additional_c_files_for_existing_addresses']} дополнительных C; {total['unconfirmed_entry_records']} записей имеют только неподтверждённый selector как вход.",
              "  Полные найденные описи Ghidra и точные разности адресов: analysis/corpus-coverage/. Они не доказывают обнаружение всего кода; этот раздел считает только сохранённые C, без assembly-only доказательств.",
              "  REVIEW может быть частичным. Шаблон, символ и метка Ghidra не считаются ручным разбором; реализация и runtime-паритет здесь не измеряются.",
              "  Машинная сводка: decompiled/PROGRESS.json; catalog_sha256 связывает её с точной версией этого файла.",
              "[/SECTION progress]", ""]
    return lines


def organize_catalog(old_lines, blocks, progress):
    """Three reading levels: task map, reviewed cards, full technical inventory.

    REVIEW contents remain verbatim. Line references are resolved only after
    layout is final; references change no newline counts. Workboard is the only
    extra human-maintained block and remains in this same text file.
    """
    text = "\n".join(old_lines) + "\n"
    records = {m[1]: m[0] for m in FUNCTION.finditer(text)}
    assert len(records) == text.count("[/FUNCTION]"), "Duplicate/malformed function records"
    grouped = defaultdict(list)
    for key, block in blocks.items():
        grouped[topic_for(block)].append(key)
    board = ("  Текущая задача: не выбрана. Выбрать одну механику и входную функцию.\n"
             "  Следующий шаг: открыть MECHANIC, затем FUNCTION; заполнить контракт по исходному C.\n"
             "  Последний результат: организация каталога; новых фактов о бинарниках этот проход не добавляет.\n"
             "  Блокеры: фиксировать конкретные неизвестные поля/ABI/ветви со ссылкой module:address.\n"
             "  Реализация: отмечать путь исходника и точный объём переноса, а не общий статус всей механики.\n"
             "  Проверка: записывать сценарий, ожидаемый результат и фактически наблюдённый результат.\n"
             "  История: добавлять короткие датированные записи; незавершённое сохранять здесь.")
    if CATALOG.exists():
        previous = CATALOG.read_text(encoding="utf-8")
        boards = list(WORKBOARD.finditer(previous))
        assert len(boards) == previous.count("\n[WORKBOARD]\n") <= 1, "Malformed workboard"
        if boards:
            board = boards[0][1].rstrip("\n")

    lines = ["CRY OF FEAR — РАБОЧИЙ АТЛАС ВОССТАНОВЛЕНИЯ",
             "Формат 2 | UTF-8 | Срез: сохранённые captures текущей генерации", "",
             "НАЧАТЬ ЗДЕСЬ: этот файл читается выборочно, а не целиком.",
             f"Объём: {len(records)} адресных записей; {len(blocks)} с заметками аналитика; {text.count('  Файл: ')} исходных C-файлов.",
             "Разбор ≠ готовый перенос ≠ проверенное совпадение с оригиналом. Реализации здесь автоматически не аттестуются.",
             "Текущий режим: только реверс, доказательства и навигация; перенос в игру отложен.",
             "Найти механику → прочитать REVIEW и исходный C → проследить вызовы/владельцев данных → уточнить контракт и остаточные вопросы.", ""]
    lines += progress_lines(progress)
    lines += ["ОГЛАВЛЕНИЕ — номера строк начинаются с 1; в редакторе используйте переход к строке."]
    sections = [("progress", "Сколько сохранено, разобрано и осталось в корпусе"),
                ("mechanics", "Механики и короткий индекс функций"), ("workflow", "Как разобрать одну функцию"),
                ("workboard", "Рабочая задача и сохранённый прогресс"), ("coverage", "Покрытие, достоверность и SHA модулей"),
                ("reviewed", "Карточки с разбором — читать в первую очередь"),
                ("pending", "Неразобранные функции и структурные шаблоны"),
                ("references", "Указатели классов и общих строк"), ("frontier", "Часто вызываемые неразобранные функции")]
    lines += [f"  {title}: строка {line_ref('SECTION', key)}; якорь SECTION {key}" for key, title in sections]
    lines += ["", "БЫСТРЫЕ КОМАНДЫ (запуск из корня репозитория, только чтение каталога):",
              "  python tools/catalog_decompiled.py --find inventory --limit 12",
              "  python tools/catalog_decompiled.py --show server:0x100e4410",
              "  python tools/catalog_decompiled.py --mechanic doors",
              "  python tools/catalog_decompiled.py --section workboard",
              "  python tools/catalog_decompiled.py --pending client --limit 20 --offset 0",
              "  --pending выдаёт только записи без REVIEW, включая шаблоны и символы; offset — позиция в текущей очереди.",
              "  PowerShell: Get-Content decompiled/FUNCTION_CATALOG.txt -Encoding utf8 | Select-Object -Skip (СТРОКА-1) -First 100",
              "  Без параметров генератор обновляет опись и номера строк; REVIEW и WORKBOARD сохраняются.",
              "  Поиск: полный ID включает DLL, например server:0x100183d0. Один адрес без модуля неоднозначен.", "",
              "[SECTION mechanics]", "МЕХАНИКИ — карта чтения и план работы, не доказательство полного восстановления.",
              "Группы взяты из пометок аналитика. Синонимы ниже нужны для поиска. Связи вызовов остаются лексическими.",
              "Индекс: ID | рабочее имя | краткое назначение | L=строка полной карточки. Полный текст всегда в REVIEW."]
    for topic, (title, keywords, *_rest) in TOPICS.items():
        lines.append(f"  {topic}: {title} — {len(grouped[topic])} записей; L={line_ref('MECHANIC', topic)}")
    for topic, (title, keywords, route, check, doc) in TOPICS.items():
        lines += ["", f"[MECHANIC {topic}]", title, "  Искать также: " + keywords,
                  "  Маршрут чтения/переноса: " + route, "  До признания эквивалентности проверить: " + check]
        if doc:
            assert (ROOT / doc).is_file(), doc
            lines.append("  Подробный прежний разбор: " + doc)
        lines.append("  Функции с заметками (сортировка по DLL и адресу):")
        for key in sorted(grouped[topic]):
            block = blocks[key]
            name = review_field(block, "Предлагаемое имя")
            summary = compact(review_field(block, "Назначение"))
            short = summary if len(summary) <= 150 else summary[:147] + "..."
            lines += [f"    {key} | {name} | L={line_ref('FUNCTION', key)}", "      " + short]
        lines.append(f"[/MECHANIC {topic}]")
    lines += ["[/SECTION mechanics]", "", "[SECTION workflow]", "СТАТИЧЕСКИЙ РАЗБОР ОДНОЙ ФУНКЦИИ",
              "Текущий этап — только реверс. Исторические маршруты переноса и runtime-проверки в картах механик относятся к будущей реализации, не к текущему поручению.",
              "1. Выбрать одну точку входа по механике и её FUNCTION ID, сверить модуль и хеш исходника.",
              "2. Прочитать REVIEW, затем перечисленный C; при расхождении доверять доказательству, а заметку уточнить.",
              "3. Выписать контракт: входы/ABI → прочитанное состояние → условия отказа → изменения/эффекты → return.",
              "4. Проследить вызываемые helpers и виртуальные слоты; не переносить неизвестное поле как будто оно уже типизировано.",
              "5. Для сообщения сверить отправителя и получателя: ID, длину, порядок/типы полей и reset состояния.",
              "6. Сверить прежний analysis/ и соседние REVIEW; для поля найти writer/reader/owner и lifecycle. Код реконструкции не считать доказательством бинарника.",
              "7. Для каждого пробела записать точный адрес/поле/ветвь, недостающее доказательство и следующий ограниченный запрос; не оставлять расплывчатое «изучить всё».",
              "8. После каждого этапа обновить REVIEW и WORKBOARD: что доказано, какие связи прослежены и что конкретно осталось неизвестным. Игру и код порта на этом этапе не менять.",
              "9. Удалить закрытые вопросы из текущих пробелов, заменить опровергнутые выводы; синхронизировать дублирующиеся notes JSON, чтобы повторный импорт не вернул старую версию.",
              "10. Сохранить исходные Evidence и исторические отчёты отдельно; пересобрать каталог и проверить ссылки, уникальность REVIEW и сохранность посторонних заметок.", "",
              "ШАБЛОН КОНТРАКТА (скопировать в WORKBOARD для текущей задачи или дополнить REVIEW):",
              "  Цель / ID: ...",
              "  Входы и calling convention: ... / не установлены",
              "  Читает: поля/глобальные данные с типами и адресами ...",
              "  Меняет / внешние эффекты: ...",
              "  Условия и переходы состояния: ...",
              "  Возвращает / ошибки: ...",
              "  Зависимости: module:address, virtual slot, сообщения, ресурсы ...",
              "  Доказательство: C + адрес/ветвь + evidence ID ...",
              "  Неизвестное и как проверить: ...",
              "  Следующий RE-запрос: конкретный entry/global/vtable slot и ожидаемое доказательство ...",
              "  Проверка доказательств: hash, ABI, прямые/косвенные ссылки, ветви и ограничения ...", "",
              "ЛЕГЕНДА: статический разбор = заметка аналитика; шаблон = узкое структурное наблюдение;",
              "символ/метка Ghidra = зацепка, не установленная семантика; не разобрана = назначение неизвестно.",
              "Уверенность REVIEW относится к описанному поведению, а не ко всей механике и не к runtime-паритету.",
              "Менять вручную REVIEW и WORKBOARD. Остальная разметка и индексы производные и перезаписываются генератором.",
              "Игровые проверки — только по AGENTS.md: изолированный desktop, -nosound; обычный запуск здесь не выполняется.",
              "[/SECTION workflow]", "", "[SECTION workboard]", "[WORKBOARD]", board,
              "[/WORKBOARD]", "[/SECTION workboard]", "", "[SECTION coverage]"]

    def old_section(start, end):
        return old_lines[old_lines.index(start):old_lines.index(end)]

    lines += old_section("ОБЛАСТЬ И ДОСТОВЕРНОСТЬ", "КАК ПОЛЬЗОВАТЬСЯ")
    lines += old_section("СВОДКА УРОВНЯ РАЗБОРА", "КАРТА РЕКОНСТРУКЦИИ И НЕЗАКРЫТЫЕ ВОПРОСЫ")
    plan_start = old_lines.index("КАРТА РЕКОНСТРУКЦИИ И НЕЗАКРЫТЫЕ ВОПРОСЫ")
    plan_end = next(i for i, v in enumerate(old_lines) if v.startswith("ПРИОРИТЕТЫ СЛЕДУЮЩЕГО ПРОХОДА"))
    lines += old_lines[plan_start:plan_end]
    lines += ["[/SECTION coverage]", "", "[SECTION reviewed]", "ПОЛНЫЕ КАРТОЧКИ С АНАЛИТИЧЕСКИМИ ЗАМЕТКАМИ"]
    for key in sorted(blocks, key=lambda k: (list(TOPICS).index(topic_for(blocks[k])), k)):
        topic = topic_for(blocks[key])
        record_lines = records[key].splitlines()
        record_lines.insert(1, f"  Навигация: {topic} ({TOPICS[topic][0]}); карта L={line_ref('MECHANIC', topic)}")
        # Keep the complete original dependency lists later in the card, while
        # exposing a few already reviewed neighbors with usable names up front.
        for label, heading, cap in (("Вызовы в каталоге", "Разобранные вызываемые функции", 8),
                                    ("Вызывается из (только разрешённые текстовые связи)", "Примеры разобранных вызывающих функций", 3)):
            raw = review_field(records[key], label)
            neighbors = [k for k in re.findall(r"\b\w+:0x[0-9a-f]+", raw) if k in blocks and k != key]
            if neighbors:
                at = record_lines.index("[/REVIEW]") + 1
                extra = ["  " + heading + " (лексические связи):"]
                extra += [f"    {k} | {review_field(blocks[k], 'Предлагаемое имя')} | L={line_ref('FUNCTION', k)}"
                          for k in neighbors[:cap]]
                if len(neighbors) > cap:
                    extra.append(f"    Ещё {len(neighbors) - cap}: полный список адресов ниже в карточке.")
                record_lines[at:at] = extra
        lines += ["", *record_lines]
    lines += ["[/SECTION reviewed]", "", "[SECTION pending]",
              "ОСТАЛЬНЫЕ КАРТОЧКИ — известные структурные признаки не означают готовность к переносу.",
              "Порядок: модуль, затем адрес. Для поиска имени/строки используйте --find, для одной записи — --show."]
    current_module = None
    for key, record in sorted(records.items()):
        if key in blocks:
            continue
        module = key.split(":")[0]
        if module != current_module:
            lines += ["", f"[MODULE_PENDING {module}]", MODULE_NAMES[module]]
            current_module = module
        lines += ["", record]
    lines += ["[/SECTION pending]", "", "[SECTION references]"]
    lines += old_section("УКАЗАТЕЛЬ VTABLE-КЛАССОВ", "ПОЛНЫЙ КАТАЛОГ")
    lines += ["[/SECTION references]", "", "[SECTION frontier]",
              "Высокое число текстовых входящих связей помогает найти общие зависимости; это не порядок реализации механик.",
              "В этой очереди могут быть CRT/защитные обёртки, которые не требуется переписывать как игровой код."]
    start = next(i for i, v in enumerate(old_lines) if v.startswith("ПРИОРИТЕТЫ СЛЕДУЮЩЕГО ПРОХОДА"))
    end = old_lines.index("ИНДЕКС СТАТИЧЕСКИ РАЗОБРАННЫХ ФУНКЦИЙ")
    lines += old_lines[start + 1:end] + ["[/SECTION frontier]"]
    # Some entries are whole multi-line records: count physical lines, not list items.
    result = "\n".join(lines) + "\n"
    anchors = {}
    for n, line in enumerate(result.splitlines(), 1):
        match = re.fullmatch(r"\[(SECTION|MECHANIC|FUNCTION) ([\w:.-]+)\]", line)
        if match:
            anchor = match[1] + " " + match[2]
            assert anchor not in anchors, anchor
            anchors[anchor] = n
    result = re.sub(r"@LINE\(([^)]+)\)", lambda m: str(anchors[m[1]]), result)
    assert {m[1]: m[2].rstrip() for m in REVIEW.finditer(result)} == blocks, "Review content lost in layout"
    assert {m[1] for m in FUNCTION.finditer(result)} == set(records), "Functions lost in layout"
    return result


def pending_records(text, module="all"):
    """Queue saved address records without REVIEW, including structural labels."""
    rows = []
    for match in FUNCTION.finditer(text):
        key, body = match[1], match[0]
        if module != "all" and key.split(":", 1)[0] != module:
            continue
        if REVIEW.search(body):
            continue
        rows.append((key, review_field(body, "Символ тела"),
                     review_field(body, "Статус"), review_field(body, "Файл")))
    return sorted(rows)


def read_catalog(find=None, show=None, mechanic=None, section=None, limit=20,
                 pending=None, offset=0):
    text = CATALOG.read_text(encoding="utf-8")
    if pending is not None:
        if limit < 1 or offset < 0:
            raise SystemExit("--limit must be positive and --offset nonnegative")
        rows = pending_records(text, pending)
        for key, name, status, path in rows[offset:offset + limit]:
            print(f"{key} | {name} | {status}\n  {path}\n"
                  f"  python tools/catalog_decompiled.py --show {key}")
        print(f"Without REVIEW: {len(rows)}; shown {len(rows[offset:offset + limit])}; "
              f"offset {offset}. Saved corpus only; not a whole-game completeness estimate.")
        return
    if show is not None:
        for m in FUNCTION.finditer(text):
            if m[1] == show.lower():
                print(m[0])
                return
        raise SystemExit("No such FUNCTION ID; specify module:0xaddress (use --find first).")
    if mechanic is not None or section is not None:
        kind, key = ("MECHANIC", mechanic) if mechanic is not None else ("SECTION", section)
        match = re.search(r"^\[" + kind + " " + re.escape(key) + r"\]\n.*?^\[/" + kind + " " + re.escape(key) + r"\]", text, re.M | re.S)
        if not match:
            raise SystemExit("Unknown section/mechanic; see the table of contents.")
        print(match[0])
        return
    if limit < 1:
        raise SystemExit("--limit must be positive")
    query = find.casefold().strip()
    if not query:
        raise SystemExit("--find requires a nonempty search term")
    found = []
    for m in FUNCTION.finditer(text):
        body = m[0]
        if query not in body.casefold():
            continue
        review = REVIEW.search(body)
        name = review_field(review[2], "Предлагаемое имя") if review else review_field(body, "Символ тела")
        summary = review_field(review[2], "Назначение") if review else review_field(body, "Назначение/граница знания")
        rank = (query != m[1].casefold(), query not in name.casefold(), review is None, m[1])
        found.append((rank, m[1], name, summary))
    for _rank, key, name, summary in sorted(found)[:limit]:
        print(f"{key} | {name}\n  {summary}\n  python tools/catalog_decompiled.py --show {key}")
    print(f"Matched {len(found)}; shown {min(limit, len(found))}.")


def build(notes):
    sources, identities, selected = load_sources()
    exports = load_exports()
    groups, names = resolve(sources, exports)
    blocks = review_blocks(notes, identities)
    keys = {m + ":" + a for m, a in groups}
    assert set(blocks) <= keys, "Review addresses absent from corpus: " + str(set(blocks) - keys)
    representatives = {}
    for key, group in groups.items():
        representatives[key] = sorted(group, key=lambda s: ("partial-pass" not in s["path"].parts, str(s["path"])))[0]
    incoming = defaultdict(set)
    outgoing = defaultdict(set)
    for (module, address), group in groups.items():
        for name in set(x for s in group for x in s["calls"]):
            candidates = names[(module, name)]
            if re.fullmatch(r"(?:thunk_)?FUN_[0-9a-fA-F]+", name):
                candidates = {"0x" + name.split("_")[-1].lower()}
            if len(candidates) == 1:
                target = next(iter(candidates))
                if (module, target) in groups:
                    incoming[(module, target)].add(address)
                    outgoing[(module, address)].add(target)
    counts = Counter()
    classification = {}
    for key, s in representatives.items():
        status, description = observation(s, exports[key])
        if key[0] + ":" + key[1] in blocks:
            status = "разобрана статически"
        counts[status] += 1
        classification[key] = status, description
    aliases = [s for s in sources if s["entry"] != s["requested"]]
    ambiguous = [s for s in sources if "не подтверждено" in s["address_basis"]]
    lines = [
        "CRY OF FEAR — КАТАЛОГ ФУНКЦИЙ И ПЛАН ВОССТАНОВЛЕНИЯ",
        "Срез сохранённого декомпила текущей генерации. Формат: UTF-8.", "",
        "ОБЛАСТЬ И ДОСТОВЕРНОСТЬ",
        f"Проверено по SHA-256 и включено файлов .c: {len(sources)}; записей модуль:адрес: {len(groups)}.",
        f"Статических разборов с описанием назначения: {len(blocks)}. Остальные записи — структурная опись, не готовая реконструкция.",
        f"Прежние captures с аналитическими заметками: {sum('captures' in s['path'].parts and s['module'] + ':' + s['entry'] in blocks for s in sources)} из {sum('captures' in s['path'].parts for s in sources)} файлов.",
        "Глубина ручного разбора различается: у больших функций часть ветвей, аргументов и полей остаётся неизвестной даже при наличии записи REVIEW.",
        f"Серверный общий проход содержит {sum('partial-pass' in s['path'].parts for s in sources)} из {selected} выбранных Ghidra функций; это не полный набор всей игры.",
        "Одна запись может ссылаться на несколько captures одной функции. Каждый исходный файл перечислен ровно один раз.",
        "Адреса — VA конкретной DLL, а не единое пространство всех модулей. Совпадения VA разных DLL не объединяются.",
        f"Селекторов внутри/вне возвращённого входа: {len(aliases)}; селекторов без отдельного подтверждения входа: {len(ambiguous)}.",
        "Никакой runtime-проверки в этом проходе нет. Псевдокод не является исходниками разработчиков и не собирается сам по себе.",
        "Предлагаемые имена — аннотации аналитика. FUN_/DAT_, this/in_ECX, типы, ABI и границы могут быть ошибками декомпилятора.",
        "Метки Library Function получены сопоставлением сигнатур Ghidra: встречаются ложные имена; не переносить их как факт.",
        "Вызовы/глобальные метки/строки извлечены из текста, а не из полного CFG/xref базы. Указатели и виртуальные вызовы не разрешены.",
        "Количество if/циклов описывает форму псевдокода, не точную сложность машинного кода. Упоминание глобальной метки не доказывает запись.",
        "Строки и классы — зацепки для проверки; по одному слову игровое назначение не присваивается.",
        "Оригинальные C-файлы и игровые ресурсы не изменяются. Источники и evidence ID сохранены возле каждой записи.", "",
        "КАК ПОЛЬЗОВАТЬСЯ",
        "Искать по адресу, имени класса, строке команды/ресурса или относительному пути файла.",
        "[FUNCTION module:address] — запись функции; [REVIEW ...] — сохраняемый ручной разбор.",
        "Чтобы уточнить назначение, редактировать блок REVIEW; генератор сохраняет его при повторном запуске.",
        "Обновление описи: python tools/catalog_decompiled.py (читает только текстовые выгрузки).",
        "Если менялись исходные C, сначала сверить/обновить их provenance: несовпадение SHA останавливает генератор.", "",
        "СВОДКА УРОВНЯ РАЗБОРА",
    ]
    lines += [f"  {status}: {count}" for status, count in sorted(counts.items())]
    lines += ["", "МОДУЛИ И ИДЕНТИЧНОСТЬ"]
    for module in sorted(identities):
        lines += [f"  {module}: {MODULE_NAMES[module]}", f"    SHA-256: {next(iter(identities[module]))}",
                  f"    Файлов: {sum(s['module'] == module for s in sources)}; записей: {sum(m == module for m, _ in groups)}"]
    lines += ["", "КАРТА РЕКОНСТРУКЦИИ И НЕЗАКРЫТЫЕ ВОПРОСЫ",
              "1. ABI и состояние: типизировать таблицы engine callbacks, entvars/private data, сохранение и восстановление; подтвердить thiscall/stdcall.",
              "   Начало: analysis/abi/capture.json, analysis/STATUS.md, GetEntityAPI/GetEntityAPI2/GiveFnptrsToDll.",
              "2. Игрок: здоровье, урон, stamina, движение, инвентарь, ключи, переключение оружия; восстановить связи server/client сообщений.",
              "   Начало: analysis/inventory/behavior.md, analysis/ui/inventory.md; далее ClientCommand, inventory callbacks и player virtual methods.",
              "3. Мир: двери, кнопки, trigger/Use/Touch/Think, взаимодействия, пазлы; фабрика entity лишь создаёт объект, не объясняет его AI/логику.",
              "   Начало: analysis/doors/README.md; связать vtable классов с KeyValue/Spawn/Use/Think и BSP entities.",
              "4. Бой и AI: оружие, патроны, melee, атаки NPC, расписания/tasks, условия, боссы; нужны поля объектов, vtable и control-flow, а не только exports.",
              "5. Кампания: смена карт, сюжетные флаги, скриптовые сцены, сохранения, концовки и co-op; текущая статическая опись не проверяет прохождение.",
              "6. Клиент: HUD, чат, меню, ввод, текст/шрифты, инвентарь, звук/музыка, OpenGL/Cg и эффекты; связывать сетевые поля с сервером.",
              "   Начало: analysis/ui/chat-client.md, analysis/ui/chat-server.md, analysis/menu/vgui.md, analysis/graphics/client-renderer.md.",
              "7. Паритет: переносить небольшие подтверждённые подсистемы; runtime-проверки отдельно по AGENTS.md, без захвата рабочего стола.",
              "   Библиотечные CRT/контейнеры не следует ошибочно считать игровыми механиками или приоритетом ручного переписывания.",
              "У всех ещё не разобранных записей статус сохранён явно. Следующий проход должен уменьшать этот список, а не только переименовывать FUN.",
              "", "ПРИОРИТЕТЫ СЛЕДУЮЩЕГО ПРОХОДА (число входящих текстовых связей, только этот корпус)"]
    todo = [(len(incoming[key]), key) for key in groups if key[0] + ":" + key[1] not in blocks
            and not representatives[key]["library_match"]]
    for count, key in sorted(todo, key=lambda x: (-x[0], x[1]))[:40]:
        lines.append(f"  {key[0]}:{key[1]} {representatives[key]['name']} — {count}; {classification[key][0]}")
    lines += ["", "ИНДЕКС СТАТИЧЕСКИ РАЗОБРАННЫХ ФУНКЦИЙ"]
    for key, block in sorted(blocks.items()):
        name = next((x.strip() for x in block.splitlines() if "Предлагаемое имя:" in x), "")
        subsystem = next((x.strip() for x in block.splitlines() if "Подсистема:" in x), "")
        lines.append(f"  {key} — {name}; {subsystem}")
    classes = defaultdict(set)
    shared_strings = defaultdict(lambda: defaultdict(set))
    for (module, address), group in groups.items():
        for s in group:
            for cls in s["classes"]:
                classes[(module, cls)].add(address)
            for literal in s["strings"]:
                if re.fullmatch(r'"[A-Za-z_][A-Za-z0-9_]{2,39}"', literal):
                    shared_strings[literal][module].add(address)
    lines += ["", "УКАЗАТЕЛЬ VTABLE-КЛАССОВ",
              "Это ссылки/присваивания vtable в телах, а не восстановленные определения классов или полный перечень их методов."]
    for (module, cls), addresses in sorted(classes.items()):
        lines.append(f"  {module} {cls}: " + ", ".join(module + ":" + a for a in sorted(addresses)))
    lines += ["", "ОБЩИЕ ИМЕНА МЕЖДУ МОДУЛЯМИ",
              "Точные совпадения коротких строковых литералов. Это точки поиска сообщений/интерфейсов, не доказанные сетевые пары."]
    for literal, modules in sorted(shared_strings.items()):
        if len(modules) > 1:
            lines.append("  " + literal + ": " + "; ".join(
                module + " " + ", ".join(sorted(addresses)) for module, addresses in sorted(modules.items())))
    lines += ["", "ПОЛНЫЙ КАТАЛОГ", ""]
    for (module, address), group in sorted(groups.items()):
        key = module + ":" + address
        s = representatives[(module, address)]
        status, description = classification[(module, address)]
        lines += [f"[FUNCTION {key}]", "  Символ тела: " + s["name"], "  Декларация Ghidra: " + s["signature"],
                  "  Статус: " + status]
        for row in exports[(module, address)]:
            lines.append("  Экспорт: " + (row["demangled"] or row["name"]) + "; evidence=" + row["evidence_id"])
        if key in blocks:
            lines += [f"[REVIEW {key}]", blocks[key], "[/REVIEW]"]
        else:
            lines.append("  Назначение/граница знания: " + description)
        if s.get("provider_name") and s["provider_name"] != s["name"]:
            lines.append("  Имя в индексе Ghidra: " + s["provider_name"])
        variants = {compact(clean(x["path"].read_text(encoding="utf-8"))) for x in group}
        if len(variants) > 1:
            lines.append(f"  Вариантов текста тела/типизации: {len(variants)}; ниже лексические данные объединены, эталон декларации — первый общий проход/первый capture.")
        for x in group:
            lines += ["  Файл: " + x["path"].relative_to(ROOT).as_posix(),
                      f"    SHA-256: {x['sha256']}; селектор={x['requested']}; вход={x['entry']}; основание={x['address_basis']}"]
            if x["requested"] != x["entry"]:
                lines.append("    ВНИМАНИЕ: селектор не равен входу возвращённой функции; не создавать отдельную функцию по селектору.")
            lines.append("    Provenance: " + x["metadata"] + ("; " + x["evidence"] if x["evidence"] else ""))
        for title, field in (("Классы vtable", "classes"), ("Именованные вызовы (лексически)", "calls"),
                             ("Глобальные метки (упоминания)", "globals"), ("Строки/ресурсы", "strings"),
                             ("Метки строк Ghidra (не точный текст)", "string_labels"),
                             ("Метки указателей (не разрешённые вызовы)", "pointer_labels"),
                             ("Машинные диапазоны из экспорта (псевдокод может разворачивать thunk)", "ranges"),
                             ("Предупреждения Ghidra", "warnings")):
            values = list(dict.fromkeys(v for x in group for v in x[field]))
            if values:
                lines.append("  " + title + ":")
                lines += ["    " + v for v in values]
        if any(x["indirect"] for x in group):
            lines.append("  Есть косвенные указатели/вызовы: получатели не разрешены по одному тексту.")
        outs = sorted(outgoing[(module, address)])
        ins = sorted(incoming[(module, address)])
        if outs:
            lines.append("  Вызовы в каталоге: " + ", ".join(module + ":" + a for a in outs))
        if ins:
            lines.append("  Вызывается из (только разрешённые текстовые связи): " + ", ".join(module + ":" + a for a in ins))
        lines.append(f"  Форма эталонного тела: if={s['if']}, циклы={s['loops']}, switch={s['switch']}.")
        if s["returns"]:
            lines.append("  Выражения return (Ghidra): " + "; ".join(x or "void" for x in s["returns"]))
        lines += ["[/FUNCTION]", ""]
    partial = json.loads((ROOT / "decompiled/server/partial-pass/index.json").read_text(encoding="utf-8"))
    progress = corpus_progress(sources, groups, classification, blocks, identities, partial)
    result = organize_catalog(lines, blocks, progress)
    # Ensure every source is accounted for and every human review survived.
    assert result.count("  Файл: ") == len(sources)
    assert len(REVIEW.findall(result)) == len(blocks)
    progress["catalog_sha256"] = hashlib.sha256(result.encode("utf-8")).hexdigest()
    # Each file is replaced atomically. The hash detects a stale JSON if the
    # process stops between publications; neither file is truncated in place.
    atomic_write(CATALOG, result)
    atomic_write(CATALOG.with_name("PROGRESS.json"), json.dumps(progress, ensure_ascii=False, indent=2) + "\n")
    print(json.dumps({"files": len(sources), "entries": len(groups), "reviews": len(blocks),
                      "reviewed_c_files_percent": progress['totals']['reviewed_c_files_percent'],
                      "reviewed_address_records_percent": progress['totals']['reviewed_address_records_percent'],
                      "source_reconstruction_percent": progress['source_reconstruction']['percent'],
                      "selector_mismatches": len(aliases), "unconfirmed_entries": len(ambiguous),
                      "status": dict(counts), "output_bytes": CATALOG.stat().st_size}, ensure_ascii=False))


def atomic_write(path, text):
    temporary = None
    try:
        with tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", newline="\n",
                                         dir=path.parent, prefix=".catalog-", suffix=".tmp",
                                         delete=False) as f:
            temporary = Path(f.name)
            f.write(text)
            f.flush()
            os.fsync(f.fileno())
        temporary.replace(path)
    finally:
        if temporary is not None and temporary.exists():
            temporary.unlink()


if __name__ == "__main__":
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--notes", action="append", default=[], help="Merge analyst JSON; reviews persist in the text catalog")
    reading = parser.add_mutually_exclusive_group()
    reading.add_argument("--find", help="Search saved function cards; no regeneration")
    reading.add_argument("--show", help="Read one function by module:0xaddress")
    reading.add_argument("--mechanic", help="Read a mechanic guide and its short function index")
    reading.add_argument("--section", help="Read a section by its stable ID")
    reading.add_argument("--pending", nargs="?", const="all", choices=["all", *MODULE_NAMES],
                         help="List saved addresses without REVIEW, optionally by module; no regeneration")
    parser.add_argument("--limit", type=int, default=20, help="Maximum search matches (default 20)")
    parser.add_argument("--offset", type=int, default=0, help="Skip this many --pending entries (default 0)")
    args = parser.parse_args()
    if args.offset and args.pending is None:
        parser.error("--offset requires --pending")
    if any(value is not None for value in (args.find, args.show, args.mechanic, args.section, args.pending)):
        if args.notes:
            parser.error("--notes cannot be combined with a read-only operation")
        read_catalog(args.find, args.show, args.mechanic, args.section, args.limit, args.pending, args.offset)
    else:
        build(args.notes)
