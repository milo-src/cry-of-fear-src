# FAMAS: полный выстрел и перезарядка

Pass191. Уточнение двух прежних REVIEW, НЕ две новые функции. Старые тексты сохранены в prior-reviews.txt, прежние evidence paths включены в новые карточки, historical ranged/catalog-notes не изменяются. Полностью прочитаны два primary C/native bodies, четыре support bodies и bounded shared refill. Только оригинальный hl.dll SHA751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641; target не запускался, игровой код/ресурсы не менялись.

W=CFAMAS, P=[W160], V=[P4], WV=[W4], G=*10223188. Hex offsets/addresses; номера анимаций/параметры decimal. Vtable101ae8dc:1a4→Primary1003bbd0,1c0→Reload1003c2c0,190→1011e4a0,198→1011f5d0,1d0→1001f050. Player101a4da8:104→1000d5a0,228→100e01e0. Связи [lifecycle](../server-famas-lifecycle/contract.md), [frame](../server-famas-frame/contract.md), [общий reload](../server-glock-attacks/contract.md), [общий frame](../server-glock-frame/contract.md), [bullet ABI](../server-bullet-traces/contract.md), [PlaySFX](../network/playsfx-server-contract.md). Имена/offsets восстановлены, не авторские исходники.

## 0x1003bbd0 — CFAMAS_PrimaryAttack_FullNative

Полный выстрел FAMAS: gate времени/состояния, отдельные water/empty routes, shell и smoke, debit clip, playback event, recoil/shake, animation, bullet trace, sound и final deadlines. Thiscall ECX=W, plain RET; прежняя краткая карточка damage15/cycle0.06 описывала только loaded route.

Один now snapshot. COMISS(W1cc,now)/JA отклоняет только ordered future, equality/NaN проходят. Затем W128==0 и W140==0. Нет локальных guards secondary/tertiary/reload/owner/health/pressed input. При V.waterlevel1c4==3: только ordered now>W1b0 (COMISS now,deadline/JBE отвергает equality/NaN)→virtual190 EmptySound; после callback W1b0=float32(double(fresh now)+0.25), return. Не пишет attack/idle deadlines, не проверяет clip. Water gate precedes empty gate.

На суше signed clipW1e4<=0: если DWORDW1b8==0, вызвать virtual1c0 Reload и return, без empty click. Иначе тот же strict now>W1b0 gate→EmptySound. ПОСЛЕ sound snapshot BYTEW178 через CMP; flags сохраняются до JE1003bd0c через арифметику SSE/loads. Три отдельных чтения fresh now double+0.5→W1b0,W1cc,W1d0, затем virtual198(oldIron?21:20,1,0). W1d8 не меняется. Нельзя заменить это одной записью timeout или использовать состояние iron после animation.

Loaded signed clip>0: shell рассчитывается ДО MakeVectors по старым global basis. Покомпонентно float32 velocity=(right*220+up*200)+forward*40; position=((WV.view_ofs+WV.origin)+forward*80)+right*20. Все MULSS/ADDSS округляют отдельно, осьright положительная. Cdecl1011cf70(&position,&velocity,WV.angles.y54,W1f8,1), пять DWORD. Это shell index сохранённый Precache, не ammo count.

Затем Particle message destination1,idGlobal10226490,originNULL,current P.edict:SHORT(IndexOfEdict(current WV.edict)),STRING"aurora/gunsmoke.aur",BYTE1,STRING"models/weapons/famas/v_famas.mdl",SHORT0,End. Weapon ID/edict и recipient различаются. Строка model hardcoded даже если Deploy использовал custom model. После MessageEnd заново P: если BYTEP21ea==0, DEC DWORDW1e4; иначе clip не расходуется. Это происходит до event/recoil/animation/bullet/sound.

Сохранить DWORDP2814 в ESI. MakeVectors10119320(&current V.punchangle74), затем fresh P.virtual228(&source). Новый point=source+fresh G.right*32, float32 по компонентам. Engine PlaybackEvent10223134 получает12DWORD:flags=(savedP2814!=1 ?1:0),current P.edict,zero-extended WORD[10231f50],delay0.0,&current V.origin,&point,0.0,0.0,current W168,0,0,0. Второй vector формально занимает API angles-параметр, но содержит eye/right-derived point; не исправлять его по имени API и не объявлять визуальное назначение без consumer. Заранее сохранённый P2814 не перечитывается после callbacks.

RandomLong(−2,2)→signed int CVTDQ2PS float32;100f91b0(current P,random,1.0f,1.0f), три DWORD/RET0c. Два float1 лежат на стеке через RNG, не дополнительные RNG arguments. Full helper при rules!=NULL && virtual20()!=0 отправляет event flags16,WORD10231f44,тот же triple в обоих vector args,все scalar extras0; иначе V.vuser3.x280-=random*20,V284+=20,V288+=20 с float32 операциями. Не смешивать этот event с предыдущим weapon PlaybackEvent.

ScreenShake10119de0(current V.origin,amplitude,frequency,duration,2.0f):при flags4000h→(2,0.1f,0.1f,2),иначе(5,0.25f,0.15f,2). Затем fresh BYTEW178 выбирает animation17 при nonzero либо4 приzero; virtual198(seq,1,0). После неё100f2a50(current P,5), current V.effects118|=2. Новый MakeVectors отfloat32(V.v_angle68/6c/70 + V.punchangle74/78/7c), fresh P.virtual228(&source),100dfea0(current P,&direction,floatbits3e31d0d4). Full100dfea0 просто копирует G.forward28/2c/30, игнорирует ECX и второй аргумент, RET8; это не random spread.

