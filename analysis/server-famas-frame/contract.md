# FAMAS: Deploy, прицел, ItemInfo и покадровая машина состояний

Pass190. Семь новых полных C/native bodies, два полных support bodies и ограниченный caller общего frame. Только статический анализ оригинального server hl.dll, SHA751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Игра не запускалась, port/game resources не менялись. Все ranges сверены с bytes PE; REVIEW не доказывает runtime parity или полноту авторских исходников.

W=CFAMAS, P=[W160], V=[P4], WV=[W4], G=*10223188, S=G.stringBase98; offsets/адреса hex, sequences/параметры decimal. Поля и связи см. [FAMAS lifecycle](../server-famas-lifecycle/contract.md), общие [Deploy](../server-glock-deploy/contract.md), [item lifecycle](../server-item-lifecycle/contract.md), [screen/messages](../server-client-effects/contract.md), [iron reader](../server-glock-iron-entry/contract.md). Похожие [VP70 transitions](../server-vp70-lifecycle/contract.md) не подменяют доказательство конкретного FAMAS.

Native RTTI .?AVCFAMAS@@/vptr101ae8dc:12c→1003b130,130→1003ae60,13c→1003ada0,140→1011c020,144→1003ac00,14c→1003ae20,158→1003b420,178→1003c580,17c→1003c700,198→1011f5d0,1c0→1003c2c0,1d4→1003ace0. Engine calls по eiface:MessageBegin10223000,End004,BYTE008,COORD01c,GetModelPtr070,RandomLong0b0. Global IDs10226668/102265cc связаны с IronSights/CameraZoom прежним native registry; не являются постоянными wire ID.

## 0x1003ac00 — CFAMAS_Deploy_FirstDrawVoice

Сбрасывает sprint state, нормализует специальное состояние/clip sentinel, обрабатывает первый draw и вызывает общий Deploy. ECX=W, no stack args, plain RET; EAX сохраняет результат1011c1a0 (успех1/отказ0), вопреки void в C.

W128=0; полный DWORD W140=(oldW140==666 ?1:0). Если W1e4==−666, обнулить clip; другие значения сохраняются. Затем читать BYTE P[3f4+W168], без bounds/owner guard. При zero поставить latch1 ДО любых callbacks; EmitSound100fc9f0(current P.edict,2,"subtitles/french4.wav",1.0f,0.8f,0,100); затем UTIL_ProFontMessage10119810(current P,literal101aec30,0,0). Последний helper имеет свои recipient/delivery guards. Literal закреплён rawbytes; cp1251 в evidence — способ отображения, не установленная client codepage.

Первый draw вызывает1011c1a0(W,"models/weapons/famas/v_famas.mdl","models/null.mdl",2,"onehanded",0,0); последующие — тот же набор, sequence1. Шесть stack DWORD, helper RET18h. Нет local SP/MP alternate player model. Общий helper может выбрать W16c custom viewmodel, выполнить synchronisation и собственные сроки; его отказ не откатывает уже изменённые state/clip/latch или voice. Здесь нет явной отмены Think/W78, pending reload или prior deadline.

## 0x1003ace0 — CFAMAS_RandomIdleAttempt

При допустимых таймерах и состоянии делает RNG попытку анимаций12/13/14. Native slot1d4, thiscall, plain RET. Связан с unconditional virtual1d4 в bounded shared-frame1011d587..58e.

Один now snapshot: COMISS(W1cc,now)/JA, W1d0/JA,W1d8/JA отклоняют только ordered future; equality/NaN проходят. Затем W128==0,W140==0. RandomLong(0,599) вызывается ДО проверки ironsights; только exact50 и свежий BYTEW178==0 продолжают. Далее RandomLong(0,2):0→sequence12,1→13,2→14,прочее→нет animation. W.virtual198(sequence,1,0); в case2 последний0 берётся из EAX после SUB.

Собственных stores deadlines/state/clip нет; animation helper может иметь side effects. Не выводить из RNG вероятность «раз в600 секунд»: caller покадровый, частота входов и состояние внешние. Не добавлять reload/ground/health guard, которого нет в данном body.

