# CMultiManager: расписание целей, повторы, клонирование и сохранение

PASS229. Только статический анализ оригинального server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. 11 новых полных C/native bodies; helpers — поддерживающие доказательства, не новые REVIEW. Factory/vtables/save descriptors/export directory прочитаны из PE; полный native код имеет приоритет над неполными сигнатурами C. Игру не запускали и ресурсы не меняли.

T=объект, V=[T+4], G=[10223188], S=[G+98], now=float[G]. Адреса/смещения и маски ниже hex, количества/времена decimal. Названия членов ниже взяты из native save descriptors; имена helper для навигации. Полный map packet — [credits lifecycle](../server-credits-lifecycle/contract.md); target/master lookup — [server-targets](../server-targets/contract.md).

# Layout и flags

Native table1021a600,14 records по16 bytes, flags каждого0. Type IDs:0 FLOAT,1 STRING,4 EHANDLE,10 INTEGER,15 TIME. Не путать float delays с абсолютным TIME. Ни current callback state, ни весь private object не копируются автоматически Clone.

|Offset|Native name|Type ID|Count|
|---|---|---|---|
|0xe0|m_cTargets|10|1|
|0xe4|m_index|10|1|
|0xdc|m_iState|10|1|
|0x178|m_iMode|10|1|
|0xe8|m_startTime|15|1|
|0x18c|m_triggerType|10|1|
|0xec|m_iTargetName|1|16|
|0x12c|m_flTargetDelay|0|16|
|0x174|m_sMaster|1|1|
|0x184|m_hActivator|4|1|
|0x16c|m_flWait|0|1|
|0x170|m_flMaxWait|0|1|
|0x17c|m_iszThreadName|1|1|
|0x180|m_iszLocusThread|1|1|

Spawnflags:1 разрешает клонировать не-клон при Use;4 loop;8 удалить по завершении;10h auto-start;20h debug. 80000000 помечает clone. 20000000 отмечает явный triggerstate;40000000 переносит входной Use type в m_triggerType. Установка triggerstate другим значением позже не очищает40000000. Callback pointers T78 Think/T80 Use наследуются через generic dispatch; e8 **не** direct ManagerUse override. Состояния dc:0 idle,1 waiting,2 running по наблюдаемым stores, а не внешний enum из исходников.

## 0x10107c50 — GetClassPtr_CMultiManager

Полное92-byte cdecl(pev) ensure-private factory размер190h. NULL pev вызывает CreateEntity10222f9c, успех даёт edict+80. Ненулевой edict.private7c возвращается без проверки класса/Spawn; иначе PvAllocEntPrivateData10223044(edict,190h), store vptr101e08e4 и object+4=pev; EAX возвращает объект несмотря на void C. Failed allocation достигает[NULL+4], failed CreateEntity оставляет NULL для dereference; safe fallback не установлен.

RTTI COL102014ac,TypeDescriptor1021f8fc,`.?AVCMultiManager@@`. Slots2c Spawn10110980,30 inherited1000df90,34 KeyValue1010c620,38 Save1010fd90,3c Restore1010f630,40 ObjectCaps1010e9a0,e0/e4 generic1000e2a0/1000e2b0,e8 generic1000e2e0. Scheduler slots4=10017110,8=1000e1f0,0c=100171b0,10=1000d3b0. Factory не инициализирует массивы/счётчики явно и не вызывает Spawn; их начальное состояние зависит от engine allocation/lifecycle.

## 0x1010c620 — CMultiManager_KeyValue

Полное784-byte thiscall(KeyValueData*),RET4. Case-sensitive exact keys: wait→atof1016f5ec(value),float32 T16c; maxwait→та же конверсия,T170; master→AllocString10223054,T174; m_iszThreadName→AllocString,T17c; m_iszLocusThread→AllocString,T180; mode→atoi1016b55e,T178. Первые три сравнения inline, остальные через boolean equality1000aba0. В каждой распознанной ветви handled+0c=1. Значения wait/maxwait/mode локально не ограничиваются, min/max не переставляются.

