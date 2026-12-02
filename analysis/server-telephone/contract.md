# CCofTelephone: ввод номера, callbacks и сохранение — PASS111

Статический анализ оригинального server hl.dll SHA-256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Полностью прочитаны12 новых C и их native bodies; дополнительно5 helper bodies, окно ClientCommand и регистрация Telephone. Runtime и совпадение восстановленной игры не заявляются. Игра и ресурсы не менялись.

## Исправление названий полей в прежнем телескопе

Native ENTVARS descriptors1021aae0 однозначно задают **health+164, frags+168, armortype+1bc, armorvalue+1c0**, все FLOAT0/count1/flags0. В PASS108..110 поля164/168 были ошибочно подписаны как armorvalue/armortype. Адреса, raw bytes и порядок ветвлений сохранены верно, но символические имена неверны. **Для CTelescope active=pev.health164; запрет повторного входа=pev.frags168.** `cof_telescope_cancel` и command telescopefinish ставят frags1, а не armortype1.

Этот пакет содержит5 явных замен текущих REVIEW из PASS108 (1007d240/1007d380/1007d430/1007d2a0/1007d3c0). Старые contract/notes108 и тексты109/110 сохраняются как исторические доказательства с этой оговоркой; не переимпортировать их поверх исправлений. Исходные5 REVIEW сохранены в prior-reviews.json, новые canonical rows здесь. Дополнение меняет только имена полей и добавляет ссылку на native descriptor correction; ни адреса, ни существующие выводы о ветках не заменяются. Таким образом старое выражение «armortype marker» при чтении109/110 означает **frags+168 marker**.

## Layout, сообщения и таймеры

T=CCofTelephone private object; V=[T+4]; P=player private object; A=Use activator. RTTI .?AVCCofTelephone@@, allocatione4h, vtable101a8224. Save table10212f50 имеет единственное поле T.dc m_pPlayer EHANDLE4/count1/flags0. P368 — обратный EHANDLE на телефон; исходное имя поля игрока не установлено. T78 — m_pfnThink, базовое поле callback.

V.health164 используется как блокировка повторного открытия после принятого правильного номера. V.message1d8 передаётся строкой Telephone во всех состояниях; серверные тела не разбирают её как число. V.target1cc используется при успехе. Это не экран мобильного телефона/оружия.

Telephone зарегистрировано variable size−1, name101daf04, глобальный ID1022662c. Формат всех мест здесь: MSG_ONE(player edict), BYTE state, STRING STRING(V.message), MessageEnd. State1 — Use/open,3 — ожидание набора,0 — RightNumber/закрытие по наблюдаемой последовательности,2 — DialTone. Точное визуальное/звуковое значение на клиенте требует decoder. ClientCommand сообщает лишь right/wrong, сравнение введённых цифр в этих серверных телах отсутствует.

Vtable+8→1000e1f0 передаёт delay и correctionMode0 в virtual+4→10017110. Ранее закрытый scheduler: relative target=clock+delay; clock=ltime при movetype7, иначе globals.time; parent/child/flags20 могут переводить через assist scheduler. Поэтому7.0 и float6.1 — запрошенные задержки, не гарантия wall-clock исполнения ровно в этот момент. Think callbacks вызываются базовым dispatcher; указательT78 не очищается самими показанными terminal handlers.

## 0x10018620 — CCofTelephone_GetOrCreatePrivateData

Фабрика принимает pev cdecl и возвращает private pointer в EAX. Если pevNULL, CreateEntity и при успехе edict+80. По pev.containing20c получает edict, возвращает готовый edict.private7c без RTTI guard, иначе AllocEntPrivateData(edict,e4h), vtable101a8224 и pev+4.

Не вызывает Spawn, не задаёт health/message/handle/callback. Провал CreateEntity оставляет NULL для dereference; провал allocator приводит к XOR EAX,EAX и записи[EAX+4]. Нельзя читать ошибочную void/iRam00000004 реконструкцию Ghidra как безопасный failure path. Vtable: Spawn2c→cdb0,Precache30→cc10,Save38→cd50,Restore3c→cc50,Use e8→cf70; KV34→1000dba0,Caps40→1001e640 унаследованы.

## 0x1007d090 — cof_telephone_ExportFactoryThunk

PE export cof_telephone — JMP10018620, пять байт E9. Передаёт исходный аргумент/результат фабрики; не выполняет самостоятельный Spawn или дополнительный constructor body.

