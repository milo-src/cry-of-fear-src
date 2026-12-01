# CSprite: lifecycle, attachment, animation and fading

Статический разбор оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. 18 новых адресов; 29 сохранённых C и 33 native ranges. Игра не запускалась. Это контракт поведения бинарника, не восстановленные компилируемые исходники и не проверка изображения.

Навигация: [свидетельства](evidence.json), [карточки](notes.json), [CLaser — потребитель спрайтов](../server-laser/contract.md), [CLightning и UseTargets](../server-lightning/contract.md), [таймеры и parent queue](../server-queue-b/contract-parent.md), [serializer](../server-serializer/contract.md). Воспроизведение: `python -X utf8 analysis/server-sprite/capture.py`, затем `write_notes.py` и `verify.py` в этой папке.

Обозначения: `S` — this/private object; `V=*(S+4)` — entvars; `G=*(0x10223188)`, `G.time=*(float*)G`, `G.strings=*(G+0x98)`. После engine/virtual/helper calls заново читать V там, где это делает код. Указатели нельзя произвольно кэшировать на всю функцию.

## Layout and boundaries

RTTI и COL подтверждают `CSprite → CPointEntity → CBaseEntity`, все mdisp=0; vtable `0x101c0404`, размер аллокации `0xe4`. Слоты: +08 scheduler wrapper `1000e1f0`, +2c Spawn, +30 Precache, +34 base KeyValue `1000dba0`, +38 Save, +3c Restore, +40 ObjectCaps, +44 base Activate `10017250`, +48 empty `1000df80`, +5c GetState, +e8 Use. Собственная save table `10214330` содержит ровно два одиночных поля с flags=0: `m_lastTime` +dc, type15/TIME; `m_maxFrame` +e0, type0/FLOAT. Think pointer +78 принадлежит базовому объекту.

Entvars descriptor names подтверждают `frame +134`, `framerate +13c`, `scale +148`, `renderamt +150`, `health +164`, `frags +168`, `aiment +198`, `message +1d8`, `dmgtime +1e8`, `speed +1fc`. Expand использует health как скорость затухания, а не здоровье спрайта. Поле +20c — containing edict по engine ABI, оно не объявлено собственной save table CSprite. Связанные engine slots: SetModel=2, ModelFrames=4, CreateEntity=21, PvAllocEntPrivateData=63, IndexOfEdict=71. Ни Init, ни Create не вызывают AllocString, несмотря на использование string_t.

`virtual +8(delay)` делегирует +4(delay,0). В данной vtable +4 ведёт в `10017110`: обычный неприкреплённый путь пишет nextthink и private time fields; parent/child и специальные flags ведут через очередь. Нельзя заменить все эти вызовы одной прямой записью `nextthink`. CancelThink `10017ad0` обнуляет +58, а при отсутствии +14/+1c также V.nextthink и +5c; +78 не очищает.

Удаление `10119900(S)` — общий helper с дополнительной логикой и вызовом `10102c50`, затем `V.flags |= 0x40000000`, `V.targetname=0`. Это не прямой `delete S`. Его полный внутренний контракт и CRT exceptional handling не объявляются новыми REVIEW этого пакета. Engine allocation, ModelFrames, actual rendering, save transport и выполнение очередей остаются внешними зависимостями.

## 0x10092200 — CSprite_Factory

Фабрика CSprite: возвращает существующий private pointer либо выделяет 228 байт, устанавливает vtable `101c0404` и entvars; class validation и дополнительные начальные значения отсутствуют.

Native ABI — cdecl(entvars*), результат EAX, обычный RET; псевдокод Ghidra `void` и `iRam00000004` не отражает нормальный путь. При NULL входе вызывает CreateEntity и на успехе берёт edict+80. Затем читает V.containingEdict; если edict и его private pointer +7c существуют, возвращает этот pointer без проверки RTTI и без перепривязки V. Иначе вызывает PvAllocEntPrivateData(edict,e4), на успехе записывает только vtable и S+4.

Ошибка CreateEntity оставляет NULL V и следующий доступ к +20c; ошибка private allocation ведёт к записи `[NULL+4]=V`. Эти аварийные ветки не следует выдавать за graceful NULL return. Обнуление памяти аллокатором не доказано телом фабрики.

