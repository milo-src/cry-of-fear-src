# Boat → studio attachment → view и отсечение моделей

Статический разбор оригинального client.dll, SHA256 `e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360`. Продолжает [Boat message/input](../client-boat-bridge/contract.md), [Use input](../client-use-input/contract.md) и [AttachCam view](../client-camera-view/contract.md). Адреса и offsets ниже шестнадцатеричные; расстояния и renderfx в тексте десятичные. Сохранены три уточнения уже существующих REVIEW; новых C и полностью закрытых больших функций нет.

## 0x1008cee0 — Studio_DrawModelAndCaptureCameraAttachments

Ограниченный блок1008d8cc..1008d912: при borrowed boat pointer10542bbc!=NULL и renderer.currentEntity(+30)==boat записывает attachment[0].xyz из entity+b60/b64/b68 в cache105458d0/d4/d8. Сравнение именно по идентичности указателей. Вход1008cee0 сохраняет this из ECX в EDI; API105457c8 возвращает current entity, сохранённый в this+30. Native offsets сверены с x86 SDK layout. Отдельная область b54..b5c содержит render angles и здесь не читается.

Блок не вычисляет углы лодки, не устанавливает ready-byte и не очищает cache при NULL/несовпадении entity. После записи X renderer.currentEntity читается повторно для Y и Z. Это отдельный блок перед соседними wheelchair/camera attachment producers; формула AttachCam из A1−A0/A3−A0 не переносится на лодку. Полные ранние выходы, получение attachments, draw/event order, число attachments модели и частота достижения данного блока остаются за границей пакета: обновление cache в каждом кадре не доказано.

## 0x100af790 — View_CalcNormalRefdefAndAttachedLights

Ограниченный блок100afd93..100afe25: если10542bbc!=NULL и хотя бы одна координата cache105458d0/d4/d8 не является ordered zero, заменяет ref_params.vieworg(+0/+4/+8) на cacheXYZ. Затем трижды перечитывает boat pointer и копирует entity+2cc/+2d0/+2d4 в ref_params.viewangles(+c/+10/+14). По header-derived layout это curstate.angles, а не entity render angles и не углы, полученные из attachments. Указатель ref_params — ESI, установленный из аргумента в100af7a4.

UCOMISS/LAHF/TEST44/JP допускает ненулевую либо unordered координату: (±0,±0,±0) пропускает замену; NaN в любой проверяемой координате её допускает. Проверки конечности, freshness, нормализации, высоты глаз, смещения от origin лодки, интерполяции или наличия локального игрока в этом блоке нет. Нельзя заменять точный zero sentinel на epsilon или обязательный ready flag. Если boat pointer NULL, cache вообще не проверяется.

Boat применяется до AttachCam-блока100afe25..100afefc. Уже разобранный следующий путь при camera!=NULL, ready10542bb3!=0 и special104ce4a3==0 может полностью заменить origin и angles; при special!=0 добавляет cached camera angles даже без camera/ready. Поэтому boat angles не являются безусловно окончательными углами кадра. Дальнейшие water/view smoothing ветви и полный приоритет всех режимов не закрыты этим пакетом.

Связь сброса ограничена проверенными путями: Boat decoder1006fa50 заменяет/обнуляет pointer, а HUD video reset1006dc20 пишет pointer0. Эти операции сами не обнуляют attachment cache. Producer при несовпадении тоже cache не очищает. Следовательно, нельзя считать получение Boat сообщением и получение свежего attachment одной атомарной операцией. Реальный stale-cache кадр, отсутствие любых косвенных reset writers и lifetime engine entity требуют отдельной проверки; runtime баг здесь не заявлен.

## 0x10065ef0 — Studio_DrawMeshesWithMaterialOverrides

Ограниченный ранний участок10065ef0..100661eb: при10542bb4!=0 выходит через1006783a. Если currentEntity==GetViewModel(), наличие любого из boat10542bbc, camera10542bc0 или telescope105436d8 также даёт ранний выход. Отдельный underwater gate для viewmodel: waterlevel1054506c>=3, pointer1018d578!=NULL и dword[pointer+9c]!=0x11 скрывает модель. Семантика последнего owner/field здесь не назначается. Ветка GetMaxClients()>1 лишь сохраняет локальный флаг; она не делает эти ранние выходы multiplayer-only.

Следующий расстояниевый блок относится только к entity.curstate.renderfx==92 (entity+304==0x5c), результату AL helper10072710==0 и camera10542bc0==NULL. GetLevelName[101b2730] возвращает строку уровня. Блок разрешён, если cl_propdistance.value не ordered zero, либо строка содержит college1dark или forest1..forest6. Это поиск подстроки через100d3cf0, не точное сравнение basename. При ordered-zero cvar и NULL level/name без этих подстрок блок пропускается. Native registration1007a211..1007a239 связывает105433e4 с cl_propdistance, default string "0", flags1. Значение cvar используется как флаг, не численная дальность; NaN также проходит gate. Cvar pointer здесь разыменовывается без NULL guard.

Даже при boat/telescope требуется ненулевой GetLocalPlayer[101b26d4]. При наличии boat точка отсчёта — cached attachment105458d0/d4/d8; иначе при telescope!=NULL — telescope.renderOrigin+b48/b4c/b50; иначе localPlayer.renderOrigin. Из неё вычитает currentEntity.renderOrigin. Приоритет boat выше telescope. В отличие от view consumer, boat cache здесь используется без проверки zero-vector. Это не расстояние от скрытого server player origin и не от network curstate.origin лодки.

Для перечисленных подстрок уровня float-rounded Vector_Length10094510(delta)>800 даёт ранний return; затем всегда проверяется >1000. Для других/NULL level при включённом cvar проверяется только1000. Равенство порогу не отсекается; COMISS/JA при unordered результате тоже не выбирает return при обычном маскированном FP режиме. В helper квадраты и сумма вычисляются float32, sqrt double с округлением float32, результат возвращается через x87; сравнение снова использует float32. У map-specific пути, прошедшего800, helper вызывается повторно для1000 — не один общий вычисленный double distance.

Полный native-only helper10072710..10072739 подтверждает: первый GetLocalPlayer()==NULL или global1018d280==0 → AL0; иначе повторный GetLocalPlayer(), сравнение global с entity.index(+0), AL1 при неравенстве, AL0 при равенстве. Второй результат не проверяется на NULL, верхние биты EAX не задают bool contract. Это predicate несоответствия ненулевого индекса локальному entity; producer/семантическое имя1018d280 ещё не установлены, поэтому не объявляем его универсальным spectator/death gate. Helper сохранён как native support, а не новый C или REVIEW.

# Что остаётся

Связаны pointer/message → attachment cache → view и отдельный renderfx92 distance consumer; объяснены viewmodel hiding, cl_propdistance и AL predicate. Старые абзацы REVIEW и исторические пакеты сохранены. Дальнейшие renderfx93/94 ветви (включая600), полный studio/refdef порядок, остальные boat consumers, сбросы через alias, attachment definitions, writers1018d280 и свежесть entity ещё открыты. Отсутствие direct absolute operand не доказывает отсутствие косвенного writer. Новая задача не включает изменение игры или её ресурсов.

Replay: `python analysis/client-boat-view/capture.py`, `python analysis/client-boat-view/write_notes.py`, `python analysis/client-boat-view/verify.py`. Capture читает оригинальный PE и существующие C; target не запускается. Verifier независимо отображает RVA в PE, сверяет инструкции/ветвления/вызовы, строки, константы и x86 layout; это статическая проверка, не визуальная или runtime parity.
