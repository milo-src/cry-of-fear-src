# CCrab — Slower2 / krypande: атаки, звуки, урон и lifecycle

PASS261: 19 полных существующих C и native bodies оригинального server hl.dll: 18 относятся к CCrab, один соседний ObjectCaps — к CGib. Все 2831 байт прочитаны и сверены с PE. Оригинальный SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Свежие REA procedure_info сохранены двумя пакетами запросов (17+2); target не загружался и не исполнялся. Это статический REVIEW декомпиляции, не готовые собираемые исходники.

## Быстрый маршрут и границы

`monster_crab1002b720 → factory1002a880 → CCrab vptr101ac5a0`. Default model — `models/slower2.mdl`, skill category — `krypande`; название модели не заменяет RTTI/classname. COL101f982c/TypeDescriptor1021ccac содержит `.?AVCCrab@@`. Bounded pointer run+0..240 имеет 14 собственных virtual entries из этого пакета. Ещё четыре CCrab entry — factory/export и прямые helpers1002a9a0/1002ad50. KeyValue100bf970, Save100c1ec0, Restore100c19a0, MonsterInit100c0200 наследуются и не пересчитаны.

Соседний 1002af10 принадлежит CGib vptr101ac480+40, RTTI `.?AVCGib@@`; CCrab+40 имеет другой target1000df20. Уже разобранная CGib factory1002a8e0 не получает повторный REVIEW. Полнота bounded vtable не доказывает отсутствие других nonvirtual методов/aliases. Пробел 1002b22b..1002b4bf нельзя объявлять отсутствующим кодом по одному списку сохранённых C; его роль требует отдельного анализа, если туда ведут ссылки.

M=this, V=[M+4], G=*10223188, S=[G+98]; offsets/addresses/masks шестнадцатеричные. Десятичные физические величины обозначены явно или float. Полные независимые audits: audit-combat.md (4 тела/1350 байт), audit-behavior.md (6/701), audit-lifecycle.md (9/780). В audits замечания об отсутствии fixtures относятся к моменту первичного чтения; финальный scope задаёт verify.py. Callback freshness и snapshots намеренно различаются.

| Поле / слот | Роль |
|---|---|
| M214 / M368 | activity / deadline подавления damage conditions |
| M1fc BYTE | waiting-to-die gate перед PainSound |
| M21c | last hitgroup; TraceAttack пишет до вызова base |
| M2ec low bit80 | memory latch первого Killed |
| M200 bit04000000 | выбор attacker-private счётчика 670/674; имена не доказаны |
| M350 | raw ненулевой Classify override |
| V68/6c/70 | punch pitch/yaw/roll |
| V20/24/28 | velocity |
| G28/2c/30; G40/44/48 | текущие forward / right, не локальный snapshot до melee |
| 10226818/1c/20 | sk_krypande_health / dmg_one_slash / dmg_both_slash |
| virtualbc /238 | concrete10013550 deadflag!=2 /1002af30 PainSound |

Связи skill-полей подтверждены уже разобранным RefreshSkill100af810 и server-skill-refresh/skill-writes.tsv. Не считать содержимое on-disk globals фактическими runtime damage/HP. Sound tables и полные строки сохранены в evidence; нет подмены engine RNG распределением, выбранным автором реконструкции.

## 0x1002a880 — CCrab_EnsurePrivateFactory

Создаёт private CCrab размером 36ch или возвращает существующий объект; сохраняет оригинальные пути отказа, не гарантируя безопасный NULL-return.

cdecl(entvars*), plainRET, EBP/ESI сохранены. NULLinput → CreateEntity10222f9c, при успехе selectedpev=edict+80. Selectedpev записывается в исходный argument slot. Через pev20c получаем edict; nonNULL edict.private7c сразу возвращается без проверки класса, vptr/pev не меняются. Иначе PvAllocEntPrivateData10223044(edict,36ch=876decimal), result записывается в slotarg. Успех пишет только vptr101ac5a0 и+4=selectedpev. Нет memset/Spawn/constructor chain. CreateNULL приводит к чтению[0+20c], allocationNULL — к записи[0+4], не к graceful return. Allocator zeroing/ownership внешние; fixture останавливается перед invalid access.

## 0x1002a940 — CCrab_AlertSound

Выбирает alert-реплику с отдельными RNG для высоты и варианта; literal suffixes — 10/20/30, не 1/2/3.

