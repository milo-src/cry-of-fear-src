# Client weather FX: expiry, draw, sprite loader — PASS207

Статический разбор оригинального client.dll, SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360. Прочитаны полные C и native bodies трёх функций; новый C только 10094580, два старых REVIEW уточнены. Это не восстановленный компилируемый исходник и не runtime/visual parity. Игра не запускалась и не изменялась. Native имеет приоритет над ошибочными float-типами, void return и NaN-ветками декомпилятора.

Навигация: sprite loader → 10094580; lifetime/free list → 100858a0; четыре режима FX, geometry, sound и draw recycle → 10092390. Источник type2 Ripple и лодочные размеры10/60: analysis/client-boat-bridge/contract.md и analysis/server-boat-motion/contract.md. Старые краткие карточки сохранены в previous-reviews.json; старый weather.md остаётся исторической опорой, точные уточнения ниже.

## 0x10094580 — Client_LoadSpriteFormattedResolution

Загружает спрайт через форматируемый путь: signed selector1018f430<640 выбирает320, иначе640; sprintf в локальный buffer256, затем engine SPR_Load. На нормальном возврате EAX содержит handle спрайта, хотя Ghidra объявляет void. Новая функция добавлена в корпус.

ABI cdecl, аргумент[ebp+8] — format. 10094593..a3 выбирает integer320/640 signed CMOVL; это resolution selector, но его writer и окончательное имя screen width здесь не установлены. Локальный buffer расположен[ebp-104h..ebp-5], cookie[ebp-4]. В 100945b1 вызывается 1000c900(buffer,format,resolution), return игнорируется. 100945bd вызывает SPR_Load[101b2608](buffer). Cookie-check100b42c0 на нормальном пути не изменяет EAX; вызывающий renderer сразу передаёт этот EAX в GetSpritePointer. Это прямое подтверждение handle-return, не вывод из Ghidra signature.

1000c900 — varargs sprintf wrapper: va_list начинается[ebp+10h], backend получает destination, SIZE_MAX, format, locale0, va_list и options|1. Полное тело wrapper прочитано, внутренний CRT backend не объявлен закрытым. Нет bounded formatting/path-length/format/handle validation в loader. Все три пути текущего renderer не содержат '%' и не используют лишний resolution argument. Каждый непустой draw снова обращается к loader; локального кэша здесь нет, поведение engine cache не исследовано. Security-cookie failure sink100b4ab5 за пределами этого разбора.

## 0x100858a0 — Weather_ExpireImpactPool

Обходит активные FX узлы stride34h и возвращает истёкшие записи в free list с DEC1054504c. Условие удаления строго ordered now>float(spawn+lifetime): равенство и unordered comparison сохраняют запись. Исправление старой карточки: ветка ошибки проверяет signed capacity<=1, а не NULL pool pointer.

100858a4 получает GetClientTime один раз и сохраняет float32. Global previous-index10190244 сбрасывается в0 до signed проверки10190240<=1. При недостаточной capacity rate10545008=0 и Con_Printf("Rain error: failed to allocate memory block for fx objects!\n"); список и count не сбрасываются. В обычной ветке P=[1019023c] разыменовывается без NULL guard. Head=*P; zero head завершает проход. Payload=P+index*34h+4; дополнительная проверка вычисленного адреса на0 не является проверкой валидности P или index.

Payload+0 spawnTime,+4 lifetime. ADDSS округляет deadline до float32, COMISS now,deadline и JBE10085925 сохраняет узел при now<=deadline и при unordered (если FP exceptions замаскированы). На удалении idx=link(previous), link(previous)=link(idx), link(idx)=freeHead, count--, freeHead=idx. Previous остаётся прежним; на сохранении previous=link(previous). Продолжается с link(previous), поэтому последовательные expired узлы не пропускаются. Нет type filter, count-underflow guard, очистки payload или исправления отрицательного lifetime. Renderer удаляет иначе — см. следующую карточку.

## 0x10092390 — Weather_DrawImpacts

Рисует horizontal XY quads для ring/splash/boat Ripple/drip FX, включая точные type2 и type3 ветки. После draw возвращает alpha<=0 узлы в free list БЕЗ уменьшения1054504c. Подтверждена разница с expiry, frame-per-draw splash и cumulative-per-draw drip Z; прежнее объединение всех колец в age*25 неполно.

Вход сначала разыменовывает P1019023c и проверяет active head; пустой head возвращает сразу, не сбрасывая previous. Нет NULL/capacity guard. На непустом head получает baseline time(float32), previous=0, заново читает head. Затем через10094580→GetSpritePointer загружает sprites/waterring.spr, sprites/wsplash_x.spr, sprites/hi_rain.spr. Для каждого SpriteTexture(model,0), RenderMode5(kRenderTransAdd), CullFace1(TRI_NONE). Результаты не проверяются; state не восстанавливается в конце. Даже если перечитанный head оказался0, три загрузки и настройка выполняются до проверки payload.

Type1: model wsplash+48h читается как число кадров; signed frame<frameCount-1 → frame++ (32-bit arithmetic), иначе frame сохраняется. Alpha=float32(.4), halfextent5. Это один шаг анимации на draw, не время/частота кадров. Нет lifetime check внутри этой ветки, она полагается на внешний expiry.

Type2: свежий GetClientTime для узла; x87 subtraction spawn, затем округление в float32, DIVSS lifetime → t. q=MINSS(1,t), только верхний предел; отрицательный t сохраняется, NaN второго операнда сохраняется. Alpha=A-float32(A*q), где A=payload+14h; halfextent=float32(double(q)*double(1.2)*double(signed int payload+20h)). Порядок SSE float/double conversions важен. Это waterring frame0; размер из Ripple packet, а не age*25. Для нормальных лодочных size10/60 максимальный halfextent12/72 при q=1; полная ширина удвоенная.

