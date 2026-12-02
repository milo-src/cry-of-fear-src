# CCofTriggerOn: включение contact trigger и продолжение кооперативной цепи

PASS227. Original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Четыре новых полных C/native bodies, три unchanged support bodies. Статический анализ без запуска игры, изменения ресурсов или переноса в порт. Продолжение map binding c_cof_cabin из [PASS224](../server-coop-changelevel-ready/contract.md).

T=private controller, V=[T+4]=entvars, R=resolved target object, RV=[R+4], G=[10223188], S=[G+98]. Адреса и offsets hex. Class identity и selected methods доказаны factory/RTTI/vtable, а названия методов предложены для навигации.

## 0x10091360 — GetClassPtr_CCofTriggerOn

Полный92-byte cdecl(pev) ensure-private factory. NULL pev→pfnCreateEntity10222f9c, при успехе edict+80. Existing edict.private7c возвращается в EAX без проверки класса/Spawn/перезаписи vptr. Иначе pfnPvAllocEntPrivateData10223044(edict,0xdc), vptr101c5ea8 и object+4=pev; native EAX object pointer despite void C. Failed allocation достигает записи[NULL+4], failed CreateEntity оставляет NULL pev для следующего dereference; safe fallback не установлен.

RTTI COL101fdd88,TypeDescriptor1021e548,`.?AVCCofTriggerOn@@`. Slots2c→1009e0c0 Spawn;30→1000df90 пустой Precache;34→1000dba0 inherited KeyValue;38/3c→10018000/10017f30 base Save/Restore;40→1000df20; e0/e4→1000e2a0/1000e2b0; **e8→100a7f00 directUse**. Никаких дополнительных собственных target fields factory не инициализирует; Use читает стандартный pev.target. External key assignment/lifecycle остаётся отдельно.

## 0x1009e0c0 — CCofTriggerOn_Spawn

Полное49-byte thiscall body. Сначала virtual30 Precache (для pinned class это1000df90,RET0), затем freshV.solid10c=0/SOLID_NOT, freshV.effects118=80h/EF_NODRAW полным присваиванием, freshV.movetype108=0/MOVETYPE_NONE. Последовательность и reread V закреплены ASM. Нет SetOrigin, SetSize, SetModel, v_angle reset, Think/Touch/Use callback writes или automatic activation.

Use не требует T80 pointer: он прямой override вvtable. Полное effects присваивание уничтожает прежние биты вместо OR. Spawn не очищает target, не ищет получателя и не изменяет его iuser1; controller только становится скрытым неподвижным nonsolid entity.

## 0x100a7f00 — CCofTriggerOn_Use_ClearNamedContactGate

Полное167-byte thiscall(A,caller,type,value),RET10. Все четыре входных аргумента игнорируются. Вызывает один раз10118590(NULL,S+V.target1cc), даже когда target string_t0: локального guard нет. Общий helper сначала special-name/alias10118980, затем literal targetname lookup10118480; поэтому результат нельзя описывать исключительно как первый literal targetname в любой runtime ситуации. ЕслиR==NULL — return. Не обходит остальные совпадения имени и не продолжает поиск при неправильном классе первого результата.

ПриR!=NULL сохраняет RV вESI, получает classname string=S+RV.classname0. Два inlined byte-exact case-sensitive comparison loops проверяют сначала `trigger_once` (101c5fc4), затем `trigger_multiple` (101c5fd4). Только при одном из этих полных совпадений **RV.iuser1(+248)=0**. При ином классе никакой записи. Не проверяет RTTI/virtual class type, spawnflags или прежнее значениеiuser1; enum/use-type не влияет, OFF тоже выполняет ту же операцию.

Это снятие contact gate, а не немедленный запуск самого trigger: в body нет FireTargets, target.virtualUse, Touch, relink, solid update, master/count/alive checks, toggle, cooldown, scheduling или removal. Контракт contact filtering в server-trigger-activation устанавливает: iuser1!=0 блокирует CanTouch до остальных фильтров. Сбросiuser1 разрешает дойти до остальных gates, но не гарантирует событие: classname/flags/master/timing и дальнейший Touch/Activate сохраняют значение. Direct activation через другой путь может обходить contact filter независимо от этого controller.

Native использует сохранённый RV pointer после lookup, без дальнейших callbacks между class check и store. Он не меняет собственный T.iuser1, не создаёт ready flag и не заменяет поведение кооперативного InsideThink224. Конкретный найденный R может зависеть от alias state; статическая привязка карты ниже является authored data, не runtime trace.

## 0x100aa5d0 — cof_triggeron_ExportThunk

Полный5-byte E9→10091360, PE export ordinal512. Развёрнутое C тело — Ghidra thunk expansion; native не содержит второй factory/Spawn реализации. Передаёт caller pev и результат фабрики. Export→factory→numeric vtable→directUse доказан bytes/RTTI/PE directory.

Далее consumer path ограничен точной classname проверкой и сбросом entvars.iuser1. Имя `triggeron` само по себе не даёт оснований заменять его универсальным USE_ON dispatch всем target matches.

# c_cof_cabin: следующий шаг после кооперативной готовности

Проверен тот же полный BSP SHA256, что в immutable evidence224; файл не изменён. Там button index335,model*39,message=coopchangelevel,target=triggern_on; producer index334,model*38; получатель index354,classcof_triggeron,targetname=triggern_on,target=triggern. Нумерация с0 включает worldspawn.

Новое evidence фиксирует единственный literal targetname `triggern`: **index352,model*43,classname=trigger_once,iuser1=1,target=multiwin**. Entity lump offset/size/hash, raw entity snippet и пары ключ/значение сохранены. Отсюда статическая authored chain: readiness producer выставляет1 → button по Use разрешает FireTargets(triggern_on) → CCofTriggerOn снимает iuser1 у triggern → будущий допустимый контакт может активировать trigger_once и его output multiwin. Сама кнопка передаёт себя caller/activator; controller их игнорирует. Немедленная активация multiwin из controller не происходит.

Доказано map key iuser1=1, а его фактическая engine KeyValue assignment, возможные runtime overrides/aliases и последующие contacts не исполнялись. Downstream multiwin/event timing остаются открытыми. Эта связь закрывает лишь следующий named receiver/gate в прежнем вопросе224, не всю финальную последовательность карты.

# Проверки и остаток

Сверены полные семь C/ASM диапазонов, factory template, RTTI slots, все direct-call/branch destinations основных тел, literals, export и map snippet на исходном BSP. Общие helpers не считаются новыми. Справочник исключает четыре адреса из pending, сохраняя прежние REVIEW. Remaining: actual engine key assignment/runtime aliases, следующий multiwin receiver chain, contact/activation ordering и игра на конкретной карте. Статическая проверка не является visual/runtime verification.
