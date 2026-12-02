# PostThink: camera latch и принятие pending weapon

PASS144. Scoped supplement к существующему частичному REVIEW server:0x100ead70. Прочитаны соответствующий C-фрагмент и native100edf36..100ee067. Весь PostThink размером83KB НЕ объявляется разобранным; новые REVIEW/файлы к счётчику не добавляются. Полный ранее разобранный helper100e4e00 перечитан как support. Original server SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Только статический анализ, без игры.

## Входная граница

При входе в участок EDI=P, EDX=current P.pev, подготовленный предыдущим блоком. Это не новый function entry и не самостоятельный вызываемый метод. Предыдущие ветви PostThink, их ранние exits и полнота достижимости данного участка не проверены здесь. Выход100ee068 продолжает обработку player bits/active weapon; последующие изменения не считаются отсутствующими только потому, что их нет в этом диапазоне.

## Внешняя камера:100edf36..100edfb3

Сначала проверяется BYTE global10226477 и читается V.renderamt(+150) через входной EDX. При ненулевом latch: если renderamt не ordered equal0 (включая NaN при masked exceptions), записать positive-zero bits. Затем100e4e00(P); TEST AL,AL. Если AL0, запись AL вglobal10226477 очищает latch; иначе сохранить прежнее ненулевое значение. Никакого обнуления high bits EAX caller не требует.

При начальном global0: аналогично обеспечить renderamt=255.0f (literal101a22c0 и immediate437f0000), используя UCOMISS/LAHF/TEST44/JNP для ordered equality. Затем100e4e00(P). Если AL!=0: загрузить current active=P252c; при active!=NULL и BYTE active178!=0 вызвать active.virtual130(); затем безусловно global10226477=1. При AL0 глобальное поле остаётся0. Для CFlare slot130=1001e5c0, пустой RET0; другие overrides могут иметь действия.

100e4e00 — не произвольный pause predicate. Сначала HasMatchingEdict(&P2348 m_hCurrentCamera); при false проверить &P388 m_pAttachedCamera. Если ни один handle не прошёл, AL0. Иначе require P2038 m_iViewEntIndex!=0, engine IndexOfEdict(P.edict), затем перечитать P2038 и вернуть AL=(viewIndex!=selfIndex). Handle serial check не доказывает private object и не включает edict.free. Return только AL, upper EAX неопределён для boolean use; текущий PostThink читает именноAL. Эти имена/ABI ранее доказаны server-mobile-frame, support bytes повторно проверены.

Renderamt выбирается по latch ДО нового camera predicate. Поэтому когда predicate меняет latch0→1, в этом же блоке renderamt ещё255; когда1→0, ещё0. При следующем достижении блока без промежуточного изменения global новое значение влияет на renderamt. Это наблюдение о порядке двух записей, не runtime-обещание задержки ровно одного кадра. Latch глобальный, не поле конкретного player; per-player изоляцию/полноту остальных writers данный участок не доказывает.

Связь с ранее разобранным CFlare_ItemPostFrame1003df70: при global!=0 он останавливает burn sound и сбрасывает repeat deadline вnow; повтор разрешает только при global==0. Таким образом найден конкретный camera-view producer для flare sound gate, без переименования его в pause. Там expiry продолжает обрабатываться независимо от global. Иные global writers, несколько игроков и порядок renderer/weapon frame остаются отдельными проверками.

## Pending weapon:100edfb4..100ee067

Допуск только BYTE P1ef9!=0 и ordered fresh now>P308. Native COMISS(now,P308)/JBE отклоняет равенство и NaN при masked exceptions. Ранний отказ переходит100ee068 без изменения pending/active/last/waiting в этой ветке. Это строже, чем некоторые request producers с JA(deadline,now), допускающие equality: запрос может уже стоять, но здесь ещё ждать.

После допуска snapshot candidate=P2538 вESI; old active=P252c вEAX; сначала P2534=old active, затем P252c=candidate. Swap происходит ДО candidateNULL guard и ДО Deploy. P2538 не очищается. Если candidateNULL, сразу перейти к clear-waiting: active становитсяNULL, last сохраняет прежний active, никакого fallback поиска/Deploy/selection в этой ветке нет.

Для candidate!=NULL получить classname через candidate.pev.edict→edict+80→string offset→G.stringBase, а не через сохранённый pointer строки из request. Маскирующая idiom при edictNULL даётNULL, который затем разыменовывается: безопасной empty-classname ветви нет. Полный byte-by-byte NUL compare, case-sensitive, с literal"weapon_action". При точном совпадении пропустить ОБА callbacks, но active/last уже изменены и waiting ниже очищается.

При другом classname вызвать сохранённый candidate.virtual144() Deploy. EAX результата не проверяется. После него заново прочитать P252c и вызвать его virtual150() без повторного NULL guard. Поэтому callback150 может относиться к иному active, чем вызванный Deploy, если тот изменил P252c; если он сделал activeNULL, этот native путь небезопасен. Для обычного flare slot144=1003d6a0 и150=1001f040 пустойRET0, что связывает цикл с уже разобранными CFlare Deploy/reset/Particle.

После callback150 либо пропуска из-за NULL/exact"weapon_action" записать BYTE P1ef9=0. Нет проверки успеха Deploy, отката active/last, повторного CanDeploy/CanHolster, inventory membership, владения candidate или expected request generation. Новый pending/ожидание, выставленные внутри Deploy/virtual150, могут быть перекрыты этим последним clear; P2538 остаётся тем значением, которое имеет после callbacks. Дальнейшие ветви PostThink могут снова изменить waiting, но они вне данного контракта.

## Восстановленная цепь и остаток

Rules100fc2d0/100c8920→100f5e50: CanDeploy→reset autoaim→Holster текущего active→P2538=candidate/P1ef9=1. Затем при достижении этого PostThink и strict now>P308: last=old active→active=pending→Deploy (кроме weapon_action)→fresh active.virtual150→waiting0. Producers RequestItemByClassname100f1a50 и RequestLast100f1c20 уже описаны в server-inventory-release и используют тот же consumer. RotateSlot100f1d00 выставляет только waiting, поэтому здесь берётся существующий P2538, не выбранный slot head: добавлять отсутствующий setter при реконструкции нельзя.

Успешный rules return, создание request, active pointer swap и успешное отображение модели — разные этапы. Локально доказано, что rules fallback может игнорировать отказ request, а consumer игнорирует отказ Deploy; это не подтверждает, что обычный игровой сценарий всегда попадает в эти состояния. Runtime order, cancellation producers, сохранение pending/last, дальнейший PostThink, все camera/global writers и другие derived callbacks остаются открытыми.
