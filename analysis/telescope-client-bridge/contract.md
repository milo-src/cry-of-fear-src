# Телескоп: связь клиента, маркера цели и выдачи кода — PASS110

Это углубление существующих карточек и восстановление связей, **0 новых файлов REVIEW**. Статические evidence: server hl.dll SHA256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641 и client.dll SHA256e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360. Сохранённые REA/Ghidra C, один полный server native body и восемь клиентских диапазонов, raw literals, независимый PE verifier. Игра не запускалась, прохождение головоломки в runtime не заявляется.

## Где уже есть разбор

- [server-telescope-checkbrush](../server-telescope-checkbrush/contract.md): CTelescope Use/handles, вход/выход, сообщения, marker запрета входа.
- [server-telescope-camera](../server-telescope-camera/contract.md): CFixedCamera, серверные telescopecancel/telescopefinish, AddNote и порядок проверок.
- [client-queue](../client-queue/contract.md): полный сохранённый decoder1007c9f0 и общий mouse1007b580 уже разобраны; не открывать их повторно как неизвестные файлы.
- [server-scene-brushes](../server-scene-brushes/contract.md): func_asylumlookat/CAsylumLookAt Spawn SOLID_BSP4 и Use10012310, который присваивает renderfx162 независимо от UseType.

Старые пакеты не переписываются: данный документ закрывает их отложенную связь `renderfx162 → client target acquisition → telescopefinish`, дополняет P370 consumer и уточняет очередь. Это не доказательство конкретной конфигурации всех карт или полноты сериализации entity state.

## Схема установленного взаимодействия

1. Server CTelescope_Use выбирает view entity по message; отправляет Telescope(index,three SHORT angles), включает zoom/scope и freeze, пишет P370=T.
2. Client Telescope decoder сохраняет pointer105436d8=GetEntityByIndex(index), сбрасывает latch105436f8=0. Индекс−1 очищает pointer. Отдельно mouse интегрирует pitch/yaw offsets.
3. Client main-view100af790 при pointer!=NULL ставит view origin в render origin выбранной entity. Если latch0, выполняет trace; подходящий hit вызывает engine.pfnServerCmd("telescopefinish") и latch1.
4. Server ClientCommand10018d60 добавляет note с P2040 и type3, затем при активном T ставит armortype1; не выходит из телескопа. Даже полная записная книжка не мешает marker.
5. Client cancel sites отправляют pfnServerCmd("telescopecancel"). Server проверяет P370/active и вызывает virtual Use(P,P,3,0). CTelescope выходит и очищает P370. Следующий Use неактивного T с armortype1 показывает код вместо входа.

Эти два server command не являются клиентскими консольными командами с одинаковым callback: вызываемый engine slot101b2654 — **pfnServerCmd**, slot19 таблицы101b2608. pfnClientCmd — следующий слот, здесь не вызывается. Привязка engine base и Initialize уже разобраны в client-queue; текущий capture сверяет имена выбранных slots с cdll_int.h.

## Client1007c9f0: decoder Telescope

Полный native1007c9f0..1007cacc и регистрация1007c5db..1007c5f3. HookUserMsg101b2650 получает callback1007c9f0 и строку10150300 "Telescope". BeginRead(param3,param2); четыре signed ReadShort10080a10: index,x,y,z. Последние три преобразуются integer→float в105436dc/e0/e4 без деления на8. Вычисляются x±20 в105436e8/f0 и y±20 в105436ec/f4.

index==-1: pointer105436d8=0, latch105436f8 НЕ сбрасывается этой веткой. Иначе latch0, pointer=GetEntityByIndex(index), даже если lookup вернётNULL. В обоих случаях **1018d210=float[1018d1b0]**, returnEAX1. Не заменять адрес предположительным FOV field без отдельного потребителя.

В самом decoder нет bad-read проверки, clamp полученных углов, изменения offsets10559504/08, SetViewAngles или UI command. Получение нового не−1 Telescope сбрасывает completion latch; отсутствие успешного lookup после этого не мешает сбросу. Server exit по PASS108 всё равно отправляет три текущих угла valid view; клиент читает их и обновляет center/bounds даже приindex−1.

## Client100af790: выбор цели, окно100afc08..100afd92

F — ref_params pointer вESI. E — client camera pointer105436d8. ПриNULL сразу за окно. ПриE!=NULL скопировать E.render origin b48/b4c/b50 в F.vieworg0/4/8. Эту замену делает и при latch1; latch подавляет только trace/команду.

Если latch105436f8!=0, завершить окно. Иначе AngleVectors(F.viewangles c/10/14,forward,right,NULL), после callback заново прочитать E. Пусть C=E.render origin, D=forward. Float32 SIMD вычисления:

```
start = C + D * 128.0
end   = C + D * 4096.0
trace = PM_TraceLine(start, end, flags=0, usehull=1, ignore_pe=-1)
```

Это сегмент длиной3968 вдоль единичного forward; первые128 от C не проверяются данным вызовом. Здесь нет требования удерживать взгляд несколько секунд, счётчика кадров или самостоятельного angle-to-target threshold. Направление берётся из текущих ref viewangles, не из сохранённых target original angles T.ec и не из decoder ±20 buffers. До/после окна существуют другие main-view ветки; нельзя выдавать это за весь CalcRefdef.