## 0x1003ada0 — CFAMAS_GetItemInfo

Заполняет все11 DWORD ItemInfo и возвращает полный EAX1. ECX=W, stack ItemInfo*, RET4; указатель не проверяется. Layout закреплён SDK weapons.h и native stores.

Поля по offsets:00 iSlot4,04 iPosition0,08 pszAmmo1="famas",0c iMaxAmmo1=150,10 pszAmmo2=NULL,14 iMaxAmmo2=−1,18 pszName=S+WV.classname,1c iMaxClip30,20 iId23,24 iFlags0,28 iWeight5. Также W168=23. Name не hardcoded "weapon_famas", берётся из текущего classname. Нет чтения rules/многопользовательского cap, состояния clip или reserve. ItemInfo slot4 не следует смешивать с inventory chain index1 из1003c9e0.

## 0x1003ae20 — CFAMAS_HolsterAnimation

Вызывает weapon animation3 и ставит только player next-attack deadline через0.5 секунды. Native slot14c, ECX=W, plain RET, без собственных guards.

W.virtual198(3,1,0), затем fresh now и current P. Записать P308=float32(double(now)+double0.5). Не вычисляет duration, не очищает W78/Think/reload/pending/iron/state и не пишет weapon primary/secondary/idle. Отмена внешнего сценария, если нужна, должна быть доказана caller, а не приписана этому короткому body.

## 0x1003ae60 — CFAMAS_ExitIronSights

Повторно читает четыре script-параметра, отправляет reset сообщений прицела, задаёт vuser2.x90, sequence18 и deadlines. Native slot130, ECX=W, plain RET, без собственных state/owner/ammo guards.

Чтение параметров строго forward,right,up,zoom:100dff70(current P,key,S+W110). Просканировать borrowed result доNUL без local NULL/length guard; если первый результат непустой, повторить lookup с заново прочитанными P/S/script, не проверяя второй result на пустоту. Первые3 значения через1016f5ec atof-family/ST0→FSTP float32 в W17c/180/184, zoom через1016b55e atoi-family→signedDWORD W188. Пустой первый lookup сохраняет прежнее поле, не default0. Это4–8 отдельных file lookups, без общего snapshot/finite/clamp; глубокий CRT/locale отдельно.

MessageBegin(1,idGlobal10226668,NULL,current P.edict):COORD0,COORD0,COORD0,BYTE0,BYTE0,End. Затем новый current recipient MessageBegin(1,idGlobal102265cc,NULL,P.edict):COORD350.0f,BYTE0,BYTE0,End. Обычный engine payload8/4 bytes; отправки не доказывают клиентский визуальный результат. На exit чтение script всё равно выполнено, хотя отправляются нули.

Current V.vuser2.x274=90.0f; W.virtual198(18,1,0); только ПОСЛЕ animation BYTEW178=0. Один fresh now→double+0.3→float32 и stores W1d4,W1d0,W1cc. Далее current P.V.weaponanim21c сохранить на стеке, GetModelPtr(current WV.edict) получает ОДИН аргумент; ADD ESP,4 удаляет edict, PUSH model→1000f390(model,saved sequence), ДВА аргумента. Duration ST0+x87 fresh G.time→FSTP W1d8. Idle не равен обязательным0.3, P308/pendingW1a4 не сбрасываются. Ни восстановление PEV fov, ни clip refill не происходят в данном теле.

## 0x1003b130 — CFAMAS_EnterIronSights

Читает параметры script, отправляет IronSights/CameraZoom, устанавливает серверный zoom marker и sequence15. Native slot12c, ECX=W, plain RET; собственных guards timers/clip/owner/cvar нет.

Тот же точный порядок forward/right/up/zoom и4–8 fresh lookups, NUL scan, двойное чтение непустого значения и conversions, что описаны у Exit. Пустой первый result сохраняет старое поле. Конкретные native writes17c/180/184 через FSTP,188 через EAX, а не reinterpret int-as-float.

