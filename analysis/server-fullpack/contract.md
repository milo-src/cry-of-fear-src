# Состояние сетевой сущности и границы usercmd — PASS113

Статический анализ оригинального server hl.dll, SHA-256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Полностью прочитаны шесть сохранённых C и соответствующие native bodies. Игра не запускалась, перенос не выполнялся. capture.py сохраняет байты, DLL_FUNCTIONS, 102 native ENTVARS descriptors и SDK layout; verify.py независимо проверяет PE и адресные утверждения. Ранее trigger-visibility-audit описывал лишь часть AddToFullPack; здесь разобрано всё локальное тело, включая заполнение state и ошибки выхода.

## ABI и граница SDK

DLL_FUNCTIONS по адресу 102119f8: slot39/10211a94 = AddToFullPack10018870, slot43/10211aa4 = CmdStart1001dad0, slot44/10211aa8 = CmdEnd1001da90. Это native значения таблицы, имена аргументов сопоставлены с закреплённым eiface.h. Engine callback table base10222f48: slot126 CheckVisibility,135 SetGroupMask,71 IndexOfEdict,72 PEntityOfEntIndex,69 PEntityOfEntOffset,3 ModelIndex.

E/H — edict сущности/получателя; V=E+80h, P — private object. Native getter10018cd0 передаёт edict+80 в player factory; CmdStart/End читают edict+28c (native V.pContainingEntity+20c), затем edict.private+7c. Не смешивать edict offsets с private offsets или entvars offsets.

layout.py вычисляет фиксированный 32-битный layout SDK, а не утверждает его равенство CoF. Native ENTVARS до light_level124 совпадает по смещениям с SDK; native sequence12c/frame134/renderfx160/health164 расположены на четыре байта позже SDK sequence128/frame130/renderfx15c/health160. Между light_level и sequence остаётся native gap128, его смысл здесь не установлен. Native pContainingEntity20c/groupinfo244 подтверждены кодом, SDK даёт208/240. Самостоятельно вставлять туда произвольное поле нельзя. Для всех именованных saved-полей ниже используются native descriptors; для state layout применяется SDK entity_state размер154h, сверенный с native destination operands и ранее разобранными клиентскими потребителями.

## 0x10018870 — AddToFullPack_FilterAndBuildEntityState

Подготавливает entity_state для конкретного получателя: фильтрует видимость/owner/group, заполняет общие и player-specific поля. Возвращает 0 при исключении, 1 при заполненном state. Семь cdecl аргументов: state S, entity number, edict E, host H, hostflags, player, pSet; plain RET. Проверок NULL для S/E/H/globals в теле нет. Ни сериализация delta, ни доставка/отрисовка клиента этим callback не выполняются.

Фильтры идут в точном порядке. (1) При V.effects==80h и E!=H вернуть0; это равенство всему DWORD, НЕ bit-test, поэтому81h не отсекается этим условием. (2) modelindex==0 →0. (3) Если 32-битная сумма globals.pStringBase+V.model равна0 →0; строка не разыменовывается и пустота первого символа не проверяется. V.model==0 при ненулевой string base сам по себе эту проверку проходит. (4) Для E!=H: FL_SPECTATOR04000000h →0; renderfx70/137/85 обходят CheckVisibility, прочие требуют его ненулевой результат для(E,pSet). Для E==H обе проверки spectator/PVS пропущены, но model/effects-условия выше сохраняются. Renderfx162 телескопа НЕ входит в три исключения PVS.

(5) Если (V.flags&FL_SKIPLOCALHOST100h)!=0, (hostflags&1)!=0 и V.owner==H, вернуть0. Само E==H это условие не отменяет. (6) Если H.groupinfo!=0: SetGroupTrace(H.groupinfo,0); при E.groupinfo!=0 читается глобальная операция10231058. При op0 отсутствие пересечения масок даёт0; при op1 наличие пересечения даёт0; другие op не отвергают. При принятии вызывается UnsetGroupTrace. ВАЖНО: оба reject-перехода после SetGroupTrace идут прямо к return0, минуя UnsetGroupTrace. Если H.groupinfo==0, оба helper вообще не вызываются. SetGroupTrace записывает op0 до внешнего engine callback; поэтому штатная локальная цепочка выбирает AND, но последующее чтение global сохранено в контракте, без предположения о неизменности callback state.