triggerstate проходит atoi,DEC,unsigned<=3 switch table1010c930: input1→T18c=1;2→0;3→4;4→V.spawnflags OR40000000 без store T18c; иначеT18c=3. После любой ветви V.flags OR20000000 и handled1. Ранее установленный pass-through40000000 не сбрасывается последующими keys; отрицательные/прочие int попадают default, не индексируют таблицу вне диапазона.

Любой другой key, дошедший до этого метода, трактуется как target, без вызова base KeyValue. При signed m_cTargets<16 helper1011a760 копирует key в128-byte stack buffer до первого '#' или NUL, добавляет NUL без capacity guard; AllocString результата→T[ec+4*n]; atof(value),rounded float32→T[12c+4*n]; count++;handled1. Так foo#1 и foo#2 могут стать двумя одинаковыми target names. При count>=16 только count++ и return; handled **не выставляется** этой ветвью, value/key conversion не выполняются. Spawn затем предупреждает и обрезает count до16; не заменять overflow branch тихим успехом или drop count. Отрицательный/corrupt count не защищён lower bound. Стандартные origin/classname/targetname назначаются внешним engine path; нельзя подавать их безусловно как цели этого метода. CRT invalid/locale/overflow semantics здесь отдельно не аттестованы.

## 0x10110980 — CMultiManager_Spawn

Полное259-byte thiscall: V.solid=0;T80=ManagerUse;T78=ManagerThink;Tdc=0. Если signed count>16, AlertMessage WARNING и count=16. Если spawnflags20000000 не установлен, T18c=3. Затем stable bubble sort пар targetName/delay по возрастанию delay: swap только когда предыдущий float **ordered greater** следующего(COMISS/JBE). Равные, включая +0/-0, и unordered NaN пары не переставляются. Сортируется и в режимах1/2/3, где delay используется весом/порогом, а не временем. NaN может мешать глобальному упорядочиванию; не заменять алгоритм total-order sort.

При flag10h меняет T78=UseThink10115b00,T80=NULL, вызывает100c4850(T). Support ставит T60|=100h, вызывает10017ad0 и100c48b0; это startup queue path, а не непосредственный ManagerUse и не доказанная здесь задержка0.1. Без flag10h body не планирует первый Think. Нет SetModel/SetOrigin/effects assignment/explicit movetype reset или вызова Precache. Уже существующий nextthink не обнуляется этим Spawn.

## 0x1010a2f0 — CMultiManager_Clone

Полное268-byte thiscall возвращает новый объект в EAX. Вызывает factory10107c50(NULL), без NULL guard. Сохраняет новый V.pContainingEntity+20c; REP MOVSD копирует **171 DWORD =684 bytes (2ach)** всего entvars от родителя; восстанавливает новый pContainingEntity. OR spawnflags80000000; копирует count; при parent.T17c!=0 заменяет clone.V.targetname на этот string_t, иначе скопированное имя сохраняется.

Копирует ровно scalar T18c(triggerType),T178(mode),T16c(wait),T170(maxwait); восемью MOVUPS блоками копирует все16 names ec..128 и все16 delays12c..168 независимо от count. Не копирует private m_sMaster174,m_iszThreadName17c,m_iszLocusThread180,EHANDLE184/188,state dc,index e4,startTime e8,callbacks78/80 или parent scheduler fields. Они остаются состоянием выделенного объекта; не объявляются гарантированными нулями из этого body. Spawn/relink после raw entvars copy нет. Поэтому clone сохраняет entvars целиком (кроме own edict/name/flag), но **не является memcpy private объекта**; дальнейший ManagerUse повторяет master gate уже на clone и может зависеть от defaults.

## 0x1010e190 — CMultiManager_ManagerUse