Noargs thiscall/RET. Direct1002ad50 возвращает 0, поэтому native nonzero earlyexit недостижим. RandomLong(0,9), pitch=result+95decimal; затем RandomLong(0,2) выбирает mutable table102120a4: slower/slower_alert10.wav,alert20.wav,alert30.wav. После финального RNG freshownV.edict;100fc9f0(edict,channel2,sample,1f,.8f,flags0,pitch). Два RNG имеют только 2cdeclargs каждый, emitter7. Уже подготовленные soundscalars на stack не являются дополнительными RNGargs, как ошибочно выглядит Ghidra C. Нет timer/activity/healthgate; resultEAX incidental, не bool.

## 0x1002a9a0 — CCrab_AttackSound

Прямой helper проигрывает одну из двух attack-реплик; сам урон здесь не наносится.

Noargs thiscall/RET. После constantfalse1002ad50: RandomLong(-5,5), pitch+100decimal; затем RandomLong(0,1), table1021209c slower/slower_attack1.wav/attack2.wav. Emitter7args channel2/volume1/attenuation.8/flags0, freshownV.edict после RNG. Нет clamp индекса/нормализации pitch. HandleAnimEvent вызывает именно этот прямой helper после своего третьего RNG, не virtualoverride.

## 0x1002aa00 — CCrab_CheckRangeAttack1_False

Первый range predicate всегда возвращает 0 и потребляет два аргумента; noargs-прототип декомпилятора неверен по ABI.

XOR EAX,EAX;RET8. ECX и два DWORD(dot,distance) не читаются. Concrete slot170; не означает запрет melee или всех повреждений.

## 0x1002aa10 — CCrab_CheckRangeAttack2_False

Второй range predicate тоже постоянно 0 с RET8, но имеет отдельный адрес и virtual slot174.

Игнорирует оба входных DWORD и this; не объединять с первым адресом при учёте. Совпадающие 5nativebytes подтверждены непосредственно.

## 0x1002aa20 — CCrab_ClassifyOverrideOrSeven

Возвращает полный ненулевой overrideM350, иначе 7, без диапазонной проверки.

Thiscall/noargs/RET; TEST/CMOVNE. Negative/out-of-range overrides сохраняются. Native default7 соответствует SDK CLASS_ALIEN_MONSTER, а не CLASS_PLAYER из внешнего вида модели. ECX становится volatile fieldvalue.

## 0x1002aa40 — CCrab_HandleAnimEvent_MeleePunchAndSound

События 1/2/3 атакуют на дистанции 55, по-разному изменяют punch/velocity цели и выбирают звук попадания; неизвестные события идут в base.

Thiscall(event*),RET4; exact eventDWORD1/2/3, без NULLguard. Иные 100bf310(M,event) и return без ownRNG. Для 1/2:10087950(M,55f,CVTTSS2SI[1022681c],bits4,playerOnly0,unused0), для 3damage из 10226820. Пять DWORD/calleeRET20. Damageint truncates towardzero; maskedNaN/Inf/outofrange→INT_MIN; clamp нет. Helperpositive-damagegate может не доставить damage, но вернуть hitpointer. PUSH ECX перезаписан 55f и не добавляет extraeventarg.

NULLhit → misssound, а не silentreturn. NonNULLT удерживается через callbacks; targetflags lowBYTE&28 (CLIENT8|MONSTER20) разрешает локальные punch/velocity. Event1: rollV70=−18f, freshV.pitch68=5f, velocity−100f*G.right. Event2: roll+18,pitch5, velocity=100f*G.right+oldvelocity. Event3: pitch5, roll не трогается, velocity−100f*G.forward. Yaw6c не меняется. MULSS затем ADDSS/SUBSS с f32 накаждомшаге; XYQWORD затем ZDWORD. Это assignmentpunch, не addition. Gbasis читается после helper/internalcallbacks, не пересчитывается здесь; targetpev перечитывается после punchstores и затем snapshot для velocity. Flagfailure пропускает только punch/velocity.

Для любого nonnullhit freshT.vptr→virtual50. Firstresult0 сразу wall; иначе второй отдельный virtual50; second1→wall, всепрочие second→body, включая second0. Нельзя кешироватьпервыйрезультат или использовать RTTI. Затем RandomLong(-5,5)→pitch+100; variantRandomLong(0,2). Bodytable102120b8 hammer_strike1/2/3, wall102120c4 hammer_strike_wall1/2/3. NULLhit использует те же pitchRNG, variant(0,1) и miss102120d0 hammer_miss1/2. Все paths из slower/. Exactstrings/rawpointers в evidence. Нет indexclamp.