Только после всех фильтров memset(S+8,0,14ch) очищает диапазон8..153h; S.number=аргумент e, S.entityType=(V.flags&20000000h)?2:1 (ENTITY_BEAM/ENTITY_NORMAL). При любом раннем return0 S не меняется самим телом; group state при позднем reject уже мог измениться. Animtime: double(V.animtime)*1000.0 → CVTTSD2SI → double(result)/1000.0 → float в S+5c. Это усечение к нулю, не округление; исходник double множителя1000 закреплён. NaN/overflow требуют native CVTTSD2SI semantics (при маскированном invalid — INT_MIN), не безопасной произвольной конверсии языка.

Основные переносы (S offsets; V offsets native): origin S10←V08, angles S1c←V50, mins S7c←Vdc, maxs S88←Ve8, startpos Se4←V8c, endpos Sf0←V80, impacttime Sfc←V98, starttime S100←V9c. Каждая vec3 копируется QWORD+DWORD. Modelindex S28←Vb4, frame S30←V134, skin S38←lowWORD(V110), effects S3c←V118, scale S40←V148, solid S3a←lowWORD(V10c), movetype S58←V108, sequence S2c←V12c, framerate S60←V13c, body S64←V114. Colormap S34 получает IndexOfEdict(E), НЕ V.colormap.

Если player==0 и V.animtime не равен ordered0 (NaN также проходит эту проверку), а все три V.velocity20/24/28 ordered==0, ставит S.eflags44|=EFLAG_SLERP1. Ненулевая или NaN velocity блокирует флаг. Сам velocity S70..7b НЕ копируется и остаётся нулевым из memset; проверка неподвижности и передача velocity — разные вещи.

Controller копируется побайтно: S68..6b←V140..143; blending только два байта S6c..6d←V144..145, оставшиеся два байта state.blending нулевые. Rendermode S48←V14c; renderamt S4c=CVTTSS2SI(V150); renderfx S54←V160. Rendercolor S50/51/52 получает lowBYTE(CVTTSS2SI(V154/158/15c)); clamp0..255 отсутствует, дробь отбрасывается и затем сужается до8бит. Так установлена server packing-часть пути CAsylumLookAt.renderfx162 → S.renderfx54 → client.curstate.renderfx304 из PASS110; engine delta codec/доставка и карты по-прежнему отдельные границы.

S.aiment94 сначала0; при V.aiment198!=NULL записывает IndexOfEdict(aiment) без проверки диапазона. S.owner98 сначала0; ненулевой V.owner19c преобразует IndexOfEdict и сохраняет только при signed1<=index<=globals.maxClients90. Непригодный player owner становится0, а ненулевой aiment не фильтруется таким же правилом.

При player==0: S.playerclassa8←DWORD[E+290] (V+210, native playerclass по сравнению ABI), return1. При player!=0: S.basevelocitybc←V2c (12bytes); S.weaponmodelb4=ModelIndex(stringBase+V.weaponmodelc0); S.gaitsequenceb8←DWORD[E+1b0] (V130); S.spectatorb0=V.flags&04000000h, НЕ boolean1; S.friction9c←V120; S.gravitya0←V11c; S.usehullc8=(V.flags>>14)&1; S.healthac=CVTTSS2SI(V164); return1. У weaponmodel нет отдельного NULL/string-empty guard. Native save table не содержит gaitsequence/playerclass, поэтому эти имена сопоставлены с ABI/назначением state, с явными числовыми источниками.

Остальные поля сохраняют нули memset: msg_time/messagenum, team, velocity, oldbuttons/onground/step/fall/FOV/weaponanim и весь state iuser/fuser/vuser tail104..153. В частности эта оригинальная функция НЕ копирует V.iuser1 для лестницы; прежняя адаптация SDK/Xash в trigger-visibility-audit была отдельным изменением переноса. Не выдавать её за original branch. Полнота текущего тела не означает, что downstream engine или другие callbacks никогда не меняют state.

## 0x10119fb0 — UTIL_SetGroupTrace

Записывает переданные mask/op в globals10231054/10231058 и делает tail JMP[10223164] = engine SetGroupMask(mask,op). Это cdecl с двумя stack DWORD; локальная функция не сохраняет предыдущие mask/op, не проверяет допустимость op и не создаёт scoped guard. Ghidra «jumptable» здесь ошибочен: это косвенный engine tailcall с исходными аргументами.

Native сначала пишет оба globals, затем восстанавливает те же значения в slots аргументов и снимает EBP перед JMP. Поэтому побочный эффект globals предшествует engine call. Возвращаемый EAX зависит от внешнего callback, собственный статус не оформляется. В AddToFullPack и CmdStart найденные вызовы передают op0.

## 0x1011a870 — UTIL_UnsetGroupTrace

Устанавливает globals10231054/10231058 в0 и вызывает engine SetGroupMask(0,0), снимает8bytes, plain RET. Не восстанавливает прежнее состояние вложенной операции и не проверяет, кто установил маску. Globals обнуляются до вызова engine.