## 0x100aa800 — env_sprite_ExportThunk

Экспорт `env_sprite`, ordinal564, является пятибайтовым JMP в фабрику `10092200`; самостоятельного второго конструктора нет.

Native bytes `e9 fb 79 fe ff` сохраняют ABI и результат фабрики. Сохранённый декомпилятором C повторяет тело factory из-за tail-call expansion; для количества файлов это отдельный файл, для механики — alias одной реализации.

## 0x1009f460 — CSprite_InitModelOrigin

Инициализация спрайта сохраняет model как смещение от engine string base, копирует origin и вызывает виртуальный Spawn.

Thiscall(modelPointer,VectorPointer), RET8. `V.model = modelPointer - G.strings` без выделения или копирования строки. Затем одним MOVQ копирует XY и отдельно Z в origin текущего V, после чего вызывает +2c. SetOrigin отсутствует. Срок жизни model buffer должен обеспечивать вызывающий код; это не owning string.

## 0x1009f400 — CSprite_Create

Создание спрайта вызывает factory(NULL) и Init, затем назначает classname `env_sprite`, solid=0 и movetype=8; ненулевой animate дополнительно вызывает TurnOn.

Native cdecl(modelPointer,VectorPointer,int animate), RET, EAX=S. Проверки результата factory нет. Вызов Init выполняет Spawn ещё до записи classname и movetype=8. Classname также вычисляется как literal `101c0f30` минус G.strings, без AllocString. При animate=0 не вызывает TurnOff и не отменяет callback, который мог назначить Spawn. При animate!=0 повторный TurnOn может переустановить attachment/movetype и сбросить frame.

## 0x1009f110 — CSprite_Spawn

Spawn сбрасывает solid/movetype/effects/frame, выполняет Precache и SetModel, вычисляет float maxFrame=ModelFrames(modelindex)-1, выбирает начальное включение и переносит ненулевой yaw в пустой roll.

Thiscall без stack arguments. Обнуление V.solid, movetype, effects, frame происходит последовательно с повторными загрузками V. После virtual +30 вызывается engine SetModel(V.containingEdict,G.strings+V.model), затем ModelFrames(V.modelindex). Результат signed integer конвертируется CVTDQ2PS и вычитанием SUBSS 1.0; S+e0 хранит float, не integer из ошибочной типизации C.

Если targetname!=0 и spawnflags&1==0, вызывает Off; иначе On. После helper заново читает V. Если yaw сравнивается неравным нулю, включая unordered NaN, а roll ordered равен нулю, пишет roll=yaw, затем fresh V.yaw=+0.0. При NaN roll переноса нет. Spawn сам не назначает lastTime или dmgtime помимо side effects On.

## 0x10099840 — CSprite_Precache

Precache загружает модель через SafePrecache и восстанавливает параметры attachment из aiment/body; при отсутствии aiment обнуляет skin и body.

Thiscall; вызывает `10116990(G.strings+V.model)`, возвращённый modelindex не использует. При aiment!=NULL сохраняет aiment и body до вызова IndexOfEdict, затем fresh V.skin=index, fresh V.body=сохранённое body, fresh V.aiment=сохранённый edict и fresh V.movetype=12. При aiment==NULL skin=0 и fresh V.body=0; movetype не меняет. SetModel выполняется позже в Spawn, не здесь.

## 0x10098950 — CSprite_ObjectCaps

ObjectCaps возвращает `0x80000000` при собственном spawnflags&0x8000, иначе ноль; parent ObjectCaps вызывается только ради побочных эффектов.

Thiscall без аргументов. Итоговый бит вычисляется и сохраняется до проверки S+14. При ненулевом parent вызывает его virtual +40, но не объединяет возвращённое значение со своим. Изменения spawnflags во время parent callback не пересчитывают уже выбранный результат.

## 0x10094d10 — CSprite_GetState

GetState возвращает 0 при effects&0x80 и 2 при отсутствии этого бита, игнорируя остальные effects.

Native `~(uint32(V.effects)>>6)&2`, thiscall без аргументов. Это битовая проверка, отличная от точного сравнения всего effects в Use. Например, effects=0x81 означает здесь выключенное состояние.

## 0x100a9b50 — CSprite_Use