После RNG freshownV.edict→soundchannel1,volume1,.8,flags0,pitch. Затем накаждом recognizedevent ещё RandomLong(0,1), даже miss; nonzero→direct1002a9a0(M). RNG порядок pitch→variant→emit→optionalvoicegate и собственные RNGvoice существенен. Sound не гарантирует damageaccepted; callbacklifetime/actualMDLevents отдельно. Подробные arithmetic/snapshots в audit-combat.md; общий melee contractserver-monster-melee-geometry не пересчитан.

## 0x1002ace0 — CCrab_IgnoreConditions_ActivityDeadline

Дополняет inherited conditionmask только для melee activity в пределах deadline; flinch activities обновляют deadline, сохраняя исходную маску.

Noargs/RET. Base100bf880(M) первым; fullEAX сохранён в EDX. Затем freshM214. Activity1e: ordered M368>=G.time добавляет 300h (light/heavy damageconditions); equality проходит,NaN нет. Не пишет deadline. Activity1a ИЛИ 1b: только ordered now>M368 пишет f32(now+2f) через ADDSS101a1380, возвращает inheritedmask бездобавки. Иные activity без ownwrites. Нет initialization/clamp и не immunityHP. Не переносить 1a-only вариант Sawer; не заменять addition на double.

## 0x1002ad50 — CCrab_ConstantFalseSoundHelper

Оригинальный прямой helper всех трёх voice-функций постоянно возвращает 0; настраиваемого sound-suppression режима в его теле нет.

Полные 3 байта 33c0c3: XOR EAX,EAX;RET. Noargs, нет reads/calls/writes. Его исходное имя не доказано; label поведенческий. Nonzero earlyexit в callers — сохранённая, но недостижимая ветвь при неизменном helper. Не тестировать mocktrue как реальный путь оригинала.

## 0x1002ad60 — CCrab_Killed_StatsOwnerAndCorpse

Первый Killed обновляет счётчик атакующего, уведомляет владельца и готовит труп; повторный Killed прекращается через оригинальный false ShouldGib.

Thiscall(attackerpev,gibPolicy),RET8. LowBYTE M2ec&80 →direct1008ac70(M,policy), nativealways0/RET4, return не читая attacker. Truebranch к 10087940no-op недостижим; SDKgibpolicy неподставлять.

Первыйвызов: attackerpev20c без NULLattackerguard; NULLedict→PEntityOfEntOffset1022305c(0). Если edict/private nonNULL и private.virtuald0 fullEAX!=0, INCprivate670 при M200&04000000 иначе 674 (DWORDwrap). Имена counter не доказаны. Freshclassname+S→100befc0(M,name,private). Counter/rewardhelper до latch; reward не гарантирован и reentrancy неисключена. Затем capturedV, M2ec|=80; common/null.wav на channel1/volume1/.8/flags0/pitch100.

После sound freshV;M180|=100;M228idealState=8. OwnerV19c, при NULL также engineoffset0fallback;nonnullprivate→owner.virtual54(freshownpev). Не attacker callback. ShouldGibagain0. FreshV.flags lowBYTE&20 →M.Touch7c=0 до virtual144BecomeDead100876d0; freshV после. Онможетзаменить health=max_health*.5, не health0. Только orderedhealth<−99→+0;−99/NaN сохраняются. M228=8 ещёраз. Нет baseKilledcall/healthbar100177b0/Thinkcancel/removal/deadflag/actualState224store. Полный scope повторён nativeaudit, а несчитанпо сходству сдругиммонстром.

## 0x1002aed0 — CCrab_MonsterThink_BoneControllersAndBase

Каждый MonsterThink обновляет три bone controller случайными значениями, затем tail-переходит в общий MonsterThink.

Noargs thiscall. Для indices0,1,2 строго:RandomLong(-10,10)→signedint32-to-f32MOVD/CVTDQ2PS→1000eb70(M,index,value), затем FSTP ST(0) отбрасывает helperfloatresult. RNGcdecl2DWORD; ADDESP4 оставляетслот, перезаписанный floatvalue, indexpush и calleeRET8 очищаютправильно. Послетрёхитераций savedregsrestored;JMP100c0430 в 1002af03, без ownRET/scheduling. Нет health/time/enemy/fragsguard. Actualskeletalbehavior общего helper/resource внешнее; RNGrange не clamp, nearestINT_MAXrounds2147483648f.

## 0x1002af10 — CGib_ObjectCapsDontSave

Отдельный CGib ObjectCaps вызывает capability callback связанного объекта, но возвращает только FCAP_DONT_SAVE, отбрасывая его результат.

