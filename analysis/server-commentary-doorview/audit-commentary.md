# PASS275 — CCoFDevCommentary: caps, precache, spawn

Полностью прочитаны canonical C и native трёх новых тел: **310 bytes /87 instructions**. Original server `cl_dlls/hl.dll` SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. `audit-commentary.json` фиксирует для каждого тела entry/end/bytes, native hex/ASM/hash, полный список инструкций, source path/hash, literal и20 exact instruction points. DLL/игра не исполнялись. M=private object, V=[M+4], G=[10223188], S=[G+98], offsets hexadecimal.

## 0x1002c780 — CCoFDevCommentary_ObjectCaps

Всегда добавляет возможность Use с маской8 и наследует только бит2 caps прикреплённого parent; без parent возвращает0Ah.

Полное тело `[1002c780,1002c79c)`,28bytes/11instructions. Thiscall ECX=M, без stack arguments, обычный RET, EAX полный результат. Сначала ECX=[M+14]; приNULL EAX=2, затемOR8→10decimal. При nonNULL parent: EAX=[parent], call[parent.vtable+40] **с ECX=parent**, без аргументов; затем EAX&=2 иEAX|=8. Это один вызов, не вызов virtual40 самой commentary сущности. Остальные биты результата parent теряются; допустимый итог8 или10. Parent pointer берётся один раз; его изменение во время virtual call не ведёт к повторному lookup. Нет RTTI/free/serial guard и обхода всей parent chain в этом wrapper. Рекурсия при некорректном цикле зависит от virtual implementations, собственного depth guard нет. Не путать raw parent pointer с EHANDLE.

## 0x1002c7a0 — CCoFDevCommentary_Precache

Предзагружает заданную модель или `models/developer_commentary.mdl`, не загружая аудиофайл комментария.

Полное тело `[1002c7a0,1002c7cf)`,47bytes/16instructions. Thiscall без arguments, RET. Читает V.model+b8; ненулевой string_t превращает в S+handle, нулевой выбирает literal101acb64. Оба пути вызывают cdecl10116990(name), один DWORD, снимаемый POP ECX. Это существующий PrecacheModel_IfExternalFileExists wrapper, а не прямой engine PrecacheModel или SetModel. Имя literal иterminatingNUL закреплены raw. Handle−1/другие отрицательные значения не фильтруются, addressadditionDWORD может wrap; нет собственногоNULL/file/type/length guard после выбора. Ошибка helper не вызывает fallback на стандартную модель и не обрабатывается. EAX послеhelper остаётся, но метод не формирует boolean успеха. Noise/music fields и sound precache в этом теле отсутствуют.

## 0x1002c850 — CCoFDevCommentary_Spawn

Создаёт commentary marker с выбранной моделью, фиксированными bounds и отключённой solidity; назначает DevThink/DevUse, записывает исходное время и сбрасывает анимацию. Think назначается до scheduler, Use — после него.

Полное тело `[1002c850,1002c93b)`, 235 bytes / 60 instructions. Thiscall ECX=M, без аргументов, plain RET. ESI сохраняет M; local vectors занимают 24 bytes, используется EBP frame. Сначала свежий M.vtable.virtual30 Precache. После callback читается свежий V, его model+b8 и edict+20c; model0 выбирает literal101acb64, иначе freshS+handle. Engine SetModel через10222f50 получает cdecl(edict,name), два DWORD. Precache и SetModel выбирают модель отдельно: callbacks могут менять model/pev/stringbase. Результат предзагрузки не проверяется; SetModel всё равно вызывается.

После SetModel заново читается V и вызывается cdecl10119fe0(M,&V.origin+8), два DWORD. Это reviewed SetOrigin_WithConditionalPlayerCache: virtual+d0 и engine SetOrigin внутри helper, не только memcpy. После него снова V; local maxs=(13.0,13.0,19.0), V.solid+10c=0 (SOLID_NOT); local mins=(−13.0,−13.0,+0.0). С новым V из M+4 вызывается cdecl1011a030(V,&mins,&maxs), три DWORD. Нет DropToFloor, sequence-derived bbox или collision check. Порядок model→origin→solid0→bounds сохраняется.