Use проверяет effects на точное равенство 0x80, пропускает ненужные ON/OFF через ShouldToggle, вызывает цели и только затем меняет видимость спрайта.

Thiscall(activator,caller,useType,float value), RET10h; Ghidra потерял неиспользуемый четвёртый аргумент. Snapshot всего V.effects хранится в EDI; wasOn=(effects!=0x80). ShouldToggle `100183a0(useType,wasOn)` возвращает false для ON при wasOn и OFF при !wasOn, а SET/TOGGLE проходят. Ветвление после вызова использует тот же snapshot.

При wasOn вызывает `UseTargets(S,OFF,0.0)`, затем Off; иначе `UseTargets(S,ON,0.0)`, затем On. Wrapper `10102a80` получает this=S и activator=S, поэтому исходные activator/caller/value не пересылаются. Target callback видит прежнее состояние; его изменения effects не меняют выбранную ветвь. On может затем не найти message attachment и выйти, хотя ON targets уже были вызваны. effects=0x81 трактуется здесь как on, в GetState — как off; унификация этих проверок нарушит оригинал.

## 0x1009b5f0 — CSprite_Save

Save сначала сохраняет базовый объект, затем записывает именованный блок CSprite с lastTime и maxFrame, возвращая результат writer.

Thiscall(save), RET4, EAX результата. BaseSave `10018000` вернул ноль — немедленный возврат нуля. Иначе после base вызова выбирает display name из ненулевого targetname, либо classname, относительно актуального G.strings. `1011adc0(displayName,"CSprite",S,10214330,2)` выполняется с this=save. В таблице нет самостоятельных полей для animation speed, fade speed или attachment: их entvars/base persistence нельзя заменять новым custom layout.

## 0x1009aa90 — CSprite_Restore

Restore восстанавливает базовую часть, затем читает два поля блока CSprite и возвращает результат ReadFields.

Thiscall(restore), RET4. При BaseRestore `10017f30`==0 возвращает ноль; иначе this=restore для `10117010("CSprite",S,10214330,2)`. В собственном хвосте нет TurnOn, сброса frame или дополнительного Precache. Возможные действия BaseRestore принадлежат базовому контракту и не должны выполняться второй раз.

## 0x10092590 — CSprite_Animate

Animate добавляет float delta к frame; при превышении maxFrame одноразовый спрайт выключает, а повторяемый переводит через CRT remainder с делителем maxFrame.

Thiscall(float delta), RET4. ADDSS(delta,oldFrame) сохраняется в V.frame. Далее новый V кэшируется в ESI. Только ordered frame>maxFrame входит в хвост: при spawnflags&2 вызывает Off и возвращается; иначе только ordered maxFrame>0 вызывает `10171670`, результат FSTP32 пишет в frame кэшированного V. Равенство frame==maxFrame не оборачивается; отрицательные frame, отрицательный delta и NaN не исправляются.

Параметры CRT передаются через x87: перед call ST0=double(maxFrame), ST1=double(frame). Entry загружает descriptor `101ede50` с именем `fmod`, затем JMP `101822f0`. Wrapper вызывает classification dispatcher `10187535`. Для обычных finite nonzero operands FXAM high byte 04/06 преобразуется в индекс 8/12 таблицы `101f1c1e`; оба значения там нулевые. Dispatch index равен нулю, descriptor+10h содержит `10171680`. Core FXCH, FPREM повторяется пока C2=1, затем FSTP ST1, RET. Поэтому нормальный путь — остаток frame/maxFrame, с усечением частного, а не frame/(maxFrame+1). Например maxFrame=3 и frame=4 дают 1, но frame=3 остаётся 3. CRT проверки exceptional operands, error policy и контроль FP-окружения сохранены как внешняя граница; не заменять их произвольной арифметикой по этому частичному CRT-разбору.

## 0x10092610 — CSprite_AnimateThink

AnimateThink вычисляет elapsed*framerate, вызывает Animate, затем безусловно назначает следующий think через 0.1 секунды и обновляет lastTime.

Thiscall без аргументов, экспорт ordinal9. SUBSS(G.time,S.lastTime) и MULSS(V.framerate) происходят до Animate. После его возврата всегда virtual +8(float bits 3dcccccd); затем заново читает G.time в S.lastTime. Отрицательный elapsed не ограничивается. Даже если Animate вызвал Off и CancelThink, этот хвост заново назначает think; проверки effects нет. Для точного восстановления нельзя добавлять ранний return после смены видимости.

