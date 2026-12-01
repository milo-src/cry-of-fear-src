# CFlier / monster_nerd: lifecycle, persistence и sound defaults

Pass31: исходный server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; baseline2131 REVIEW /6524 pending. Только статический разбор. Все12 первичных C/native тел прочитаны целиком. M — private CFlier, V=[M+4] entvars, G=[10223188], S=[G+98]. Смещения hex, явно decimal значения отмечены. Полная vtable101afb7c и descriptors подтверждают layout; эффект engine/callback может выходить за локальное тело.

## 0x10040330 — CFlier_Factory

ABI cdecl, один stack entvars* E, plain RET с EAX private pointer. ECX не является входным this. При E==NULL вызвать engine CreateEntity10222f9c; ненулевой edict даёт E=edict+80h. Затем E.edict(+20c), если он ненулевой и edict.private(+7c) ненулевой, вернуть private как есть. Проверки класса, установки vtable/pev или Spawn в ветви reuse нет.

Иначе вызвать PvAllocEntPrivateData10223044(edict,3c0h). При успехе записать только object.vptr=101afb7c и object.pev(+4)=E; вернуть allocation pointer. Native RTTI у101afb7c называет CFlier. Таблица связывает Spawn2c→10041ec0, Precache30→10041910, Save38→10041b90, Restore3c→10041a40. Export monster_nerd10042550 — tail thunk сюда; имя export не означает отдельный private class.

При NULL CreateEntity E остаётсяNULL и затем читается [NULL+20c]. При NULL allocation native XOR EAX,EAX и запись [EAX+4]=E. Безопасный failure return отсутствует. Обнуление allocation engine, lifetime existing private и достижимость опасного пути остаются внешними условиями; падение не воспроизводилось.

## 0x10042550 — MonsterNerd_Export_CFlierFactory

Все native тело — пятибайтовый E9 JMP10040330. Сохраняет исходный stack entvars argument и return address; effective cdecl/RET и EAX private pointer как у factory. Это не дополнительный вызов Spawn или Precache и не второй constructor. Ghidra разворачивает factory в псевдокод export, но эти записи существуют только в целевом теле. PE name/ordinal/address сверены напрямую.

## 0x10041ec0 — CFlier_Spawn

ECX=M, без stack args, RET. Сначала fresh virtual30 Precache; для этой таблицы10041910. Затем engine SetModel10222f50(свежий V.edict,"models/flygare.mdl"). После callback передать текущий V и локальные mins(-12,-12,0), maxs(12,12,72) в cdecl1011a030, который вызывает engine SetSize. Нет проверки успеха precache/model/setsize; параметры не зависят от прежнего hull.

После SetSize поочерёдно перечитывать V и писать solid10c=3, movetype108=5, flags1a8|=1; M31c=m_bloodColor=247 decimal. Считать текущий float32 global102267c8 и скопировать в V.health164. Это mutable BSS tuning slot, не доказанное постоянное количество HP. Не назначать здесь guessed health и не подменять movetype5 на FLY по имени класса.

Далее V.view_ofs178=(+0,+0,-2), M208=m_flFieldOfView получает rawbf333333 (float32 около−0.7), M224=m_MonsterState=0, V.renderfx160 получает integer101 decimal. Native ENTVARS descriptor подтверждает renderfx/type10; это не health/damage или float101.0. Значение эффекта сохраняется численно без предположений о renderer. После этого fresh virtual13c без args, конкретно100c0200 MonsterInit. Последний callback вправе изменить перечисленные значения; Spawn не восстанавливает их после возврата.

MonsterInit support проверяет rules.virtualf0 и при отказе лишь ставит flags40000000h. Обычный путь копирует health164 в max_health1b4, назначает базовые deadflag/state/callbacks и schedule init think; его прежняя самостоятельная механика не становится новым REVIEW пакета. Spawn не задаёт nextSpitTime3bc, velocity, yaw speed, target, squad membership или instant attack. EAX не нормализован как success.

## 0x10041910 — CFlier_Precache

Без stack args, RET; тело не читает ECX/private fields. Сначала model helper10116990("models/flygare.mdl"). Затем sound helper10116a30 по mutable pointer tables в строгом порядке:102122f4[0..1] attack1/attack2;102122fc[0] снова attack1;10212300[0..1] alert1/alert2;10212308 pain;1021230c death;10212310 slice. Это8 вызовов, повтор attack1 сохранён. Каждый pointer читается непосредственно перед вызовом, таблицы не копируются заранее.

