# Dual weapon: flashlight action, idle, metadata and sequence selectors

Pass185. Static original hl.dll only. Eight new primary bodies and eight full support bodies compared with native bytes; no game execution or changes. W=CDualWeapon, P=[W+160], V=[P+4], WV=[W+4], R=102118c0, G=*10223188. Addresses/offsets hexadecimal; IDs and animation numbers in tables decimal. Exact binary/corpus hashes and six remap tables are retained in evidence.json.

## 0x10031ca0 — CDualWeapon_ToggleFlashlight_ByHand

Переключает общий player flashlight latch и bit8 поля P5d0, запускает animation3 выбранной руки и ставит её attack cooldown0.5s.

Thiscall ECX=W, один stack DWORD с используемым low byte mode, RET4. Полные routes10034480 и10035800 плюс их native remaps подтверждают: weaponID1→эта функция; primary W204 передаёт1, secondary W200 передаёт0. Внутри самого action нет проверки ID. Свежий P.V.flags1a8: bit40000 установлен→return, bit200 отсутствует→return. Не приписывать первому bit SDK-смысл без game-specific field proof. Mode читается как BYTE и сохраняетсяBL: любой nonzero выбирает W1cc,zero W1d0. COMISS(selectedDeadline,now)/JA отклоняет только ordered deadline>now; equality допускается, unordered не даётJA при masked FP exception. W128/R110, suicide state, ammo, pressed bits, battery и наличие предмета здесь не проверяются.

Сначала EmitSound100fc9f0(WV.edict,channel1,"items/flashlight1.wav",float1,float0.8,flags0,pitch100); ADD ESP1ch. Только ПОСЛЕ звука свежий P1ea8 нормализуется в DWORD(old==0), через XOR EAX/SETE AL/full DWORD store. Любое старое nonzero, включая отрицательное, становится0. Mode nonzero→10038f10(R,current P,3), то есть P418 и DualAnim; mode0→W.virtual198(3,1,0). Это анимация выбранной руки, а не два независимых flashlight состояния.

После animation callbacks заново читает owner, P1ea8 и P5d0. Если latch nonzero, bit8 устанавливается только если отсутствовал; иначе bit8 очищается только если был. Другие bits сохраняются, при уже правильном значении самого store нет. Нельзя заменить это XOR8 или использовать bool snapshot до animation: callbacks могут менять latch/owner. Затем fresh now расширяетсяfloat→double, ADDSD literal0.5, сужаетсяfloat32; результат только в W1cc при mode!=0, иначе W1d0. Idle/P308/другой attack deadline не меняются. Full source body не отправляет отдельное flashlight message, не создаёт beam/light entity и не описывает renderer emission; downstream rendering/flags consumers отдельно.

## 0x10031e90 — CDualWeapon_GetItemInfo

Полностью заполняет11 DWORD ItemInfo контейнера двойного оружия и возвращает full EAX1.

ECX=W, stack ItemInfo*, RET4; vtable101ad704+13c. Имя=WV.classname string_t+G.stringBase, безAllocString/копии/NULL проверки. Native store order: name+18; ammo1 pointer+8=0,maxAmmo1+c=−1; ammo2 pointer+10=0,maxAmmo2+14=−1; maxClip+1c=−1; slot+0=2,position+4=0; id+20=15; weight+28=1; flags+24=2. Layout закреплён weapons.h, не выведен только из соседства values. Это metadata wrapper weapon15, а не характеристики каждого из двух вложенных weapons. Flags2 соответствует SDK ITEM_FLAG_NOAUTORELOAD; фактическое потребление flags shared CoF frame см. server-glock-frame, не обещание поведения обычного HL SDK.

Записывает именно все поля указанной структуры, не обнуляет неизвестные хвостовые bytes, W168 или inventory. Оба ammo names NULL и maxClip−1 не запрещают hand ammo counters: последние обслуживаются отдельными dual routines. Значение slot2 в ItemInfo не объявляется номером inventory list без отдельного virtual180 binding.

## 0x10032070 — DualWeapon_SequenceSelectorA

Возвращает номер sequence по ID, стороне/счётчику патронов либо текущему состоянию flare; полная таблицаA приведена ниже.

