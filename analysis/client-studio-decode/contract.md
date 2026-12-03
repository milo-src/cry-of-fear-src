# Studio bone controllers, compressed animation and quaternion math — PASS240

Статический разбор оригинального client.dll, SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360. Шесть новых тел, без запуска DLL, изменения ресурсов, внедрения или сборки игры. Proposed names описывают поведение, а не найденные debug symbols. Точность полного оригинального runtime не заявлена.

# Маршрут и доказательства

Caller/orchestration: analysis/client-studio-animation/contract.md (PASS239); SetupBones/matrix pipeline: analysis/client-studio-pose/contract.md; vtable/lifetime: analysis/client-studio-lifetime/contract.md. Старые hash-pinned документы сохранены. Новый пакет закрывает три vtable entry и ранее оставленный quaternion helper, плюс два его смежных helper. C-файлы: decompiled/client/captures/studio-decode-native/000..005-pseudocode.c. REA bundles rea-* (4 C + 4 info) и rea-math-* (2 C + 2 info); evidence.json хранит байты/константы/поддерживающие ссылки, verify.py проверяет PE/ABI/dispatch/layout и граничные модели.

| Slot / kind | Entry | Предложенное имя | C |
|---|---|---|---|
| v38 | 1008bdd0 | Studio_CalcBoneAdj | 000 |
| v3c | 1008c200 | Studio_CalcBoneQuaternion | 001 |
| v40 | 1008c040 | Studio_CalcBonePosition | 002 |
| cdecl | 100913f0 | Quaternion_SlerpMutable | 003 |
| cdecl | 10090dd0 | AngleQuaternionRadians | 004 |
| cdecl | 10091750 | Vector3_EqualOrdered | 005 |

Обозначения: H=*(this+44); f32 — округление float32, D(x)=double(float32 x). Обычные masked FP exceptions; payload NaN, trap/control-mode и точная libm-rounding вне доказанного объёма. raw native SSE/x87 является приоритетным над неточным C, особенно для типов bonecontroller/index и XMM0 math ABI.

# Общий формат RLE для rotation/position

mstudioanim_t — шесть uint16 offsets (12 bytes), каждый от начала текущего anim record; 0 означает отсутствие потока. mstudioanimvalue_t — 2 bytes: header.valid=byte0, header.total=byte1, либо signed int16 sample. Блок состоит из header и valid samples, следующий начинается через 2*(valid+1) bytes. total — число кадров блока; хвост после valid повторяет последний sample.

Обе функции ищут блок одинаково: k=frame, но если unsigned total<valid, принудительно k=0. Пока signed k>=total: k-=total; переход к следующему блоку; если новый total<valid, снова k=0. Native использует CMP byte/CMOVAE для проверки total>=valid и signed JG/JLE для k. Ни общего byte bound, ни лимита блоков, ни total!=0 guard, ни запрета отрицательного frame нет. Malformed input может привести к чтению за пределами; эти наблюдения не дают права называть алгоритм безопасным parser.

После поиска S[j]=signed int16 по block+2*j, где S[0] — header как int16 и обычно не является sample. Следующий блок начинается на S[valid+1], его первый sample — S[valid+2]. Это принципиально для границы.

## 0x1008bdd0 — Studio_CalcBoneAdj

Вычисляет adj[j] по studio bonecontroller descriptors, current/previous bytes и mouthopen. ECX=this; stack(float d, float* adj, byte* cur, byte* prev, byte mouth); RET14. Bounds [1008bdd0,1008c007). Dispatch tables после тела не являются исполняемыми инструкциями.

H.numbonecontrollers+94, controllerindex+98. Descriptor stride0x18: bone+0 (не читается), type+4, start+8, end+c, rest+10 (не читается), index+14. Цикл signed j<count; размер локального adj32 bytes у caller не ограничивает этот цикл. adj индексируется j, не descriptor.index. type=descriptor.type&0x7fff. Только exact type1/2/4 записывает линейное значение; exact8/16/32 записывает f32(D(value)*pi/180). Иные комбинации битов и0 оставляют adj[j] без записи. Таблицы1008c008/1008c014 декодированы отдельно и закреплены в evidence.

При signed index<=3 используются controller bytes (нижней границы0 нет). Пусть u=cur[index],v=prev[index],d=f32 аргумент. Если type flags не содержат0x8000: z=f32(((1-D(d))*v+D(f32(u*d)))/255); z=MINSS(1,MAXSS(0,z)); value=f32((1-D(z))*D(start)+D(f32(end*z))). Нет предварительного clamp d; NaN MIN/MAX передаётся по второму операнду. Окончательная запись идёт после проверки exact type.