Полное977-byte thiscall(A,caller,type,value),RET10. Для loop flag4 сначала обрабатывает state: active(dc!=0)+type1→return; active+любой другой type→dc0 и остановка. Обычный объект:Think=NULL,Use остаётся; clone/signbit или flag8:Think=SUB_Remove101028e0,relative scheduler8(0.1),Use=NULL. Остановка обходит master. Idle loop+type0→return. Debug20h лишь добавляет AlertMessage с перечитыванием части полей после callback. Nonloop не имеет такого type/state gate; обычный generic Use защищается отключением T80 во время работы, прямой вызов ManagerUse может перезапустить.

Затем master10119060(T174,A);false→return. При flag1 и отсутствии clone signbit: Clone; direct recursive ManagerUse(clone,A,caller,type,value), без проверкиNULL. После возврата, если **parent** T180!=0, FireTargets(S+T180,clone,parent,3,0). Parent state/activator здесь не меняются, поэтому разрешены независимые копии. Locus событие после старта clone может следовать уже после его immediate target calls. DEBUG Creating clone получает имя родителя (native stack исправляет потерянный аргумент C).

Без клонирования записывает A в EHANDLE T184/188 через10017740, index=0. Выбирает d: если maxwait ordered==0 — wait (при wait ordered==0 нормализует +0 и state2, иначеstate1); иначе, включая NaN maxwait, RandomFloat102230b4(wait,maxwait)→float32,state1. startTime=now+d. Если count>0,mode==0 и firstDelay ordered<0, только локальное время первого вызова d+=firstDelay; startTime не меняется. При pass-through40000000 T18c=incoming type; исходный float value не сохраняется.

Use callback остаётся ManagerUse только при loop4, иначеNULL. Think=ManagerThink. Если adjusted d ordered>0, relative scheduler8(d); иначе, включаяNaN, **непосредственный** ManagerThink(this). У nonloop type0 тоже может запускать последовательность. Master может разрешить отсутствующее имя: helper0/не найденный ordinary master возвращает1; существующий проверяет virtual58(A)==2, '~' инвертирует, expression может заменять context. Конкретный master/alias state не исполнялся.

## 0x1010da80 — CMultiManager_ManagerThink

Полное1801-byte thiscall, export173. Во всех FireTargets из этого body передаёт ровно `(S+name, resolved EHANDLE(T184), T, fresh T18c, 0.0)`; caller всегда manager, value всегда0. Входной value из Use сюда не переносится. Handle resolve10017790→10017ba0 проверяет сохранённый edict serial, затем private7c; удалённый/заменённый activator даётNULL. Передачу NULL этот body не запрещает. Count/target/triggerType/handle перечитываются в отдельных точках, поэтому вызовы целей не являются атомарным snapshot всей последовательности.

Mode0: фиксирует elapsed=float32(now-startTime), старый index и начальные count/startTime. Сканирует от index вперёд, пока elapsed ordered>=delay; COMISS/JB останавливает также на unordered NaN. **До dispatch**: если ещё есть будущая цель, пишетindex=next,state2,absolute scheduler10(saved startTime+delay[next]). Если всё due, при loop4 index0, выбирает следующий wait по тем же ordered-zero/random правилам,state1/2, пишетstartTime=d,relative scheduler8(d),затем startTime=fresh now+fresh startTime. Безloop state0; clone/signbit илиflag8 →Think=SUB_Remove,relative8(0.1),UseNULL; иначеThinkNULL,UseManagerUse. После этих действий идёт от **старого** index и вызывает все цели, удовлетворяющие сохранённому elapsed и текущему delay/count. Даже последняя пачка вызывается после rearm/remove scheduling, поэтому callback может снова запустить manager, а старый цикл ещё продолжится. Не сбрасывать elapsed после reentry и не переносить rearm после FireTargets.