Возвращённый pointer trace разыменовывается без NULL guard. Проверяется только trace.ent(+30)!=0; fraction/allsolid/startsolid здесь явно не проверяются. Через10012d30 номер physent преобразуется в engine entity index, затем GetEntityByIndex. Если entity!=NULL, WORD[entity+2ea]==4 и DWORD[entity+304]==a2h, вызвать pfnServerCmd("telescopefinish"). После callback записать latch105436f8=1 без проверки результата доставки/ответа сервера.

layout.py выводит поля из закреплённых SDK деклараций с32-bit primitive types/pack4: sizeof(entity_state_t)=340, cl_entity.curstate=2b0, curstate.solid=2ea, curstate.renderfx=304; pmtrace.ent=30. Это совпадает с native offsets. Таким образом критерий — **SOLID_BSP4 + renderfx162**, не classname, modelindex, номер кода или конкретная сущность телескопа. Наличие другого объекта с такими полями удовлетворяет локальному условию. Возможность доставки его состояния клиенту — отдельный сетевой слой.

Функция10012d30 целиком10012d30..10012d5a: если i<0 или i>DWORD[PM+24c], return−1; иначе EAX=DWORD[PM+(i+3)*e0h]. Верхняя проверка именно `>`: i==count не отсекается. PM — global101ad6e8, его NULL не проверяется. Не заменять эту проверку на привычное >=. Caller не сравнивает возвращённый index с−1 перед GetEntityByIndex.

## Откуда берётся renderfx162

Server CAsylumLookAt_Use10012310: `[this.pev+160]=162`, RET16, без аргументных условий и без FireTargets. Spawn этого класса создаёт SOLID_BSP4, MOVETYPE_PUSH7. Клиентский trace condition использует те же solid/renderfx значения, полученные в curstate. Это связывает ранее неизвестного потребителя marker162 с телескопом. Не следует трактовать162 исключительно как шейдерный эффект и переносить его поведение из RTX.

Сетевой путь server.pev.renderfx → entity_state.renderfx/клиентская curstate, фильтрация видимости и map wiring этого объекта данным пакетом не проверялись. Серверный setter и клиентский consumer подтверждены отдельно native. Нельзя объявить все карты с телескопом закрытыми только по совпадению маркера.

## Mouse1007b580: окно1007b913..1007ba15

Это дополнение к уже существующему разбору early guards/delta/sensitivity, не новый полный анализ mouse. При active pointer берутся обработанные integer dy10543574 и dx10543570, масштабируются value+с cvar pointers1054334c/10543350. Накопление pitch10559504+=dy*scale, yaw10559508+=dx*scale; для обычных finite values pitch ограничивается[-60,30], yaw[-60,60]. Перед SetViewAngles(engine call101b2694) в stack vector записываются pitch и **отрицательный yaw**.

В данном окне нет прибавления center105436dc/e0, и bounds±20 decoder не являются этими clamps. Третий компонент stack vector здесь не устанавливается; его происхождение/roll оставлено открытым, а не объявлено нулём по ожиданию. Early guards и предыдущие stack writes описаны лишь в пределах сохранённого общего mouse пакета. Не выводить из одного участка точное ощущение управления в runtime.

## Три найденных cancel sites

Подтверждена строка1014f824 и три pfnServerCmd calls:100789f1,10078ccf,10079a20. В каждом проверяется pointer105436d8!=0. Это реальные producers серверного telescopecancel; данная привязка не устанавливает физическую клавишу и все предшествующие GUI branches.

- Окно100789a6..10078a09: предшествующая специальная byte10543340 ветка может отправить другую команду и return; затем допускается ещё специальный command при10542bc0. Значения101b2f10 от1до5 включительно пропускают telescope cancel и заключительный helper. При иных значениях и pointer!=NULL отправляется cancel, затем helper10076a20(this1018da88,800h). Не объявлять весь callback только cancel.
- Окно10078cc1..10078cfe: pointer gate → cancel, затем1007a780(10543498) и10076a20(this1018da88,1), cookiecheck/return. Начало callback до этого окна пока не разобрано здесь.
- Окно100799e9..10079a42: требует globals1018cb58==0 и101b2f10==0; при10542bbc сначала возможна другая команда. Затем pointer gate → cancel;1007a780(10543480),10076a20(this1018da88,20h),return.

Привязку1/20h/800h к конкретным зарегистрированным +attack/+use/+attack2 нельзя подменять догадкой по button masks. Требуются command registration и полные callback bodies; они остаются в очереди. Клиентский cancel сам не очищает pointer; это делает последующее Telescope(index−1) при обработке server exit.

## Очередь после этого пакета

Закрыто: привязка Telescope decoder к server payload, локальное условие trace/marker, latch, цепочка finish→AddNote→armortype, адресные cancel producers, различие center±20 и mouse clamps. Не считать эти связи опять неизвестными.

Открыто: названия и полные gates cancel input callbacks; client Scope/CameraZoom/AddNote consumer details и UI code presentation; roll/offset reset lifetime; server/client death/disconnect; сетевой перенос marker и карты; другие consumers center/bounds при косвенной адресации. По saved catalog всё ещё3068 файлов с REVIEW/5699 без REVIEW: углубление связей не увеличивает счётчик восстановленных файлов.