Ghidra разворачивает factory в сохранённом C. Native range1007d090..d094 — фактическое исполняемое тело. Три именованных C++ метода DialTone/RightNumber/WrongNumber также присутствуют в PE exports по своим адресам, но d090 не перескакивает в один из них.

## 0x1007cc10 — CCofTelephone_PrecacheSixSounds

Последовательно вызывает10116a30 для phone/telephone_button_press.wav, telephone_dial_tone.wav, telephone_dialing.wav, telephone_receiver_down.wav, telephone_receiver_up.wav, telephone_wrong_number.wav (у всех prefix phone/). После шести calls снимает24 bytes и RET.

Не воспроизводит звук, не задаёт модель/состояние/handle, не использует this. Все шесть native literals закреплены. Наличие файлов и клиентская политика проигрывания отдельно; здесь только precache requests.

## 0x1007cdb0 — CCofTelephone_SpawnHidden

Вызывает virtual Precache(+30), затем V.solid10c=0, V.effects118=80h, V.movetype108=0. Effects присваивается целиком, не OR. RET без stack arguments.

Не сбрасывает V.health164, m_pPlayerdc, P368, callbackT78 или message. Нет SetModel, SetSize, FindPlayer, EnableControl/FL_FROZEN, SendMessage. Повторный Spawn сам по себе не восстанавливает возможность открыть использованный телефон.

## 0x1007cc50 — CCofTelephone_RestorePlayerHandle

Restore вызывает базовый10017f30(save), при EAX0 сразу return0; иначе10117010("CCofTelephone",T,10212f50,1). Возвращает reader result, RET4. Native descriptor единственного custom поля: m_pPlayer,offsetdc,EHANDLE4,count1,flags0.

Это сериализованный handle, не raw private pointer. Callback/entvars относятся к базовым слоям, здесь не продублированы. Нет открытия интерфейса после restore, перенастройки таймера или восстановления обратного P368 из этого тела.

## 0x1007cd50 — CCofTelephone_SavePlayerHandle

Save вызывает базовый10018000(save), при0 прекращает. Затем1011adc0(diagnostic name,"CCofTelephone",T,10212f50,1); diagnostic name=STRING(targetname), еслиtargetname!=0, иначеSTRING(classname). Возвращает writer result, RET4.

Сохраняет собственный m_pPlayerdc; P368 принадлежит игроку и не становится частью таблицы телефона. Точное восстановление графа handles и callback-адресов обеспечивается отдельными ранее описанными base/serializer слоями, не этим wrapper.

## 0x1007cf70 — CCofTelephone_UseOpenForPlayer

Use(A,caller,type,value) требует A!=NULL, A.virtuald0 IsPlayer()!=0, V.health164 ordered==0 и P=100125e0(A.pev)!=NULL. Nonzero/NaN health блокируют вход. Затем SetEHANDLE(P368,T), SetEHANDLE(T.dc,P), Telephone(BYTE1,STRING(V.message)) игроку P. RET16.

Caller/type/value не читаются. Нет message!=0 guard, проверки расстояния/видимости, занятости другим игроком или предыдущего P368. Не меняет health, поэтому повторное Use до correct-start может перезаписать владельца. Старому владельцу exit message не отправляется. Нет freeze, SetView, звука, timer или callback assignments. EHANDLE writes происходят до MessageBegin и не откатываются при проблемах доставки.

## 0x1007cdf0 — CCofTelephone_BeginCorrectNumberDelay

Записывает V.health164=1.0, T78=RightNumber1007cc90, вызывает virtual+8 с float7.0. Затем разрешает T.dc через100177a0 БЕЗ предварительного valid/NULL guard и отправляет Telephone(BYTE3,STRING(V.message)) этому игроку. Только после MessageEnd проверяет T.dc через10017780 и при valid снова resolves для EmitSound.

Звук phone/telephone_dialing.wav на edict сохранённого игрока, channel0, volume1, attenuation0.8, flags0,pitch100; wrapper100fc9f0. Health1 блокирует дальнейшее Use, но сама функция и server command не проверяют предыдущий health/phase. Повторная команда может переназначить callback/deadline. Непригодный player handle до сообщения не является безопасным no-op: native разыменовывает результат resolve. Имя BeginCorrectNumberDelay аналитическое; исходное exported имя здесь не установлено.

## 0x1007ceb0 — CCofTelephone_BeginWrongNumberDelay