SetOrigin arguments остаются на стеке через SetSize. ADD ESP,10h после SetSize удаляет 16 bytes из накопленных 20: остаётся последний DWORD SetOrigin (origin pointer). Native1002c8f1 перезаписывает этот слот значением float+0 для следующего virtual8; его RET4 потребляет оставшийся DWORD. Не добавлять лишний argument scheduler и не переносить очистку стека из ошибочной C-signature.

После SetSize свежая vtable M загружается по1002c8e3; ECX=M. По1002c8ea M.Think+78=1002c2a0 (DevThink), затем virtual+8(M,+0.0) по1002c8f8. Это передача нулевой relative delay существующему scheduler wrapper; не утверждение о немедленном выполнении callback прямо внутри Spawn и не гарантия next frame. Если scheduler изменит Think, такое изменение **не перезаписывается** в конце Spawn. Здесь нет loop и ожидания Think.

После scheduler берётся свежий V по1002c8fb, затем M.Use+80=1002c4b0 (DevUse) по1002c8fe. Далее freshG.time читается как DWORD и копируется в этот V.fuser4+264 по1002c90f. Это raw float copy без арифметики/сравнения/finite guard; NaN/signzero/Inf bits сохраняются. Следом отдельно перечитывается V для sequence+12c=0 и ещё раз для frame+134=0. В конце thiscall1000e9e0(M) ResetSequenceInfo, без stack arguments. Его reviewed contract обновляет rates/speed/looping/animtime/framerate/finished/eventtime. Нельзя заменять его только frame=0 или обещать, что callback не изменит последующее состояние. Все собственные записи sequence/frame предшествуют helper.

Spawn не устанавливает movetype/effects, не назначает Touch, не сбрасывает owner/noise/chapter/private fields, не проигрывает commentary и не проверяет unlock/dev_commentary. Исходные параметры и inherited state остаются, если их не меняют внешние helpers. Нет проверки результатов Precache/SetModel/origin/bounds/scheduler, rollback и lifetime protection. Fresh reads задокументированы для восстановления порядка; adversarial callback fixtures не означают, что реальные engine callbacks обязательно мутируют эти поля.

## Существующие связи и границы

1002c2a0 DevThink и1002c4b0 DevUse уже имели REVIEW, прежний scope был **только музыкальный**: непосредственный PlayMP3 для activator, сохранение/ослабление volume; при окончании повторная постановка saved player music pending. Это не было доказательством полного gameplay-контракта. Их полный статический разбор расширяется root отдельно в PASS275, без новых счётчиков за эти адреса.

**1002c7d0 — не KeyValue.** Existing server-unlock-actions/contract.md подтверждает PlayerInitUnlockGate, virtual+118, stack playerLike, RET4: spawnflag1/cvar`dev_commentary`/unlockmask400000 и запись recipient edict в euser1+298. Поэтому его нельзя регистрировать как разбор ключей либо дублировать как новое тело. Spawn выше его непосредственно не вызывает.

Dependencies: analysis/server-unlock-actions/contract.md; analysis/graphics/music-server-protocol.md; analysis/server-animation-state/contract.md; analysis/server-queue-b/contract-parent.md; canonical C1002c2a0,1002c4b0,1002c7d0,10116990,10119fe0,1011a030,1000e9e0,1000e1f0. Existing virtual8 convenience wrapper1000e1f0 принимает один float / RET4 и пересылает virtual4(delay,correction0); underlying10017110 имеет два arguments / RET8 и выбирает часы/MoveWith assist. Не смешивать эти ABI. Конкретная class vtable привязка закрепляется общей identity частью PASS275. Support не пересчитывается как новый разбор.

## Native instruction fixtures

fixtures_commentary.py: PASS **187 cases / 9803 steps / all87 instructions**. Интерпретируются все три оригинальных wrapper bodies; Spawn вызывает actual captured Precache nested, return counts / RET / nonvolatiles / stack canaries проверены. Parent caps/null/mask, model0/custom/raw signed handles, helper return0, геометрия, временные raw ±0/Inf/NaN, порядок Think/Use, сохранённый argument на стеке и fresh pev/vptr/time через callback mutation сценарии. External API/helper effects явно mocked. Полное instruction coverage не равно целевому runtime эквиваленту, выполнению engine/spatial/audio/animation или проверке игры. Подробности и команда — fixtures_commentary.md.