Type3: свежий GetClientTime, q по той же верхней границе. n=CVTTSS2SI(float32(q*512)); newZ=float32(storedZ-float32(n)); результат записывается одновременно в payload+2ch и position.z+10h КАЖДЫЙ draw. Это накопительное смещение, не вычисление от неизменной начальной Z и не скорость*deltaTime. PM_PointContents(position,NULL). После callback перечитывает оба Z: если ordered storedZ-512>=position.z, либо contents==-2(solid), либо==-3(water), проигрывает ambience/drip.wav с volume1 в position и alpha=0. Иначе alpha=A-float32(A*q). Halfextent5, hi_rain frame0. Height comparison использует уже обновлённые поля; для обычных конечных значений без callback mutation он обычно ложен, но не удаляется из контракта (float precision/особые значения/callback writes). NaN/overflow CVTTSS2SI зависит от FP exception mode; при masked invalid x86 возвращает integer indefinite, это не обычный cast с определённым C поведением.

Type0 и любой иной integer tag: baseline time используется для halfextent=float32((baseline-spawn)*25). Alpha=float32(float32(float32(lifetime+spawn)-baseline)/lifetime*A), с последовательным float32 округлением операций; нет clamp. Sprite waterring frame0. Tags и frame — integer DWORD, а не subnormal float значения, показанные старым C.

После расчёта tag перечитывается для выбора sprite. Всегда SpriteTexture, Color4f(1,1,1,alpha), Begin(TRI_QUADS=2), затем (UV→position): (0,0)→(x-r,y-r,z); (0,1)→(x-r,y+r,z); (1,1)→(x+r,y+r,z); (1,0)→(x+r,y-r,z); End. Это плоскость XY, не camera-facing billboard и не surface-normal aligned quad. Даже alpha0/negative submit происходит до recycle.

100927e0 COMISS zero,alpha; JB1009281a сохраняет при alpha>0 ИЛИ unordered. При ordered alpha<=0 выполняет тот же indexed splice в free list, но без DEC1054504c. Previous не сдвигается на удалении, сдвигается при сохранении; payload не очищается. Полное тело native не содержит обращения к1054504c. Поэтому C if(0<alpha) без unordered handling недостаточен для точной реконструкции.

# Shared layout and call order

P1019023c — массив узлов;10190240 capacity/sentinel boundary;10190244 global traversal predecessor;10190248 free-list head. Узел имеет stride0x34, link DWORD+0, payload+4. Offsets ниже относительно payload, не начала узла:

| Offset | Observed meaning |
|---|---|
| +00 | spawnTime float |
| +04 | lifetime float |
| +08/+0c/+10 | position xyz float |
| +14 | initial alpha float |
| +18 | integer type |
| +1c | integer animation frame |
| +20 | integer type2 size |
| +24/+28 | не используются изученными телами; не придумывать назначение |
| +2c | mutable type3 stored Z |

Engine table bound by Initialize1001d5a0 copy to101b2608: +0 SPR_Load, +3c GetCvarFloat, +a0 Con_Printf, +d8 GetClientTime, +e4 PM_PointContents, +f8 GetSpritePointer, +fc PlaySoundByNameAtLocation, +148 pTriAPI. SDK32 field order и native indirect slots проверены. TriangleAPI+4 RenderMode,+8 Begin,+c End,+10 Color4f,+18 TexCoord2f,+20 Vertex3f,+28 CullFace,+2c SpriteTexture.

Bounded HUD_DrawTransparentTriangles10093d90..10093dc6: GetCvarFloat("r_weather"); ordered zero пропускает блок (NaN проходит). Порядок:100858a0 expiry→10085980 drops update→10092850 drops draw→10092390 FX draw. Это только локальная ветка внутри большего caller, не полный контракт HUD_DrawTransparentTriangles или доказательство всех входящих вызовов. cl_ripples gate создателя в PASS206 отличается от r_weather gate этого блока.

# Confirmed discrepancy and next work

Наличие двух recycle путей с разным count update подтверждено полными native телами. Вывод, а не runtime наблюдение: count может завышать число active узлов. Пример достижимой локальной арифметики: spawn0,lifetime1,alpha1,type2,size10,expiryNow1 — expiry сохраняет по равенству; drawNow1 — q1/alpha0, draw recycle без count--. Свободный узел возвращён, поэтому это НЕ доказательство утечки выделенной памяти ОС. Связь с creator4000 limit из PASS206 указывает на возможное преждевременное прекращение создания, но другие writers/reset и реальные частоты вызова пока не полностью исследованы. Не исправлять оригинальное поведение молча при реконструкции.

Открыто: init/reset/free pool и все writers1054504c; type3 producers и полный жизненный цикл; full fall-drop update/draw; resource/frame validity; outer HUD gates и alternative callers; resolution selector writer; runtime validation при разных frame rate/FP modes. Boat pointer/view lifetime и boatdisembark input остаются отдельными задачами. Ничего из этого не объявлено закрытым количеством REVIEW.

# Evidence and checks

capture.py повторно читает неизменный DLL и сохраняет полные primary ranges, bounded support, literals/constants, hashes и REA provenance. verify.py независимо отображает PE RVA, сверяет каждую ASM byte row и semantic checkpoints, полные REA ranges, C provenance, API offsets, call destinations и ограниченные арифметические примеры. Эти проверки подтверждают воспроизводимость свидетельств, а не полноту всей игры. Предыдущие contracts/notes сохраняются неизменными.