Mode!=0: сначала lifecycle на каждый вызов. Loop4 выбираетwait/random, записываетstartTime=d,relative8(d),после вызова startTime=T58,state1. Это отличается от mode0:fresh now+startTime. Nonloop обычный→state0,ThinkNULL,UseManagerUse; clone/flag8→SUB_Remove after0.1,UseNULL **без явного state0 в этой ветви**. Затем перечитывает mode и dispatch:1 weighted/uniform,2 chance per target,3 all; другое значение не вызывает целей, но lifecycle уже изменён. Loop с нулевой паузой планирует следующую итерацию через scheduler, не recursive Think из этого body.

Mode1: float32 sum всехdelay от0; если sum ordered==0, RandomLong102230b0(0,count-1), берётname[index] и отправляет одну цель. **Нет count>0 guard перед этим RNG/index**, так что count0 не исправляется в безопасный no-op. Если sum!=0 илиNaN, RandomFloat(0,sum)→float32 r; суммирует веса и выбирает первую cumulative ordered>=r(COMISS/JAE), затем return. Если не выбрано/нетentries — no output. Отрицательные/NaN/бесконечные веса не clamp-ятся; порядок уже изменён Spawn sort.

Mode2: для каждого текущего index RandomLong(0,100), converts signed integer to float, вызывает при threshold ordered>=random(COMISS/JB skips unordered). Это **включающее** сравнение, не random<threshold; точное распределение зависит от engine RNG. Mode3 вызывает все текущие targets по stored order без time checks. Для mode0 будущая NaN delay блокирует дальнейшее сканирование и отправку; для weighted/chance unordered сравнение не выбирает цель. Все float exceptional замечания предполагают обычные masked FP exceptions; исходная FP-control среда здесь не измерялась.

Scheduler8=1000e1f0→virtual4(delay,0), clock/parent path описан PASS224. Scheduler10=1000d3b0→virtual0c(absolute,0)=100171b0: безT14/T1c пишет V.nextthink и T58/T5c в переданное абсолютное время; с parent state пишетT58,10018090,100c4880(T,correction0). Нельзя подменять absolute startTime+delay относительным delay. Точные frame boundary/engine dispatch/remove callbacks не исполнялись.

## 0x1010e9a0 — CMultiManager_ObjectCaps

Полное15-byte thiscall. Если T14!=NULL, вызывает parent.virtual40; затем безусловно EAX0. Parent result не возвращается. Собственного impulse-use capability нет, но generic Use T80 и именованный FireTargets сохраняют отдельный путь активации.

Тело идентично по смыслу inherited1000df40, но это отдельный адрес CMultiManager vtable; учитывается один раз. NULL branch и side effect callback установлены native bytes.

## 0x1010f630 — CMultiManager_Restore

Полное49-byte thiscall(restore*),RET4. Сначала base10017f30(this,restore). При EAX0 сразу return0. Иначе вызывает restore10117010 вECX=restore с stack `("CMultiManager",this,table1021a600,count14)` и возвращает его EAX. C-void не отражает native result.

Восстанавливается native descriptor table выше, включая TIME startTime, EHANDLE activator, обе16-element arrays и три string fields. Локальной сортировки, обрезанияcount, сбросаstate, Spawn или назначения callbacks в этом wrapper нет; base Save/Restore lifecycle остаётся значимым.

## 0x1010fd90 — CMultiManager_Save

Полное95-byte thiscall(save*),RET4. Base10018000(this,save); при0 return0. Затем save1011adc0 вECX=save с пятью stack args `(diagnosticName,"CMultiManager",this,table1021a600,14)`. diagnosticName=S+V.targetname при ненулевом string_t, иначеS+V.classname. Возвращает result EAX helper, несмотря на void C.

Save table не угадывается по размерам:14 descriptors закреплены raw bytes и names. m_flWait/m_flMaxWait являются FLOAT0, а не TIME15; m_startTime TIME15; m_hActivator EHANDLE4. Переименование/изменение типов при восстановлении сломает совместимость сохранений. Реальное round-trip сохранение в игре не проводилось.

## 0x10115b00 — CMultiManager_UseThink