Затем model helper для sprites/bigspit.spr (EAX отброшен), sprites/tinyspit.spr (EAX→global10222e34), sprites/xssmke1.spr (EAX→10222e38), sprites/flier_spit.spr (EAX отброшен). Запись предыдущего индекса происходит непосредственно перед следующим model call. Два сохранённых DWORD могут быть0 при отказе helper; rollback и проверок нет.

Последние6 sound calls: flygare/flygare_acid_hit.wav, flygare/flygare_fallhit.wav, faster/faster_headhit1.wav, headhit2.wav, headhit3.wav, headhit4.wav (все последние четыре с префиксом faster/faster_). Всего5 model requests и14 sound requests, без dedup. Native helper10116a30 — tail JMP engine PrecacheSound; model helper10116990 отвергает NULL/empty/brush-leading* и требует LoadFileForMe успех, освобождает buffer и лишь затем вызывает PrecacheModel. Загрузка DLL/игры не выполнялась; наличие ресурсов или успешный backend precache не утверждается. Обычный возврат сохраняет EAX последнего sound helper, не специальный bool.

## 0x10041a40 — CFlier_Restore

ECX=M, один restoreContext* stack argument, RET4. Сначала direct10101130(M,context), подтверждённый squad Restore. Полный EAX==0 возвращает0 без своего reader. Иначе ECX=context, reader10117010("CFlier",M,102122d8,1). Возвращается полный EAX reader, хотя saved C ошибочно void. Не вызывается Precache/Spawn непосредственно этим wrapper.

Native descriptor102122d8: type15 FIELD_TIME, name m_flNextSpitTime, offset3bc,count1,flags0. Это один float time field, не spit count или vector. Время перерабатывается общим reader согласно serializer contract; wrapper не вычитает/прибавляет clock самостоятельно. Уже восстановленные inherited layers не откатываются при ошибке собственного reader; подтверждения runtime save roundtrip нет.

## 0x10041b90 — CFlier_Save

ECX=M, один saveContext* stack argument, RET4. Direct10101170(M,context) первым; EAX==0 возвращается сразу. После успешного parent перечитать V и stringBase S=[G+98], взять V.targetname1d0. Если offset!=0 использовать S+targetname, иначе S+V.classname0. Пустая строка при ненулевом offset не вызывает fallback, NULL результата не проверяется.

ECX=context, WriteFields1011adc0(displayName,"CFlier",M,102122d8,1) с полным результатом EAX наружу. Дескриптор тот же m_flNextSpitTime3bc/type15/count1/flags0. Общий writer возвращает1 после своей обработки; это не гарантия записи на диск или успеха каждого вложенного вызова. Поле не нормализуется, время самого M не меняется, own block идёт после inherited blocks без транзакционного rollback.

## 0x10040770 — CFlier_Classify

Все native тело MOV EAX,5; RET. Без stack args; ECX и entvars не читаются. Concrete vtable slot50. Нет проверки health/deadflag, override class field M350, team или отношений с игроком. Возвращаемое целое —5 decimal; код вызывающих relationship/recruitment routines остаётся отдельной механикой.

## 0x10040e70 — CFlier_Virtual1F4_ReturnTen

Все native тело FLD DWORD[101a1ee0]; RET. Literal bytes00002041 означают float32 10.0, загруженный в x87 ST0; EAX не является результатом. ECX/stack arguments/private fields не читаются. Slot1f4 CFlier указывает сюда. Это локальный scalar override; назначение всего slot consumer (например дистанция/скорость) здесь не выдумывается из одного значения и не заявляется исходное C++ имя.

## 0x10040780 — CFlier_DeathSound

ECX=M, без stack args, RET. Первый engine RandomLong102230b0(95,105) возвращает pitch P. Подготовить на stack trailing sound arguments(P,flags0,attenuation0.8f,volume1.0f в push/layout порядке), затем отдельный RandomLong(0,0). В native этому RNG передаются ровно2 аргумента; псевдокод ошибочно приписывает ему соседние sound arguments.

Результат второго RNG используется как signed/raw index*4 в mutable table1021230c, статически один указатель flygare/flygare_death.wav. Затем свежий V.edict и cdecl100fc9f0(edict,2,sample,1.0f,0.8f,0,P). Никакого kill/deadflag/health gate, no-once latch, serial/NULL guard или ограничителя RNG результата нет. Числа95..105 и0..0 — запрошенные диапазоны, actual engine RNG implementation внешняя. Volume может меняться wrapper policy; audible parity не проверялась.

