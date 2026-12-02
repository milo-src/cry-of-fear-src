# CMp5 creation, metadata, deployment, holster and idle

Статический анализ оригинального server hl.dll, SHA-256751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Шесть новых полных локальных тел из прежней очереди; повторно не засчитываются уже описанные MP5 PrimaryAttack/Reload/Precache. Игра и ресурсы не менялись. W — CMp5(this), V=[W+4], P=[W+160].

RTTI .?AVCMp5@@: vptr101b4288, COL101fb088, type descriptor1021d624. Slots2c=Spawn1005be20,30=Precache1005b2e0,13c=GetItemInfo1005a490,144=Deploy1005a400,14c=Holster1005a510,198=SendAnimation1011f5d0,1c4=WeaponIdle1005c300. Export weapon_mp5→1005c3b0→factory1005a320 и role gate118→1005bda0 ранее подтверждены в [player-role-mp5](../player-role-mp5/contract.md).

Native descriptors подтверждают ITEM: strwmodel10c, script110, m_iSprintState128, m_bCanSuicide13c BYTE, m_iSuicideState140, m_pPlayer160, m_iId168. WEAPON: custom_w_model170, custom_script174, m_bIronSights178 BYTE, m_flKickPerShot198, m_flTimeWeaponIdle1d8, m_iClip1e4, m_iDefaultAmmo1f4. MONSTER308=m_flNextAttack (поле используется наP). ENTVARS168=frags,160=renderfx. В native ITEM save table два descriptor с одним и тем же name m_iSprintIdleAnim1 и offset158; этот факт сохранён, но не используется для выдуманного именования второго DWORD15c.

## 0x1005a320 — CMp5_GetOrCreatePrivateInstance

cdecl(V), EAX=private pointer, plain RET. Получает или создаёт CMp5 private allocation размером1fc. Это фабрика за export weapon_mp5; не Spawn и не заполнение характеристик оружия.

Если входVNULL, вызывает engine CreateEntity10222f9c; при ненулевомedict V=edict+80. При неуспехе продолжает сVNULL до[V+20c], без безопасного выхода. Существующий V.edict+7c private возвращается без RTTI проверки и без перезаписи+4. Иначе вызывает PvAllocEntPrivateData10223044(edict,1fc); при успехе устанавливаетvptr101b4288, private+4=V и возвращаетpointer. При allocationNULL native делаетXOR EAX,EAX и запись[EAX+4]=V. ЭтоNULL+4 write, а не нормальный returnNULL и не глобальная iRam00000004 из Ghidra.

Фабрика не вызывает общий constructor/Spawn/Precache и локально не обнуляет поля. Нулевая инициализация allocation зависит от engine. Слоты/размер/две собственные записи подтверждены rawPE; невозможно вывести из этого полную безопасность failed-allocation path.

## 0x1005a400 — CMp5_DeployNormalizeStatesAndSelectModels

Thiscall ECX=W, plain RET; возвращает неизменённый EAX общего Deploy1011c1a0, хотя Ghidra показываетvoid. Перед его вызовом устанавливает sprintState128=0, suicideState140=(прежнее140==666 ?1:0), и clip1e4=0 только если прежнийclip==-666.

Если rules10222ee4!=NULL и rules.virtual20()!=0, вызывает1011c1a0(W,"models/weapons/mp5/v_mp5.mdl","police/models/weapons/tmp/p_tmp.mdl",0,"onehanded",0,0). В остальных случаях playerModel="models/null.mdl"; остальные пять аргументов те же. Это точный оригинальный TMP model path в MP5-методе, не исправленная догадка. Последовательность stack pushes подтверждает шесть DWORD; helper получаетECX=W.

Локальные state mutations происходят до common Deploy и сохраняются даже при его отказе. Caller не проверяет owner самостоятельно. Полный общий Deploy с допуском, custom_v_model override, сбросом ironsights, texture/wire/animation/timer эффектами описан в [server-glock-deploy](../server-glock-deploy/contract.md). Поэтому указанные paths — аргументы, не гарантия конечной модели приcustom override. EAX0/1 возвращается helper; локальныйcallee не подменяет его успешным результатом.

## 0x1005a490 — CMp5_GetItemInfoAndSetId

Thiscall ECX=W, stack ItemInfo*out, RET4, EAX1. Заполняет11DWORD структурыItemInfo и одновременно задаётW.m_iId=27. NULL guards отсутствуют.

Поля по SDK/native32-bit ABI: iSlot=4, iPosition=0, pszAmmo1="mp5", iMaxAmmo1=300, pszAmmo2=NULL, iMaxAmmo2=−1, pszName=stringbase+V.classname, iMaxClip=30, iId=27, iFlags=0, iWeight=5. pszName получается из текущегоV.classname, а не непосредственноliteral weapon_mp5; pointer на строку не копируется и не выделяется.

Все44 байта выходной структуры записываются явно; за ними локальныхstores нет. MaxAmmo1 остаётся300 без проверкиMP, хотя конкретный CMP5Ammo_AddThirtyMP5Rounds использует cap90 в MP-ветке. Различие metadata и pickup policy подтверждено и не должно автоматически «выравниваться» при восстановлении.

## 0x1005a510 — CMp5_HolsterAnimationAndOwnerAttackDeadline