Cdecl(id DWORD, mode low BYTE, player P), plain RET; исходный ECX не используется. DEC id и unsigned compare14h дают диапазон1..21; остальныеfullDWORD→EAX−1. Remap10032138[21]→10 pointers10032110. ID3/7 читают P5dc при mode!=0,иначеP5e0, и различают только zero/nonzero; отрицательные counts относятся к nonzero. ID13 вызывает100e0310 с ECX=P,arg13; NULL→−1,иначе F.V.iuser1(+248)==1 выбирает active sequence14, любое другое значение11. Для остальных поддержанных IDs не разыменовывает P.

Полный EAX int, не byte predicate. Нет animation call, времени, writes, validation P или собственного сравнения ID с active weapon. Назначение именно A/B/C как конкретных фаз sprint/jump не доказано: эти имена обозначают три разные таблицы, а не восстановленные original symbols. Связи с callers остаются открыты; отсутствие прямого текстового вызова в saved C само по себе не доказывает dead code.

## 0x10032150 — DualWeapon_SequenceSelectorB

Вторая таблица номеров sequence с отдельными значениями для loaded/empty Glock и P345, а также active/inactive flare.

Cdecl(id,mode low BYTE,P), plain RET, full EAX. Bounds unsigned(id−1)<=20, remap10032228[21]→11 pointers100321fc. ДляID3/7 тот же выбор P5dc/P5e0 и только zero/nonzero. ID13 делает новый FindWeaponById(P,13) и проверяет найденный F.V.iuser1 ровно1: absent→−1,active→13,остальные→10. Прочие unsupported IDs→−1, поддержанные константы в таблицеB. Нет использования W, кэширования найденного flare между вызовами A/B/C, изменения state или проигрывания sequence. Не заменять на A−1: например ID10 даёт1, а A даёт6.

## 0x10032240 — DualWeapon_SequenceSelectorC

Третья таблица sequence; учитывает выбранный hand clip для ID3/7 и состояние найденной flare дляID13.

Cdecl(id,mode low BYTE,P), plain RET, full EAX. Remap10032314[21]→10 pointers100322ec; unsigned boundтотже. ID3: clip nonzero→10,zero→11; ID7: nonzero→10,zero→13. Clip=P5dc если mode!=0,иначеP5e0, любая отрицательная величина считается nonzero. ID13: FindWeaponById(P,13)==NULL→−1, F.V.iuser1==1→12,иначе9. Прочие значения в таблицеC, unsupported→−1. Независимаятаблица, не арифметическое смещениеA/B. Lookup helper обходит6 inventory chains, вызывает node.virtual174 и сравнивает ID возвращённого item; полное support body закреплено. Дополнительных owner/lifetime guards в selectors нет.

## 0x10036610 — CDualWeapon_WeaponTimingPredicate_False

Возвращает full EAX0 без аргументов и без чтения объекта; concrete vtable slot1d0.

Ровно3 bytes XOR EAX,EAX;RET. Это не setter, не сброс Think и не floatreturn. Vtable101ad704+1d0 указывает сюда. Связь со shared frame описана в server-glock-frame: результат передаётся третьим argument readiness helper, который игнорирует этот argument, но также участвует в выборе threshold neutral ветки. Поэтому нельзя объявлять hook глобально неиспользуемым или переименовать его в «запрет оружия» только из constant0. Exact source-level имя/все другие consumers остаются внешним знанием.

## 0x10036e00 — CDualWeapon_WeaponIdle_MainHand

Обслуживает idle основной модели по W200; часть ID обновляет deadline по длительности текущей sequence, а ID10/13 возвращаются после animation без обновления таймера.

Thiscall ECX=W,no stack args,plainRET; slot1c4. ДО всех guards вызывает100dfea0(P,localVector,rawfloat3db27eb6); фактический helper получает два stack DWORD,RET8, копирует толькоG.forward28/2c/30 вoutput и игнорирует исходный ECX/второйfloat. Скопированный vector дальше не используется; это не autoaim/MakeVectors/trace. Затем COMISS(W1d8,now)/JA; W128!=0; W140!=0; DWORDR110!=0 — каждый ведёт кreturn. Затем1011ab20 загружает fresh now вST0, FSTP localfloat32 и повторный COMISS(W1d8,localnow)/JA. Наконец один новый now snapshot используется для W1cc/ W1d0 COMISS/JA. Равенство допускается,unordered не даётJA приmasked FP exception. Эти чтения/проверки сохраняются отдельно, не схлопываются в один time read.