При RLOOP0x8000 и abs(u-v)<=128: value=f32(((1-D(d))*v+D(f32(u*d)))*(360/256)+D(start)). Если abs(u-v)>128, native читает **cur[j] и prev[j] по порядковому номеру descriptor**, хотя условие использовало descriptor.index. Эта особенность подтверждена EBX=cur+j и сохранённой prev-cur разницей. A=(cur[j]+128)&255, B=(prev[j]+128)&255. v=f32(f32(f32(B*f32(1-d))+f32(A*d))-128); value=f32(D(v)*(360/256)+D(start)). Здесь внутренняя сумма и вычитание128 single, затем multiply/add double. Не исправлять индекс j на index без осознанного отклонения от оригинала.

При index>3 игнорируются d и RLOOP; z=MINSS(1,f32(unsigned mouth/64)); value=f32((1-D(z))*D(start)+D(f32(end*z))). mouth читается младшим byte stack argument. Полученное значение переводится в radians лишь для exact rotational type8/16/32. При обычных валидных bytes z>=0 автоматически; отдельного нижнего clamp нет.

## 0x1008c200 — Studio_CalcBoneQuaternion

Декодирует два соседних угла каждой оси, добавляет bonecontroller adjustments, преобразует их в кватернионы и при различии смешивает. ECX не используется; виртуальный ABI stack(int frame,float s,bone,anim,adj,outQ), RET18. Bounds [1008c200,1008c3ec).

Для axis0..2 читается anim.offset[axis+3] (+6/+8/+a). Нулевой offset даёт a0=a1=bone.value[axis+3] (+4c/+50/+54). Иначе после общего RLE поиска: если k<valid, sample0=S[k+1]; sample1=S[k+2] при k+1<valid, sample0 при k+1<total, иначе S[valid+2] (первый sample следующего блока). Если k>=valid, sample0=S[valid]; sample1=sample0 при k+1<total, иначе S[valid+2]. Конверсия signed short→float, затем aN=f32(f32(sampleN*bone.scale[axis+3])+bone.value[axis+3]); scale+64/+68/+6c.

bone.bonecontroller[axis+3] (+34/+38/+3c) — int32, sentinel -1; не float и не «-NaN», как показывает Ghidra. При любом другом индексе оба aN получают adj[index] через ADDSS. В отличие от position-функции, **adj==NULL здесь не проверяется**. Границы index не проверяются. Через10091750 сравниваются все три итоговых угла exact ordered equality; при равенстве один10090dd0 сразу пишет outQ, s не нужен. При различии строятся два локальных quaternion[4] и100913f0(q0,q1,s,outQ). s не ограничивается ни здесь, ни в Quaternion_SlerpMutable; caller frame fraction может быть отрицательной.

Временный q1 может быть изменён знаком в slerp; он локален. Это отличается от Studio_SlerpBones PASS239, где q2 указывает в массив позы и изменение наблюдаемо вызывающим кодом.

## 0x1008c040 — Studio_CalcBonePosition

Декодирует три координаты кости с RLE-интерполяцией и optional adj. ECX не используется; stack(int frame,float s,bone,anim,adj,outP), RET18. Bounds [1008c040,1008c1fa).

Для axis0..2 outP первоначально получает base=bone.value[axis] (+40/+44/+48). Offset=anim.offset[axis]; при0 поток пропускается. Иначе общий RLE поиск даёт k/valid/total. При k<valid и k+1<valid выполняется interpolation между S[k+1] и S[k+2]. При k<valid и k+1>=valid берётся **только S[k+1]**, независимо от total. Это отличие от rotation: даже когда valid==total и следующий кадр начинает новый блок, position не смешивает его на последнем явном sample.

При k>=valid берётся S[valid]; если k+1<total, без interpolation, иначе смешивается с S[valid+2]. Для single sample результат f32(base+f32(sample*scale)). Для interpolation результат f32((D(f32(next*s))+(1-D(s))*current)*D(scale)+D(base)), где scale=bone.scale[axis] (+58/+5c/+60). Промежуточный смешанный sample не округляется float32 до масштабирования; нельзя заменить всё одним float lerp без изменения rounding.

После decode bone.bonecontroller[axis] (+28/+2c/+30) проверяется на int32 -1, затем adj на NULL. Если оба условия разрешают, outP=f32(adj[index]+decodedPosition). Другие отрицательные индексы/границы не проверяются. Нулевой offset всё равно допускает controller adjustment. В отличие от rotation, nullable adj действительно поддержан.

## 0x100913f0 — Quaternion_SlerpMutable

Смешивает quaternion p и q; при выборе кратчайшего представления может инвертировать **сам входной q**. Cdecl stack(p,q,float t,out), RET; output4 floats. Native span [100913f0,10091744), Ghidra body имеет два диапазона [100913f0,1009150a) и [10091510,10091744); шесть промежуточных NOP bytes не выданы за body instructions.