Не CCrab: binding101ac480+40=1002af10; nativeCCrab+40 другой. Thiscall/noargs/RET. ECX=[this+14]; nonNULL→related.virtual40() с ECX=related; затем EAX80000000 безусловно. NULLrelated даёттотже mask без callback. Не ORparentbits, но callbacksideeffects сохранить. После callbackoriginalthis нечитается; дополнительной vptrNULL проверки нет. CGibfactory1002a8e0 уже REVIEW, вновый count невходит.

## 0x1002af30 — CCrab_PainSound

PainSound сначала расходует RNG высоты, затем проверяет отдельный signed gate; вариант звука выбирается только при его прохождении.

Noargs thiscall/RET. Constantfalsehelper;RandomLong(0,9)→pitch+95, затем RandomLong(0,5). Signedresult<2 разрешает play, иначе return, ужеизрасходовав pitchRNG. Только passedgate→RandomLong(0,1)→mutable102120b0 pain1/2.wav и sound(freshownedict,2,sample,1,.8,0,pitch). NegativeinvalidRNGvalue тоже passesnativeJGE; validuniformrange далбы 2/6, но distribution непроверен. Нет damagearg/cooldown/healthgate. Неупрощатьдоединственного RNG илизаменять signedcomparisonunsigned.

## 0x1002afa0 — CCrab_PrecacheModelSoundsAndGibs

Запрашивает основную модель,15 звуков и два дополнительных ресурса в исходном порядке; mutable sound pointers читаются перед каждым вызовом.

Thiscall/noargs/RET, ESI сохранён. V.modelb8nonzero→S+handle, иначе models/slower2.mdl101ac7e4;10116990(path). Затем 6unsignedloops через 10116a30: body102120b8×3,wall102120c4×3,miss102120d0×2,attack1021209c×2,alert102120a4×3,pain102120b0×2. После 15sounds:10116990(models/slower_headgibs.mdl101ac7f8), затем 10116990(sprites/head_burst.spr101ac814). Всего 3modelrequests+15soundrequests. Последние 2cdeclargs очищаютсясовместно 8bytes, не extraarghelper. Table-slotcallbacks могут менятьследующие samples; не snapshot весьмассив. Нет resultgate/fallbackcustomfailure;resourceavailability внешняя. EAX последнего helperincidental.

## 0x1002b0a0 — CCrab_SetYawSpeedFromCvar

Yaw speed читается из cof_monsterhumanyawspeed, обрезается до int32 и снова преобразуется во float, без ограничения знака.

CVarGetFloat1022302c→ST0→FSTPf32→CVTTSS2SI→MOVD/CVTDQ2PS→freshVb0. Noargs/RET, нет frags/activitygate. MaskedinvalidNaN/Inf/outofrange→INT_MIN→−2147483648f; fractiondiscarded. FPmode неустанавливается, finalint-to-float использует MXCSR; fixture nearest необобщатьна allmodes.

## 0x1002b0e0 — CCrab_SpawnShortHullAndSkillHealth

Spawn задаёт humanoid collision hull высотой 36 и берёт defaultHP из sk_krypande_health только при ordered нулевом текущем HP.

Noargs thiscall, stack16aligned, preservesEBX/EBP/ESI. Virtual30Precache;freshV.modelcustom/default→SetModel10222f50(V.edict,path). CVarGetFloat(cof_monsterhumanscale)→ST0f32→CVTTSS2SI signedk. Mins=(floatNEG32(k),same,0),maxs=(floatk,same,36),1011a030(currentV,&mins,&maxs). NEG32 до float:INT_MINwrap,negativek/invertedbounds не clamp; не uniformmodelscale. Cleanup16 включаетранний cvararg.

FreshV.solid10c=3,movetype108=4,M31c=247; bodygroupcalls нет. Healthordered±0→rawf32global10226818; nonzero/negative/Inf/NaN сохраняются. Skillglobal можетбыть 0/negative/NaN, локальнонепроверяется. После storefreshV, иначе snapshotpreviousV. Viewofs178=(0,0,28),M208FOV=.5,M224state0,M304caps340h (USE|AUTO_DOORS|OPEN_DOORS). Virtual13cMonsterInit100c0200 и epilogue, нет postinitbodygroup. Нет ownM368deadlineinit/Saveblock/bossHUD/classnamewrite. Baseinit можетизменитьполя; stores неравныфинальному runtime состоянию.

## 0x1002b4c0 — CCrab_TakeDamage_ImpulsePainAndBase

