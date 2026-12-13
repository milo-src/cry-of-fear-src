## 0x1004ad10 — CInterDoorCoop_EndSequence

Завершает кооперативный переход: убирает вспомогательную сущность, находит сохранённого владельца и либо завершает один из четырёх demo chapters, либо переносит игрока к найденной цели, возвращает управление, вызывает выходные targets и ставит музыку в очередь. Ошибочные выходы различаются очисткой owner; операция не атомарная и не имеет rollback.

Полностью прочитаны canonical C и все 971 native bytes / 279 инструкций `[1004ad10,1004b0db)`. Original hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`; body SHA256 `9d02abba4ca0f1f4ec818dfa903053f4ad7bfc16f5ff226509ada0486d5b5544`. Source `decompiled/server/partial-pass/functions/0x1004ad10.c`, SHA256 `07abb3c5f918ecedb4fee71735dfc30cb204dc17d143dba17be2bce5bccb8c66`. До PASS273 REVIEW отсутствовал. JSON содержит весь native, инструкции, исходные bytes строк/FP и hashes dependencies. DLL не загружалась и не исполнялась.

### ABI и обозначения

ECX=M, thiscall без stack arguments, обычный RET; EAX не bool и не стабильный статус. M — дверь, V=M.pev(+4), P — результат player factory, T — найденная target entity. Возвраты:1004ad79 (No PLAYER),1004adea (demo),1004ae7c (No TARGET),1004b0b8 (успешный обычный путь),1004b0da (нет owner/No USER). Все восстанавливают nonvolatile регистры и caller stack. G=[10223188], S=[G+98]; owner=V19c, target=V1cc, spawnflags=V1a4, noise1=V1f0. M110 трактуется как string_t, а не указатель на объект. Native descriptors10212540/580/5c0/600 подтверждают M110=m_sMusic(type1), M120=m_sProperTarget(type1), M130=m_iMusicFadeIn(type0 float, несмотря на префикс i), M10c=pWalkEnt(type3). Все count1/flags0; bytes перепроверены непосредственно в PE и закреплены в JSON. BeginSequence1004bb90 создаёт pWalkEnt как временный env_model; producer разбирается другим участником PASS273.

### Начальная очистка и gates

Сначала при M10c!=0 cdecl10119900(M10c), затем M10c=0 **после** callback. Это deferred UTIL_RemoveWithBossBarCleanup, не immediate delete; callback replacement поля будет затёрт. Затем заново V и V.owner19c. NULL owner: записать0 в тот же cached V.owner и return, без Alert. Ненулевой owner: `[owner+7c]` private, без free/serial/type checks. NULL private: Alert(1,"No USER!\n"), затем свежий M.pev.owner=0. Иначе cdecl100125e0(private.pev)→P; PNULL: Alert(1,"No PLAYER!\n") и return **без очистки owner**.

100125e0 уже reviewed: повторно использует edict.private без RTTI либо создаёт player private281c; это не безопасный cast. Его allocation failure способен обратиться по адресу4 до возврата, поэтому локальный PNULL branch не доказывает безопасный отказ factory. До P нет IsPlayer/IsAlive gates. M10c к моменту любой такой ошибки уже очищен, прежнее состояние не восстанавливается.

### Четыре специальных завершения demo

После P сохраняется raw target handle. При ненуле один раз вычисляется target string pointer из текущего S и сохранённого handle; **тот же указатель** используется до четырёх cdecl StringEqualsBytes1000aba0 в порядке closegame1,2,3,4. Это case-sensitive равенство NUL-строк (nonzero=match), не strcmp и не prefix. На совпадении ProFont10119810(P,text,2,0), где тексты соответственно `End of apartment demo chapter!`, `End of city demo chapter!`, `End of subway demo chapter!`, `End of forest demo chapter!`. Это style2, не duration2 и не CenterPrint.

После ProFont читается свежая vtable M, virtual+8(M,2.0) ставит относительный срок по контракту scheduler. Native ADD ESP,0c удаляет только три из четырёх ProFont arguments; оставшийся DWORD перезаписывается2.0 и потребляется RET4 виртуального вызова. Затем M.Think78=1004ace0 (EndGame), **после scheduler**, и thiscall100ea600(P,1.0), RET4. QueueStop ставит pending music request, не выполняет немедленный stop/playback. После return owner остаётся; обычные teleport/fade/control/output/music-play ветки не выполняются. EndGame разбирается отдельно в том же проходе, не разворачивается в это тело.

### Обычный перенос

Нулевой target тоже передаётся resolver: cdecl10118590(NULL, freshS+savedTarget). После четырёх несовпадений используется сохранённый raw handle, но свежий string base; pointer предыдущих comparisons не переиспользуется. Helper уже reviewed как special-name-or-literal-targetname lookup; NULL target handle не означает обязательный ранний выход. При TNULL Alert(1,"No TARGET!\n"), return без owner cleanup и без rollback начального удаления.

Из T.pev заранее копируется origin.xyz в local vector. Первый P.virtuald0(): при fullEAX!=0 localZ=f32(localZ−freshP.pev.mins.z[e4]); затем для всех localZ=f32(localZ+1.0). Две отдельные SSE float32 операции, без ground/trace/collision/distance проверок. cdecl10119fe0(P,&localVector) — SetOrigin bridge: его собственный virtuald0 и engine spatial updates являются отдельным support contract. После helper native **безусловно** копирует local XYZ в P618..620, даже если первый outer predicate был0.

Затем копируются свежие T.pev.angles50..58 в P.pev.angles50..58. XY идут MOVQ, Z отдельным DWORD; P.pev адрес получен перед cache stores. Свежий P.pev.basevelocity2c..34 получает runtime shared vector10222f34..3c, затем вновь прочитанный P.pev.velocity20..28 получает basevelocity этого V. В PE общий vector первоначально zero-fill, но runtime неизменность не доказана: нельзя заменять копирование безусловным zero.

Второй outer P.virtuald0() независим от первого. При nonzero свежие T.angles→freshP.v_angle74..7c и ещё свежий P.fixanglea0=1. После ветки независимо от результата: P.flags1a8&=~200h, P.fixangle=1, BYTE P1ea4=0. Название неизвестного player byte не выводится из контекста. Стандартное имя clear200 — FL_ONGROUND; отсутствие второго predicate не отменяет unconditional fixangle.

### Звук, fade, управление, выход и очередь музыки

Если freshM.pev.noise1!=0: cdecl100fc9f0(freshP.pev.edict20c,channel0,S+noise1,volume1.0,attenuation0.8,flags0,pitch100), семь DWORD. Wrapper может разрешать sentence и ослаблять volume по уже reviewed global policy; прямое engine EmitSound с неизменным volume неэквивалентно.

Затем cdecl ScreenFade10119c00(P,&localRGB(0,0,0),duration0.5,hold0,alpha255,flags0), шесть DWORD; thiscall EnableControl100deff0(P,1), один DWORD/RET4. EnableControl убирает FL_FROZEN1000 и условно отменяет fall freeze, не возвращает прежнюю velocity. После него P.m_iHideHUD2500&=~9 и свежеполученный P.pev.flags&=~80 (FL_NOTARGET); P.pev загружен **до** записи hideHUD. Этот clear80 — отдельный шаг, не синоним frozen.

Если M120!=0: cdecl FireTargets10101ff0(S+M120,M,M,USE_TOGGLE3,float0), **сама дверь activator и caller**, не P. Helper имеет собственный name-prefix/override/alias protocol; это не прямой единственный Use. После него заново читаются M110 и, при ненуле, M.pev.spawnflags low byte и M130. Thiscall QueueMusic100ea5c0(P,M110,loop=(spawnflags&2)!=0,fade), три DWORD/RET12. Только ordered exact float32−1.0 заменяется +0.0; −0 сохраняет sign bit, другие отрицательные/Inf и NaN передаются. UCOMISS+LAHF+TEST AH,44+JP/JNP реализует эту проверку в обеих loop ветках; unordered не считается равенством. Masked FP exceptions предполагаются при моделировании NaN; actual MXCSR exception mode здесь не устанавливается.

Music path0 пропускает QueueMusic и не вызывает QueueStop. QueueMusic сохраняет path2310, BYTE loop231c, fade2320 и pending2314; одна перезаписываемая запись, не FIFO и не немедленный файл/playback. После music callback или пропуска свежий M.pev.owner19c=0. Если callbacks заменили owner или pev, очищается именно последняя прочитанная ссылка. Полей M110/M120/M130/Think вне demo это тело не сбрасывает.

### Ошибки, повторные входы и предел доказательств

Отсутствуют transaction/rollback, serial validation owner/auxiliary/target, повторная lifetime validation после callbacks, проверка mapper target classname, проверка safe spawnposition, кооперативный список всех игроков или проверка завершённости партнёра. Обрабатывается один owner, закешированный P и T; successive pev/string-base/field reads не следует объединять. На No PLAYER/No TARGET и demo owner остаётся, на ownerNULL/No USER/обычный success очищается. Initial removal предшествует всем этим outcomes. Reentrant mutation fixtures, если приведены ниже, показывают чтение/запись wrapper, не утверждают, что конкретный engine/helper обязательно мутирует эти поля.

Existing dependency contracts: server-targets/contract.md (10118590); server-client-effects/contract.md (ProFont/ScreenFade); server-multiplayer-flow/contract.md (EnableControl); server-boat-boarding/contract.md (player/cache/control bridge); graphics/music-server-protocol.md и music-server-state-contract.md (QueueMusic/QueueStop); server-queue-b/contract-extra.md (FireTargets). Canonical C каждой зависимости существует в partial-pass/functions, новые REVIEW для них не создаются. Factory/SetOrigin/removal имеют собственные side effects, не заменены предположением из SDK. Полный native audit не равен восстановленным компилируемым исходникам или runtime equivalence.

### Bounded fixtures

`fixtures_endsequence.py`: PASS379 cases /69,005 decoded steps /all279 native instructions. Scope/explicit external mocks/FP/lifetime limitations in `fixtures_endsequence.md`. Complete instruction coverage is not runtime equivalence; no target DLL execution.