Thiscall ECX=W, без читаемых stack arguments, plain RET. Вызывает W.virtual198(19,1,0), затем пишет P.m_flNextAttack(+308)=float32(globals.time+1.0). Смысловогоreturn value не формирует.

Owner и time читаются после animation callback; ownerNULL не проверяется. ADDSS выполняетfloat32 сложение, не double. Конкретныйslot198=1011f5d0 отправляет animation и пишет owner weaponanim; аргументы1/0 передаются, хотя этот общийcallee их не читает. Здесь нет удаленияW, остановки loop sound, принудительного сбросаsprint/ironsights или clip mutation. Эти операции нельзя приписыватьHolster без других callers.

## 0x1005be20 — CMp5_SpawnDefaultAmmoScriptAndFallInit

Thiscall ECX=W; сначала V.classname=literal"weapon_mp5"−stringbase, затем virtual30 Precache. Выбирает world model: приW.custom_w_model170!=0 stringbase+170, иначе"models/weapons/mp5/w_mp5.mdl"; передаётегоengine SetModel(V.edict,path). Затем id168=27, DWORD158=14, DWORD15c=14.

Считываетfloat V.frags(+168). Native COMISS/JBE направляет всеordered значения<=0 иunorderedNaN в default branch. Ordered>0 конвертируетсяCVTTSS2SI вsignedint с усечениемкнулю; положительные0<frags<1 дают0, overflow/+infinity приmaskedexceptions дают integer-indefinite80000000h. В default branch ordered exactfrags==−2 ставитclip1e4=−666; приNaN/прочихзначениях старыйclip сохраняется. DefaultAmmo1f4 получает300 во всей default branch, иначе результатconversion. Это не clamp к30 и неусловная полнаязарядка.

УстанавливаетkickPerShot198=float32raw3eb33333 (около0.35). Еслиscript110==0, вычисляетliteral"inventoryitems/weapons/weapon_mp5.txt"−stringbase, записываетscript и повторяет вычисление, пока результатнулевой; native JE на1005bef6 используетflags отSUB, а не отMOV. Обычная ветка выполняетсяодинраз, но приравенствеbase адресуliteral возможенloop. Приcustom_script174!=0 заменяетscript этимstring_t **после** loop, поэтомуcustom не обходит патологическийzero-default случай.

Сохранённый послеSetModel V вEDX получаетrenderfx160=99. W.m_bCanSuicide13c=1; W.strwmodel10c всегдаполучаетdefault world model string_t, даже если SetModel использовалcustom. Вконце tail JMP1011d150(W) FallInit, неcall с потеряннымreturn: послеPOP ESI сохраняетсяcaller return address. ОбщийFallInit задаётmovetype/solid/bounds/callbacks, описан отдельно. Не следует считатьid/clip/owner полностьюинициализированными одним этимметодом.

## 0x1005c300 — CMp5_WeaponIdleCurrentAnimationDuration

Thiscall ECX=W, plain RET. Безусловно вызывает100dfea0 сECX=P, stack(outVector на12-byte local, rawfloat3db27eb6). Поддерживающийконтракт доказывает, чтоhelper только копируетglobals.v_forward, игнорируяreceiver ивторойаргумент. Это неautoaim trace, результатlocalздесьнеиспользуется.

Затем сравниваетidleDeadline1d8 сglobals.time: COMISS/JA выходиттолькоприordered deadline>now; unorderedNaN проходитдальше. ПриsprintState128!=0 выходит. Если BYTEironSights178==0, вызываетvirtual198(1,1,0); приironSights!=0 пропускаетanimation, но всёравнообновляетdeadline.

Послеопциональногоcallback перечитываетownerP.V.weaponanim(+21c). Кладётsequence наstack, затем вызываетengine GetModelPtr10223070 **с одним аргументом W.V.edict**. Снятие4байт послеэтоговызова оставляетsequence наstack; далееPUSH model иcall1000f390(model,sequence), затемADD ESP,8. Ghidra ошибочнослилsequence во второйаргументGetModelPtr и скрылего уduration helper. Выбираетсяmodel оружейнойentity, неP.viewmodel и неplayeredict.

Studio_SequenceDurationByIndex1000f390 возвращаетST0; затемFADD DWORD current globals.time иFSTP DWORD W.idleDeadline1d8. Этоx87 промежуточное сложение сfloat32 store, а не случайный idle timer илификсированныйинтервал. ПриironSights таймеропираетсянасуществующийowner weaponanim. Непригодныйsequence/model, fps0/NaN иотрицательныеиндексы следуютобщемуduration-контракту безлокальныхguards. Клипы, ammo иsprint здесьнеизменяются.

## Остаток и навигация

Шестьтел закрыты сnative ABI, полнойветвизацией, RTTI, ItemInfo layout иполямиsave metadata. Прицеливание1005a550/1005a820, ItemPostFrame1005ab10, melee1005bc60, suicide1005bf40/1005c0c0, release1005c1b0/1005c240 ипрочиеCMp5 handlers остаютсяотдельнымипунктами. Ужеимеющиеся ranged/PlaySFX descriptions неравнозначныполномуразборувсехэтихметодов; этаработанеутверждаетготовностьвсегооружияилиегоruntime parity. ПроверяютсяисходныеPEbytes иидемпотентностьдокументации; автоматическийзапускигрынепроводится.