MessageBegin(1,idGlobal10226668,NULL,current P.edict):COORD(W17c),COORD(W180),COORD(W184),BYTE(W188),BYTE1,End. Затем новый current recipient CameraZoom102265cc:COORD350.0f,BYTE0,BYTE0,End. Fields перечитываются перед каждым write; не вводить единый snapshot на весь message.

Signed W188 через CVTDQ2PS→float32 в current V274. Полный signed zoom на сервере может расходиться с усечённым wire BYTE. W.virtual198(15,1,0); после callback BYTEW178=1. Один fresh now double+0.3→float32 storesW1d4,W1d0,W1cc; отдельно duration(GetModelPtr(current WV.edict),current P.V.weaponanim) + fresh time в x87/FSTP→W1d8. Точный стек ABI тот же, что Exit. Pending reload, reserve, clip и player P308 не меняются локально.

## 0x1003b420 — CFAMAS_ItemPostFrame

Обслуживает специальную анимацию, pending reload, прыжок/бег, затем общий weapon frame. Native slot158, ECX=W, plain RET. Блоки последовательны: callbacks/предыдущие записи влияют на последующие в том же входе. Нельзя заменить их взаимоисключающим switch или перенести блоки из VP70.

1. Если W128==2 и W1f0==0, сбросить W128=0. Далее сразу suicide-state block. В полном FAMAS body нет блока проверки ironsights_toggle/отпускания кнопки, который есть в CVP70_ItemPostFrame; это локальное отсутствие, не доказательство отсутствия поведения во всех общих callers. Не добавлять такой block при реконструкции данного тела.

2. При W140==2 ScreenFade10119c00(P,&zeroRGB,0.5f,0.5f,128,0). Если fresh P22b0&801!=0: INC DWORDW148; два RandomLong(5,9), первый→frequency, второй→amplitude, оба численно CVTDQ2PS. ScreenShake10119de0(current V.origin,second,first,0.15f,2). Duration/radius заранее сохранены на стеке через оба RNG, это не дополнительные RNG arguments из ошибочного C. Затем RandomLong(0,2); только exact2→RandomLong(0,15)+90 и EmitSound100fc9f0(current P.edict,0,"weapons/mobile/punch_swing.wav",1,0.8f,0,pitch). Независимо от input signed W148>=W144→virtual17c=End1003c700.

3. Перечитать W140==1. Сохранить W128 в ECX; если nonzero и ordered now>W12c: W1cc=float32(double(now)+0.33); W1d8=float32(double(fresh now)+0.35); W128=0; W12c=float32(double(fresh now)+0.33); virtual198(10,1,0). Иначе отдельный fresh now ordered>W12c и сохранённый state==0→W140=2 ДО virtual178=Begin1003c580. Strict COMISS(now,deadline)/JBE отклоняет equality иNaN. Новый state2 не возвращается в уже пройденный block2. Новый Begin назначает Think, не вызывает финальный выстрел немедленно.

4. Pending reload BYTEW1a4!=0: current P1ee8 BYTE==0; один now и P1ee4,W1cc,W1d0,W1d4 COMISS(deadline,now)/JA — equality/NaN проходят. Затем W128==0,W140==0. Если ironBYTE!=0: W178=0 ДО virtual130 Exit1003ae60, pending сохранить. Иначе W1a4=0 ДО virtual1c0 Reload1003c2c0. В этом входе после Exit переход сразу к motion, не повторный Reload; его новые deadlines блокируют последующие ранние проходы. При отказе Reload pending не восстанавливается. У FAMAS pending block находится ПОСЛЕ обоих suicide blocks, в отличие от VP70; End callback выше может допустить его в том же входе.

5. Сохранить ownerEDI и speed=float32(sqrt(double(float32(float32(V.vx*V.vx)+float32(V.vy*V.vy))))). Если ordered0>sum, вызватьCRT1016be90, иначе SQRTSD, включаяNaN, затем CVTSD2SS. Если W1f0!=0,W140!=0,W128==2 или нет ordered now>W1cc, перейти к общему frame, не возвращаться мимо него. Saved speed далее не заменяется fresh velocity.