Это не RAII-деструктор с обязательным выполнением: AddToFullPack может вернуть0 после установки group без этого helper; CmdEnd вызывает его условно по текущему player groupinfo. Return value engine не превращается в самостоятельный boolean результата.

## 0x1001dad0 — CmdStart_CaptureExtendedUsercmdAndGroup

DLL_FUNCTIONS slot43: получает edict, указатель расширенной usercmd и random_seed. Читает [edict+28c]; если NULL, вызывает PEntityOfEntOffset(0), при NULL возвращает. Затем читает private+7c и при NULL возвращает. Не использует player factory и не вызывает virtual IsPlayer. Входной edict, cmd и найденное P.pev не защищены отдельными NULL guards.

Записывает DWORD[cmd+34] в P+c4. Затем P+233c=uint32(ordered float[cmd+c]>0.0), с COMISS/SETA; NaN даёт0. По client.md cmd+c принудительно используется как специальный 0/1 input, хотя в стандартном SDK там roll. Нельзя называть его forwardmove или обычным углом. Cmd+34 — расширение за стандартным SDK usercmd размер34h; исходное имя/смысл поля P+c4 пока не установлены.

Если [P.pev+244] groupinfo!=0, вызывает SetGroupTrace(groupinfo,0); при groupinfo0 не сбрасывает предыдущую глобальную маску. После возможного engine callback записывает третий аргумент random_seed в P+2288. Это подтверждённый producer seed, используемого spread/recoil/bullet helpers; полный lifetime и другие writers отдельно. Чтение seed идёт после group callback, не перед ним. Ни движения PM, ни оружейной атаки эта функция сама не выполняет.

В scanned PLAYER save table10217fe8 (207 records) нет descriptors с offsets c4/233c/2288. Это локальная сверка конкретной таблицы, а не доказательство отсутствия сериализации через другие таблицы/пакеты.

## 0x1001da90 — CmdEnd_ClearCurrentPlayerGroup

DLL_FUNCTIONS slot44. Разрешает edict.pContainingEntity и private object так же, как CmdStart: fallback PEntityOfEntOffset(0), возврат при NULL entity/private. Если текущий [P.pev+244] groupinfo ненулевой, tail JMP в UnsetGroupTrace; иначе plain RET. Никакого сохранённого в CmdStart флага установки маски не читает.

При изменении groupinfo между Start/End состояние определяется значением в End. Например groupinfo0 в End не вызывает reset даже после ненулевого Start; это статическая возможность, не наблюдённый runtime сценарий. CmdEnd не очищает P+c4/P+233c/random_seed, не меняет скорость и не восстанавливает прежнюю group mask.

## 0x10018cd0 — UTIL_PlayerByIndexChecked

Требует signed index>0 и index<=globals.maxClients90. Вызывает PEntityOfEntIndex(index); при NULL либо edict.free!=0 возвращает0. Затем требует хотя бы один бит edict.flags+228 из маски2008h = FL_CLIENT8 | FL_FAKECLIENT2000; наличие обоих одновременно не требуется.

Успешная ветвь заменяет собственный stack-аргумент на edict+80, снимает EBP и tail JMP в player factory100125e0. Возвращает её EAX. Это не terminal/non-returning call, несмотря на предупреждение Ghidra о flow model. Factory может создать private data, если их ещё нет, и возвращает существующий объект без проверки RTTI; поэтому данный helper не является строго read-only поиском. При отказе EAX0; cdecl caller сам снимает исходный аргумент. HP/deadflag/spectator/connection status здесь не проверяются.

Дополнительно перечитана factory100125e0 целиком как support: existing private возвращается без записи; новый блок281ch получает vtable101a4da8 и pev. При NULL результата AllocEntPrivateData native обнуляет EAX и затем пишет [EAX+4]=pev: это небезопасная failure-ветвь, не корректный returnNULL. При неудачном CreateEntity для NULL входа также нет последующего NULL guard. Эти особенности фабрики не превращать в гарантию безопасного отказа UTIL_PlayerByIndexChecked.

## Что осталось

Engine CheckVisibility/PVS, SetGroupMask и delta serialization/receive — не установлены одними callback pointers. Нужны producers renderfx70/137/85 и native gap128, полные оригинальные globalvars/edict/usercmd layouts, смысл cmd+34/P+c4 и P+233c, прочие writers seed2288, CmdStart/End reachability и изменения groupinfo во время команды. Для телескопа закрыта запись server state.renderfx/solid, но остаются engine delivery, lifetime, карты и input registration. Никаких изменений в исполняемой игре этот пакет не делает.
