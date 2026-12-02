
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10001180 <.text+0x180>:
10001180:	55                   	push   ebp
10001181:	8b ec                	mov    ebp,esp
10001183:	51                   	push   ecx
10001184:	68 b4 2c 03 00       	push   0x32cb4
10001189:	e8 24 31 0b 00       	call   0x100b42b2
1000118e:	83 c4 04             	add    esp,0x4
10001191:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10001194:	85 c0                	test   eax,eax
10001196:	74 5e                	je     0x100011f6
10001198:	83 3d 40 02 19 10 01 	cmp    DWORD PTR ds:0x10190240,0x1
1000119f:	a3 3c 02 19 10       	mov    ds:0x1019023c,eax
100011a4:	7e 6e                	jle    0x10001214
100011a6:	c7 00 00 00 00 00    	mov    DWORD PTR [eax],0x0
100011ac:	b9 01 00 00 00       	mov    ecx,0x1
100011b1:	c7 05 48 02 19 10 01 	mov    DWORD PTR ds:0x10190248,0x1
100011b8:	00 00 00 
100011bb:	39 0d 40 02 19 10    	cmp    DWORD PTR ds:0x10190240,ecx
100011c1:	7e 51                	jle    0x10001214
100011c3:	ba 34 00 00 00       	mov    edx,0x34
100011c8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
100011cf:	00 
100011d0:	a1 3c 02 19 10       	mov    eax,ds:0x1019023c
100011d5:	8d 52 34             	lea    edx,[edx+0x34]
100011d8:	41                   	inc    ecx
100011d9:	89 4c 02 cc          	mov    DWORD PTR [edx+eax*1-0x34],ecx
100011dd:	3b 0d 40 02 19 10    	cmp    ecx,DWORD PTR ds:0x10190240
100011e3:	7c eb                	jl     0x100011d0
100011e5:	68 70 93 13 10       	push   0x10139370
100011ea:	e8 51 38 0b 00       	call   0x100b4a40
100011ef:	83 c4 04             	add    esp,0x4
100011f2:	8b e5                	mov    esp,ebp
100011f4:	5d                   	pop    ebp
100011f5:	c3                   	ret
100011f6:	c7 05 3c 02 19 10 00 	mov    DWORD PTR ds:0x1019023c,0x0
100011fd:	00 00 00 
10001200:	c7 05 40 02 19 10 01 	mov    DWORD PTR ds:0x10190240,0x1
10001207:	00 00 00 
1000120a:	c7 05 48 02 19 10 01 	mov    DWORD PTR ds:0x10190248,0x1
10001211:	00 00 00 
10001214:	68 70 93 13 10       	push   0x10139370
10001219:	e8 22 38 0b 00       	call   0x100b4a40
1000121e:	83 c4 04             	add    esp,0x4
10001221:	8b e5                	mov    esp,ebp
10001223:	5d                   	pop    ebp
10001224:	c3                   	ret