6. Getter100f5da0(saved P)→полный EAX0/1 по BYTEP3aa. При nonzero,iron==0,ordered fresh now>W1d4: только state0→W128=5, animation22. Взять float32 d=duration(GetModelPtr(WV.edict),current P.V.weaponanim). W1cc=float32(double(d)*0.5+double(now)); W12c=float32(d+fresh now) через ADDSS. Idle/secondary на start не записываются. Если gate прошёл при state!=0, не выполнять start или exit. Если gate не прошёл и state5: animation23, duration d; W1cc=float32(now+d), W128=0, W1d8=float32(fresh now+d), оба ADDSS. Это не полный player movement, а weapon transition по motion flag.

7. Отдельно: saved speed ordered>0, current flags40000h и W128 не5/1→W128=1; animation8; duration d; W1cc=float32(double(d)*0.5+double(now)), W12c=float32(d+fresh now). FAMAS не пишет secondaryW1d0 или idleW1d8 при sprint entry — отличие от VP70. Fresh state/flags берутся после jump callbacks, saved speed остаётся прежним.

8. Снова current ownerEDI/flags40000h, saved speed ordered>0, state!=5 и==1, ordered now>W12c: пересчитать fresh speed тем же float/double/sqrt pipeline. Только ordered exact0 пропускает анимацию; nonzero иNaN проходят UCOMISS/LAHF/TEST44/JNP. Animation9; duration d; перечитать ownerEDI; W12c=float32(fresh now+d). Начальный saved speed всё ещё должен быть ordered>0 — freshNaN не отменяет этот уже пройденный gate.

9. Exit использует ownerEDI, сохранённый в block8 (перечитывается после его animation/duration, если ветка выполнялась). Если flags40000 отсутствует ИЛИ saved speed ordered<=0, ordered now>W12c и state!=5/==1: animation10; вызвать duration по current model/weaponanim, но отбросить результат через FSTP ST(0). W1cc=float32(double(fresh now)+0.33); W128=0; W1d8=float32(double(fresh now)+0.35). Secondary и W12c не меняются в этом exit. При flags set и savedNaN COMISS(0,speed)/JB не допускает exit. Не заменять fixed delays вычисленной длительностью.

10. Все нормально завершающиеся пути call1011d560(W), затем epilogue/RET. Общий frame вначале вызывает virtual1d4→1003ace0 RandomIdleAttempt (bounded caller сохранён), может завершить reload и выбрать input. Поэтому reset W128 в начале происходит раньше общего refill в конце: завершение refill не сбрасывает sprint state задним числом в этом же входе. Возможные другие shared effects не приписываются локальному FAMAS.

# Support и оставшиеся границы

Полный support100f5da0:XOR EAX,EAX;CMP BYTE[P3aa],0;SETNE AL;RET. Полный duration1000f390(model,sequence): NULL model либо signed sequence>=numseq(a4)→0; отрицательный sequence не проверяется. Descriptor=model+seqindex(a8)+sequence*0xb0. Signed numframes38<=1→0, иначе float32(float32(numframes−1)/fps20)→ST0; fps0/finite guard отсутствует. GetModelPtr получает1 аргумент, duration2; C arity не использовать как ABI.

Закрыты FAMAS Enter/Exit/ItemPostFrame/Deploy/ItemInfo/Holster/random-idle. Следующие границы: полный native refinement Primary1003bbd0 и Reload1003c2c0 (ранние REVIEW сохраняются), shared reload/input/cancellation и прочие consumers, полное уточнение MeleePushBack100e8b40, standalone ammo/неразобранные классы. ReadItemDescriptionField и CRT conversions известны по сохранённым контрактам, но глубокая locale/CRT семантика не объявляется закрытой только из-за этих callers. Runtime доступность subtitle/resources и визуальные эффекты не проверялись.