Считает single Dminus=sum((p[i]-q[i])²), Dplus=sum((p[i]+q[i])²), порядок i=0..3, включая явное +0 после первого квадрата. При ordered Dminus>Dplus XOR всех четырёх sign bits q в памяти; иначе q не меняется. Не заменять на immutable temporary без учёта side effect. Для нормальных конечных normalized inputs это выбор shortest representation; не универсальная гарантия для NaN/overflow/aliasing.

c=f32(f32(f32(f32(p1*q1)+f32(p0*q0))+f32(p2*q2))+f32(p3*q3)); dot суммируется y,x,z,w. eps=double1e-6. Если ordered 1+D(c)>eps: при ordered 1-D(c)>eps theta=f32(acos(D(c))), sinTheta=f32(sin(D(theta))), qWeight=f32(sin(D(f32(theta*t)))/D(sinTheta)), pWeight=f32(sin((1-D(t))*D(theta))/D(sinTheta)). Иначе qWeight=t, pWeight=f32(1-D(t)). Четыре компоненты out=f32(f32(q*qWeight)+f32(p*pWeight)); без нормализации, ограничения t, clamp dot или нулевой длины.

Если 1+D(c)<=eps **или unordered**, идёт fallback: сначала out=(-q.y,q.x,-q.w,q.z); A=f32(sin((1-D(t))*pi/2)), B=f32(sin(D(t)*pi/2)); затем только out.x/y/z смешиваются с соответствующими p компонентами и A/B. **out.w остаётся q.z**, не интерполируется. Для обычных normalized finite inputs этот случай после sign selection обычно не нужен, но native ветвь существует и не удаляется. Гарантия произвольного overlap p/q/out не установлена: fallback пишет out до последующих чтений q/p.

Math ABI:100f8320 и100f8160 принимают/возвращают double в XMM0, доказанный sin/cos route из client-queue и graphics/studio-chrome.100f7c40 — acos-family double XMM0: сохранён entry FP-control dispatch, fallback100f8149 передаёт double на стек в1011995f и переводит ST0 обратно в XMM0; x87 body содержит sqrt((1+x)*(1-x)) и FPATAN, diagnostic literal101629e0="acos". Это идентификация math service и ABI, **не полный реверс всех libm polynomial/error/FP-mode paths**; таких новых REVIEW не добавлено. Ghidra no-arg void math calls не являются настоящими сигнатурами.

## 0x10090dd0 — AngleQuaternionRadians

Преобразует три угла в quaternion(x,y,z,w) через половинные углы и sin/cos. Cdecl stack(angles,outQ), RET. Bounds [10090dd0,10090f0c). Вход — radians; degrees conversion здесь нет, в отличие от EulerMatrix10090c30.

Для j=2,1,0 последовательно вычисляет h=f32(D(angle[j])*0.5); sin/cos получают D(h) в XMM0, результаты округляются float32. Обозначим sx/cx по axis0, sy/cy поaxis1, sz/cz поaxis2. Формулы с отдельным f32 после каждого MULSS и ADDSS/SUBSS: qx=(sx*cy)*cz-(cx*sy)*sz; qy=(cx*sy)*cz+(sx*cy)*sz; qz=(cx*cy)*sz-(sx*sy)*cz; qw=(sx*sy)*sz+(cx*cy)*cz. Хранение x,y,z,w в таком порядке, нормализации нет. Все входные углы прочитаны до первого output store; общий контракт произвольного memory overlap за пределами этой последовательности не расширяется.

## 0x10091750 — Vector3_EqualOrdered

Сравнивает ровно три float-компоненты и возвращает EAX1 при ordered equality всех, иначе EAX0 на первом различии. Cdecl stack(a,b), RET. Bounds [10091750,10091784).

UCOMISS/LAHF/TEST AH,44/JP различает unordered: NaN не равен даже самому себе; +0 и -0 равны; равные бесконечности проходят. Это не memcmp, не epsilon tolerance и не quaternion[4] comparison. Caller1008c200 использует результат для обхода второй AngleQuaternion и slerp только при точном совпадении трех angles. Nullable pointers/bounds не проверяются.

# Очередь после PASS240

Из10 vtable bodies PASS239 закрыты3; остаются7:1008dad0 DrawPlayer,+1c1008bd20,+241008e780,+501008efe0,+581008ea00,+5c1008e270,+601008eae0. Quaternion100913f0 и два math helper теперь разобраны отдельно, без двойного учёта. Далее player/gait/attachments и связанные способы подготовки данных.

Старый pending C не уменьшился: все шесть записей ранее отсутствовали в сохранённом корпусе. Полная game/asset fidelity, libm внутренности, player pipeline, engine/lifetime при malformed inputs, FP exceptions и интеграция остаются отдельными задачами. Статический разбор не считается готовой восстановленной компилируемой реализацией.