Записывает T78=WrongNumber1007d020, планирует relative7.0 через virtual+8. Без начального validity guard разрешает T.dc и отправляет Telephone(BYTE3,STRING(V.message)); после MessageEnd отдельно проверяет handle и при valid воспроизводит telephone_dialing.wav с теми же channel0/volume1/attenuation0.8/flags0/pitch100.

В отличие от correct-start не пишет health вообще. При исходномhealth0 Use остаётся локально разрешённым и может сменитьT.dc. Если этот handler вызван после correct-start, health1 НЕ очищается. Нет проверки введённых цифр/phase, отмены старого callback кроме его перезаписи, очистки P368 или targets. Значимые differences именно native, не исправленная «логичная» state machine.

## 0x1007d020 — CCofTelephone_WrongNumberScheduleDialTone

Именованный PE export CCofTelephone::WrongNumber. Если T.dc не проходит EHANDLE serial-valid check, возвращается без планирования и звука. Приvalid: T78=DialTone1007cba0, virtual+8(delay bits40c33333, float≈6.0999999046), resolveT.dc, EmitSound phone/telephone_wrong_number.wav на player edict с0/1/0.8/0/100.

Не отправляет Telephone немедленно; после этого scheduled DialTone отправит state2. Не меняет health, не снимает P368/T.dc, не вызывает target. Scheduler callback может изменить handle между initial check и resolve; повторный resolve не защищён отNULL. Суммарная номинальная последовательность после wrong-start —7.0 плюсfloat6.1 до dialtone, а не одна фиксированная server sleep13.1.

## 0x1007cba0 — CCofTelephone_DialToneMessage

Именованный PE export CCofTelephone::DialTone. При validT.dc resolve и MSG_ONE Telephone(BYTE2,STRING(V.message)); иначе return. После снятия stack/registers заканчивается tail JMP [10223004] в MessageEnd.

Ghidra предупреждает о jumptable1007cbff, но native показывает обычный engine tailcall, не таблицу переходов. Никакого server EmitSound telephone_dial_tone.wav в этом теле нет: его precache не означает playback. Не очищаетcallbackT78, health,handles; не ставит новый deadline. Client decoder должен определить действие state2.

## 0x1007cc90 — CCofTelephone_RightNumberCloseAndFireTargets

Именованный PE export CCofTelephone::RightNumber. ПриvalidT.dc отправляет Telephone(BYTE0,STRING(V.message)), затем повторно resolves T.dc, получает P через100125e0(P.pev) и SetEHANDLE(P368,NULL). После условного блока, даже при невалидном T.dc, если V.target!=0 вызывает FireTargets(STRING(target),T,T,USE_TOGGLE3,0.0).

Не очищает T.dc, health164 или callbackT78; не отменяет think явно. Проверка обратного P368==T отсутствует: очищает текущий handle этого игрока, даже если его переписал другой телефон. Target activator/caller — T, не P. Если пользователь исчез до callback, target всё ещё вызывается при наличии строки. После MessageEnd handle/factory dereference не имеет нового NULL guard. Функция сама не проверяет code/health/предыдущую фазу, поэтому standalone вызов RightNumber тоже может активировать цель.

## ClientCommand: telephoneright и telephonewrong

Окно1001c731..1001c7f6 внутри уже известного10018d60. Case-sensitive сравнение имени. Получает requestingP через100125e0, NULL→return; проверяет requestingP368 handle, resolve, затем10018620(found.pev). С ненулевым resolved object из этого шага вызывает1007cdf0 либо1007ceb0. Дополнительного результата factoryNULL guard нет. Не проверяет classname, код из Cmd_Argv, health/phase или то, что T.dc указывает на requestingP.

Следствие scope: command выбирает T через handle отправителя, но handler адресует UI/звук через T.dc, который мог быть перезаписан вторым Use. Это статическое различие маршрутов, не проверенный multiplayer exploit. Цифры/правильность должны определяться другим слоем; по этим веткам нельзя восстановить полноценную проверку номера на сервере.

## Остаточные связи

Client Telephone decoder/UI, источник telephoneright/telephonewrong, таблица/сравнение цифр, закрытие трубки, звуки кнопок/receiver/dialtone на клиенте. Full P368 writers и cleanup death/disconnect; save/restore обратной связи; map wiring и scheduler runtime. Пакет закрывает12 локальных тел и server dispatch, не весь телефонный интерфейс. Telescope input registration/Scope/CameraZoom/AddNote/lifetime из PASS110 остаются отдельно, с исправлением health/frags выше.