Полное38-byte thiscall,export355. Сначала восстанавливает T78=ManagerThink,T80=ManagerUse, затем вызывает virtuale8(this,this,3,0.0). Для этой vtable generic1000e2e0 читает T80 и вызывает его с теми же четырьмя args. Таким образом auto-start получает manager какactivator/caller, а неNULL илиplayer. Callback может клонировать/start/stop по обычным gates ManagerUse.

Нет собственного cycle/retry или прямого вызова FireTargets. Начальная постановка UseThink идёт через Spawn flag10h и startup queue; точное время внешнего исполнения остаётся отдельной границей.

## 0x10115d60 — multi_manager_ExportThunk

Полный5-byte E9→10107c50,PE exportordinal720. Native передаёт исходный аргумент фабрике и возвращаемый EAX; развёрнутая C фабрика не является вторым самостоятельным lifecycle body.

Дополнительно exports173/174/355 привязывают ManagerThink/ManagerUse/UseThink к тем же адресам, которые назначаются T78/T80. Это callbacks generic base dispatch, не directUse как у CCoFCredits или CCofTriggerOn.

# c_cof_cabin: вывод из map данных и разобранного manager

Пакет228 хранит неизменныйBSP и ordered pairs. При обычном engine назначении стандартныхkeys/default0, без runtime override, триmulti_manager324/315/318 используют mode0,wait0,nonloop,no clone и default type3. Каждый вмещает<16 целей. Spawn stable-sort сохраняет порядок исходных пар с равной задержкой. У324:в0 — killkukljud,gaytt,doc_vis,polis1mdl_inv,2polis1mdl_inv,polis2mdl_inv,2polis2mdl_inv,fadeintowin;в1 — blurratilldet2,fadeinfromwin,multiend1;в34 — killconctext;в35 — e1music223,creditss. Нулевые due цели отправляются непосредственно во время ManagerUse; будущие планируются как startTime+delay. Если кадр запоздал, одна пачка может включать несколько сроков, сохраняя sorted order.

FireTargets10101ff0 вызывает очередной lookup10118500 с предыдущим объектом и исходным activator доNULL; пропускает pending-remove flags40000000, обрабатывает +/− override и USE_KILL4 отдельно. Для literal multiend1 без alias override обход допускает **обе315/318**, а не только первую. Они получаютcaller=324 и тот же разрешённый EHANDLE activator; каждая начинает собственный now, поэтому дедлайны вложенных managers считаются от **фактического запуска**, не строго от nominal time1. Порядок разных entity think на одном кадре не выводится из stable-sort внутри одного manager. Не обещать математически точные общие1+delay timestamps или межобъектный order без engine trace.

При истечении последних35sec целей324 сначала становится idle/reusable, затем шлёт e1music223 иcreditss. У Credits flags4 не подавляет весь wire message (PASS228). Эти связи доказывают локальный контракт планирования при указанных defaults; возможные отсутствующие targets, dynamic aliases, вызовы удаления и client UI реакции сохраняют отдельные границы.

# Проверки и остаток

Полные primary C/ASM bodies сверены с неизменнымDLL; pinned RTTI,vtable13slots,14save records,8key/class literals,4switchtargets,4exports. Direct calls и все direct conditional/unconditional branches декодируются по байтам; семантические checkpoints проверяют tricky stack args, caps, copy span, scheduler call sites, comparisons и dispatch order. Reproducible capture/notes, отдельный PE mapper и catalog invariants защищают предыдущие разборы; это author review, не второй аналитик и не runtime тест.

Остаток: startupqueue consumers10017ad0/100c48b0 в контексте этого autostart, engine key/default initialization, actual frame scheduling/RNG/alias mutations, полная реакция receivers обеих multiend1 и client Credits UI. Внешние CRT/engine helpers не объявляются полностью восстановленными этой карточкой. Отдельно проверить сложные reentrant циклы и восстановленные saved managers на исходном runtime позднее, без изменения поведения по догадке.