## 0x100418a0 — CFlier_PainSound

ECX=M, RET. Сначала RandomLong(0,5), затем signed CMP EAX,2 / JGE: result>=2 завершает без следующих RNG/sound; result<2, включая отрицательный неожиданный engine результат, проходит. При обычном uniform integer RNG это2 из6 исходов, но uniform distribution здесь не доказывается.

Далее RandomLong(95,105) pitch, RandomLong(0,0) sample index; точные ABI как DeathSound, trailing sound arguments не являются RNG arguments. Выбрать mutable table10212308[index], исходно flygare/flygare_pain.wav, свежий V.edict, затем100fc9f0(edict,2,sample,1.0f,0.8f,0,pitch). Нет damage input, health/cooldown check или записи состояния. EAX раннего возврата — RNG result, после sound не нормализуется; трактовать как pain/success bool нельзя.

## 0x10040390 — CFlier_AlertSound

ECX=M, RET. Сначала engine RandomLong(95,105) pitch; затем RandomLong(0,1) index. Native caller корректно убирает8 bytes каждого RNG; заранее помещённые четыре trailing sound arguments остаются для100fc9f0. По index читать mutable10212300[index], статические записи flygare/flygare_alert1.wav и flygare/flygare_alert2.wav.

После RNG перечитать V.edict и вызвать100fc9f0(edict,2,sample,1.0f,0.8f,0,pitch). Нет enemy/player/state/squad проверки или latch. Callback/random backend может изменить object/таблицу перед последующими чтениями; index не clamp. Этот звуковой entry сам по себе не обнаруживает противника и не меняет monster state.

## 0x10042320 — CFlier_SetIdealActivityFromVirtual168

ECX=M, без stack args, RET. Сохранить M в ESI, загрузить его vptr и вызвать slot168 без stack arguments. После callback полный DWORD EAX записать в M218=m_IdealActivity, возвратить тот же EAX. В concrete CFlier slot168→10013510, ровно MOV EAX,1;RET, поэтому при этой реализации назначается1. Не заменять virtual call literal1 в общей реконструкции: override может иметь effects/другой результат.

Не меняет M214=m_Activity, sequence, frame, velocity, schedule или callback; отсутствие animation/model operations подтверждено всем коротким телом. Имя SetIdealActivity описательное, исходный symbol не доказан; Назначение virtual168 сверх конкретного возврата1 не устанавливается одним этим телом; concrete binding здесь закреплён отдельно.

## Связи и оставшиеся границы

Factory/export → engine Spawn → virtual Precache и базовый MonsterInit; Save/Restore → squad → monster → inherited layers и общий serializer. Названия класса CFlier, entity export monster_nerd и model flygare.mdl различаются именно в native. SaveTable имеет только собственный nextSpitTime; остальные inherited descriptors проходят через родительские layers.

Этот пакет закрывает12 перечисленных функций. [Combat-пакет pass32](../server-flier-combat/contract.md) отдельно закрывает9 тел:10040600/10040670/100406c0,100408d0/10040960,10041bf0,10041a90,10041cb0,10040e80. [Tasks/movement pass33](../server-flier-tasks-movement/contract.md) раскрывает StartTask10041fd0, CheckLocalMove100404b0, Move100411a0, MoveExecute10041710, waypoint gate10041d80 и SetActivity10041c20. [Projectile pass33](../server-flier-projectile/contract.md) продолжает animation event10040a40, projectile creation10041ce0 и CAcidSpit lifecycle.

Остаются отдельные pending death/damage overrides10040ed0/10042340/100424c0 и не включённые в новые primary helpers. Прочитанный support не получает автоматический REVIEW. Происхождение runtime health global, внешние engine RNG/trace/movement и фактические ресурсы/аудио/запуск think требуют дальнейшего анализа; static contracts не доказывают runtime parity. Связанные [squad lifecycle](../server-squad-lifecycle/contract.md), [squad coordination](../server-squad-coordination/contract.md), [serializer](../server-serializer/contract.md), [resource precache](../server-resource-precache/contract.md). Saved C — навигация, native ABI/branches имеют приоритет. Все прежние12 первичных разделов и notes сохранены без изменения.