Свежий W200 проходит unsigned ID1..21 bound; remap10036fe0[21] и9 pointers10036fbc задают таблицу idle ниже. Все animation calls именно W.virtual198(sequence,1,0), включая телефонную branch sequence5, где Ghidra скрывает два уже лежащих аргумента. ТелефонID2 использует P1e98==0→0,любойnonzero→5. ID3/7 используют P5e0!=0→0,zero→1. ID13 ищет F=FindWeaponById(currentP,13); NULL→return, F.V.iuser1==1→5,иначе2; после animation сразуreturn. ID10 animation2 тоже сразуreturn. Они не устанавливают W1d8, следовательно сохранённый deadline может оставаться уже истёкшим; реальное повторение определяется caller cadence.

ДляID1/2/3/6/7/12/16/19/21 после animation общий tail. ID5/14 входят в тот же tail БЕЗ animation, используя существующий player weaponanim. Tail сначала PUSH current P.V.weaponanim(+21c), затем PUSH WV.edict; engine GetModelPtr10223070 получает только edict. ADD ESP4 оставляет ранее помещённый sequence, затем PUSH modelResult и CALL1000f390(model,sequence), ADD ESP8. Не приписывать sequence вторым аргументом GetModelPtr. Model duration возвращаетсяST0, послеfresh G pointer FADD(now) и единственный FSTP→W1d8. Это x87 addition к результату уже float32 duration, а не double constant или SSE ADDSS.

Duration support: NULL model либо signed sequence>=numseq(a4)→0; отрицательный sequence отдельно не отсекается. Descriptor=base+seqindex(a8)+sequence*b0, numframes(+38)>1 →float32(numframes−1)/fps(+20), расширенный вST0; иначе0. FPS zero/negative/NaN здесь не исправляется. Owner/edict не проверяются. Idle не меняет attack deadlines, не выбирает правую модельW204, не расходуетammo, не сбрасывает Think и не вызываетreload. Full routine не даёт гарантию playable sequence validity для каждого пользовательскогоmodel.

## 0x10038d50 — weapon_dualweapon_ExportFactoryThunk

Экспорт weapon_dualweapon ordinal816 пересылает исходный cdecl entvars* аргумент в уже разобранную фабрику1002f180.

Native body ровно5 bytes JMP1002f180; собственного prologue,return,Spawn и inlineallocation здесь нет. Saved Ghidra C показывает развёрнутую фабрику, поэтому нельзя считать её второй независимой реализацией. Полный support1002f180 подтверждает size220h, vptr101ad704, pev+4, existing-private-data reuse с возвратом прежнегоEAX; CreateEntity толькоприNULLpev. Allocationfailure содержит фактический XOR EAX/EAX;MOV[EAX+4],ESI, а не безопасный NULLreturn. Это унаследованная граница factory, не дополнительное действие export. Original export/function RVA/ordinal перепроверены непосредственно поPE.

# Complete local selector tables

P clip = mode low byte nonzero ? P5dc : P5e0. В ячейках loaded/empty означают nonzero/zero, а не positive/nonpositive. Flare — результат нового inventory lookup длякаждого вызова, state active только exact1.

| ID | A | B | C |
|---|---:|---:|---:|
|1|6|5|4|
|3|14 / 15|12 / 13|10 / 11|
|6|15|14|13|
|7|12 / 15|11 / 14|10 / 13|
|10|6|1|5|
|12|12|11|10|
|13 active / other / absent|14 / 11 / −1|13 / 10 / −1|12 / 9 / −1|
|16|7|6|5|
|19|15|14|13|
|21|14|13|12|
|all others|−1|−1|−1|

| Idle W200 | animation | update W1d8 |
|---|---|---|
|1,12,19,21|0|duration tail|
|2|P1e98 zero0 / nonzero5|duration tail|
|3,7|P5e0 nonzero0 / zero1|duration tail|
|5,14|none|duration tail, existing weaponanim|
|6|5|duration tail|
|10|2|no|
|13|flare state1→5,other→2,absent none|no|
|16|15|duration tail|
|all others|none|no|

# Current remaining boundaries

These eight entries now have full local-body descriptions. Still open: original caller/phase mapping for selectors A/B/C, remaining concrete dual firearm actions (Glock/P345/revolver), lantern/phone branches, cancellation and inventory synchronization around reload, renderer consumption of flashlightflags, model/runtime parity. Previous reload packet retains its cwd-gate limitation. Historical contracts are not rewritten; WORKBOARD/TOPICS carry the current queue. No claim that weapons or the game are fully reconstructed follows from these tables.