Exact damagebits2 добавляет импульс и снижает damage через double0.3; затем может вызвать PainSound и всегда передаёт урон base TakeDamage.

Thiscall(inflictorpev,attackerpev,floatdamage,DWORDbits),RET16; fullbaseEAX. ExactCMPbits2, не masktest:3/82 specialpath обходят. Нет entryalive/frags/immunitygate. Exact2 без NULLinflictorguard:delta=ownorigin−((I.absmax+I.absmin)*.5), каждый scalarstepf32. Length²=(dy²+dx²)+dz² с MULSS/ADDSS; doubleSQRTSD,narrowf32; orderednegative→libm1016be90. Orderedzero length→(0,0,1);NaN не fallback, идёт reciprocal1/length и multiply. DamageForce10087da0(M,ORIGINALdamage)ST0→f32, после helperfreshownV; velocity+=direction*force с f32rounding,XYQWORD затем ZDWORD. Effective=f32(double(originaldamage)*double.3), не float.3. Effective сохраняется local, incomingdamage непереписан. Нет linkedtargetforward другого BookSimon.

Накаждом pathfreshvptr→virtualbc; concreteCCrab10013550 проверяет deadflag!=2, не health>0. FullnonzeroEAX→freshBYTE M1fc==0 разрешает freshvirtual238PainSound1002af30. Upperfieldbytes непроверяются. Независимо от alive/waiting/painresult далее 1008bc50(M,originalI,originalA,locallysavedeffective,originalbits), fullEAXreturn. Effective перечитываетсяиз local после callbacks, не volatileXMM0. Нет ownhealthdebit/lethalgate/rollbackimpulse; общий damageforce/base уже server-monster-damage. FP точности, callbacks и exceptions подробнее audit-combat.md.

## 0x1002b6b0 — CCrab_TraceAttack_RecordHitgroupAndBase

При nonzero либо NaN takedamage запоминает hitgroup до base TraceAttack; base вызывается даже при нулевом takedamage.

Thiscall(attackerpev,floatdamage,Vector3byvalue,TraceResult*,bits), семь DWORD/RET28. V.takedamage170 UCOMISS0/LAHF/TESTAH44/JNP: только ordered±0 пропускает store. Иначе trace+34→M21c без NULLtraceguard. Traceptr получендо gate, dereference тольков enabledbranch. Затем always1008c4d0 ссемьюисходными DWORD вправильномпорядке, vectorcopy через MOVSS; PUSH ECXreserve перезаписан damage, не extra-thisarg. BasecalleeRET28 очищаетновые args, wrapperRET28 исходные. BaseEAX неподменяется. Store нельзяудалятьиз-запохожегокода base:порядок/gates конкретногоклассаважны.

## 0x1002b720 — monster_crab_ExportThunk

Экспорт monster_crab — пятибайтовый JMP в factory1002a880, без собственной повторной аллокации или Spawn.

NativeE9 5b f1 ff ff;exportnameindex680/ordinalindex680/exportordinal681. PEnamepointer/ordinal/targetRVA сохранены. Originalargs/returnaddress и EAX семантика factory;expandedGhidraC неявляетсявторым 92bytebody.

## Оставшиеся границы

Это полныйлокальныйразбор 19 тел, не восстановлениевсего encounter/game. Отдельно: MDLeventtiming/bodycontrollers, actualresources/audio, engineRNGdistribution/traces, targetlifetime/reentrancy, ownM368alias/bulk/save writers, mapconfiguration и runtimefidelity. Save/Restoreinherited неозначаетпроверенный save-roundtrip. Combat4 телаимеютполный nativebyte/controlflow audit без instructionfixtures. Fixturehelpers/enginecallbacks замененыявными mocks; boundedexecution неисполняеторигинальную DLL и не доказываетэквивалентностьигре. Пакеты support непересчитаны, прежниеконтрактысохранены.

## Проверки пакета

fixtures_lifecycle.py: 871 сценарий / 62562 шага для восьми тел CCrab и отдельного CGib ObjectCaps. fixtures_behavior.py: 331 сценарий / 13233 шага для шести тел поведения. Итого 1202 сценария / 75795 шагов интерпретации сохранённых инструкций, с явными внешними mocks. Combat четыре тела не имеют instruction fixtures. Factory ошибки останавливаются перед invalid access; Think заканчивается на tail к base, не исполняя его тело. SSE/x87 fixtures используют masked exceptions и nearest rounding; arbitrary MXCSR, engine/resources и runtime equivalence не проверялись.