W19c=float32(W198+W19c), W1a0=float32(double(fresh now)+0.25). Затем10088ca0 с fresh ECX=P и17 stack DWORD:outVec*,count1,sourceXYZ BY VALUE,directionXYZ BY VALUE,spreadXYZ BY VALUE изW18c/190/194,distance8192.0f,kind3,tracer2,damage INTEGER15,attacker=P.V,seed=P2288. Result в local outVec далее не используется. Damage неfloat15, не значение kickW19c и не skill lookup. Source/direction вычислены после event recoil/animation callbacks; shell до них использовал другой basis.

После bullet W1d8=fresh now ADDSS1.0.100f9100(current P,1.0f) отправляет ViewKnock id102265a4,destination8,NULLorigin,current P.edict,BYTE(CVTTSS2SI(arg)),End,RET4. Далее fresh P snapshot: virtual104(&stackVec)→view_ofs+origin; cdecl10116a40("weapons_new/famas/famas_shoot.wav",0,1,vecXYZ BY VALUE,saved P,1), восемьDWORD/ADD ESP20h. Это PlaySFX, не EmitSound; совпадение с precache path не предполагается.

После sound current P2298=1,P22a0=float32(double(fresh now)+0.2). Сравнить CURRENT signed clip с0 до финальных timer stores, сохранить CMP flags. W1cc=float32(double(fresh now)+0.06), W1d0=fresh now ADDSS1.0. Если snapshot clip<=0, ещё одно fresh now ADDSS1.0 перезаписывает W1cc. W1d8 уже установлен до ViewKnock/PlaySFX, поэтому эти1-секундные deadlines не обязаны быть бит-в-бит равны. Между финальным CMP и JG callbacks отсутствуют; нельзя пересчитывать clip после imagined callback. Нет local ammo HUD sync, Think scheduling или tracer handling вне вызванного bullet helper.

## 0x1003c2c0 — CFAMAS_Reload_InfiniteReserveException

Полный FAMAS Reload, включая deferred ironsight exit, discard старого clip и специальный обход reserve в общем reload/refill. Thiscall ECX=W, plain RET; прежние ranged artifacts сохраняются как история, не runtime доказательство.

COMISS(W1cc,now)/JA запрещает только ordered future, equality/NaN проходят. W128!=1 и signed W128<=2 (отрицательные значения допускаются); W140==0. Сохранить oldclipEDX и сравнить с DWORD[102318a4+wrap32(W168*0x2c)] — runtime ItemInfo.maxClip. Только exact equality запрещает; это НЕ clip>=30 и НЕ reserve>0. Нужен BYTEW1a4==0. Нет проверки secondary/tertiary, owner health, W1f0 или reserve в данном entry.

Если BYTEW178!=0: поставить pending BYTEW1a4=1,return. Не сбрасывать clip/state и не вызывать Exit здесь. CFAMAS_ItemPostFrame позже снимает iron, вызывает Exit, затем на следующем допустимом входе снимаетpending и вызывает Reload. Если iron уже0: W138=0,W128=2,W1e4=0 ДО общего helper. Старые патроны не возвращаются reserve.

Saved oldclip!=0 (включая negative)→1011c560(W,30,5,floatbits40200000=2.5f,1,0);zero→capacity30,sequence6,floatbits40666666≈3.6f,1,0. Пять stackDWORD, RET14h у helper; caller result не проверяет. Эти duration/1/0 фактически не читаются общим helper. Реальные сроки задаёт10120210(sequence): model duration черезGetModelPtr/SequenceDuration, P308/W1cc/W1d0, затем отдельное time+durationW1d8. Нельзя использовать2.5/3.6как достоверную длительность оригинала.

Full helper1011c560 сначала проверяет current W168==23 (17h). Для FAMAS ОБХОДИТ reserve/delta gates; для других IDs signed reserve>0 и delta>=reserve либоdelta!=0 обязательны. После10120210 сохраняет vptr, virtual1d0() нормализуется вbool; заранееPUSH0 является третьим аргументом последующей animation, не аргументом predicate. У конкретного FAMAS slot1d0→1001f050 возвращает0. Через сохранённый vptr198 вызывается(sequence,0,0); затемW1f0=1,EAX1,RET14h. Clip/reserve не заполняются здесь, предыдущий clip0не откатывается.

Bounded shared completion1011d91f..d9b5:W1f0!=0,clockfloat>=saved P308 ordered (JBотвергаетNaN),ItemInfo.flags bit20 отсутствует. Для current ID23 clip=ItemInfo.maxClip (нормальная регистрация30), затем JMP1011d9ac→W1f0=0. Эта ветка ПРОПУСКАЕТ как reserve subtraction, так и ammo-mirror helper100f5eb0. Для иныхIDs отдельная ветка делает signed min/maxClip−clip transfer, debit reserve и sync. Поэтому собственный FAMAS refill не требует запаса и не расходует его; это конкретная native ID exception, не универсальная логика всех автоматов и не предположение о HUD/других системах.

Completion не сбрасывает W128; derived FAMAS frame обнулит reload-motion state в своём следующем проходе. ItemInfo/ID/state mutations внешними callbacks могут менять эти пути; ID23 выводится из штатного Spawn/GetItemInfo, не из class RTTI одного объекта. Нет runtime утверждения, что любой внешний режим всегда достигает completion.

# Очередь

Основные FAMAS lifecycle/fire/reload bodies теперь имеют подробные native contracts. Открыты глубокий анализ event consumers/P2814 semantics, источники spread/kick, общие внешние cancellation/input callers и runtime parity. Следующий предметный разбор — полный native refinement player MeleePushBack100e8b40 и ещё неразобранные weapon/monster classes. Счётчик файлов не увеличивается: здесь расширены две существующие карточки, все прочие REVIEW сохраняются точно.