## 0x10092660 — CSprite_AnimateUntilDead

AnimateUntilDead вызывает общий removal helper только при строгом превышении dmgtime; в остальных случаях анимирует и переназначает think с нулевой задержкой.

Thiscall, экспорт ordinal10. COMISS G.time,V.dmgtime и JBE дают removal только для ordered G.time>dmgtime. Равенство и unordered идут в AnimateThink. После AnimateThink ещё один virtual +8(0.0) заменяет его задержку 0.1. При removal ветви нет последующего обновления lastTime или таймера внутри этого тела. Helper `10119900(S)` ставит removal flag после собственных callbacks, не освобождает S прямо в этой инструкции.

## 0x100946a0 — CSprite_Expand

Expand сохраняет скорость роста в entvars.speed, скорость затухания в entvars.health, назначает ExpandThink и инициализирует время.

Thiscall(float scaleSpeed,float fadeSpeed), RET8. Сначала V.speed=arg1, затем fresh V.health=arg2. S.think(+78)=100946f0; virtual +8(0.0); fresh G.time→S.lastTime. scale, renderamt, effects и frame этим методом не сбрасываются. Нельзя переименовать health в реальное здоровье на этом пути или ограничить знаки входных скоростей без изменения оригинального поведения.

## 0x100946f0 — CSprite_ExpandThink

ExpandThink увеличивает scale и уменьшает renderamt согласно elapsed; при ordered renderamt<=0 обнуляет яркость и вызывает removal, иначе продолжает через 0.1 секунды.

Thiscall, экспорт ordinal111. Один SUBSS dt=G.time-lastTime используется для обеих операций: scale=ADDSS(MULSS(speed,dt),scale), затем fresh V.renderamt=SUBSS(renderamt,MULSS(health,dt)). После повторной загрузки V сравнивает COMISS zero,renderamt; JB оставляет положительный или unordered NaN renderamt в продолжающейся ветви. Для ordered неположительного renderamt пишет +0 и вызывает `10119900(S)`, затем RET без обновления lastTime.

Продолжающаяся ветвь выполняет virtual +8(0.1f), затем fresh G.time→lastTime. Отрицательные elapsed/speed/health не ограничиваются, поэтому допустимы сжатие или рост яркости; NaN не объявляется завершением. SSE округление каждого шага и порядок callback/time reload являются частью локального контракта.

## 0x100a1b20 — CSprite_TurnOn

TurnOn разрешает attachment через message, делает effects=0, при необходимости назначает AnimateThink и всегда сбрасывает frame после успешного пути включения.

Thiscall без аргументов. При V.message!=0 вызывает FindByTargetname `10118590(NULL,G.strings+message)`. Не найдено — немедленный RET до изменения effects, frame и callback. Найдено — берёт edict из target.V+20c и CVTTSS2SI(V.frags) в signed integer до проверки edict на NULL. При ненулевом edict вызывает IndexOfEdict и свежими V записывает skin=index, body=конвертированные frags, aiment=edict, movetype=12. При NULL edict attachment записи пропускаются, но включение продолжается; старый aiment не очищается.

Далее V.effects=0 целиком. Условие запуска анимации: `(framerate != 0, включая unordered) && ordered maxFrame>1`, либо spawnflags&2. На успехе S+78=AnimateThink, virtual +8(0), fresh G.time→lastTime. На неуспехе предыдущий callback и таймер не отменяются. В обоих случаях tail пишет fresh V.frame=+0. Отсюда модель с maxFrame=1 без флага2 не запускает этот animation path даже при ненулевом framerate. TurnOn не вызывает targets самостоятельно.

## 0x100a1960 — CSprite_TurnOff

TurnOff полностью заменяет effects значением 0x80 и отменяет think через базовый CancelThink, сохраняя callback pointer.

Thiscall; запись V.effects=0x80, затем tail JMP `10017ad0`. Это не OR с EF_NODRAW: остальные effects теряются. frame, aiment, body, lastTime и S+78 не сбрасываются. Последующий caller, например AnimateThink, может назначить таймер снова.
