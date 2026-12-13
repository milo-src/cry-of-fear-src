
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10068210 <.text+0x67210>:
10068210:	56                   	push   esi
10068211:	8b f1                	mov    esi,ecx
10068213:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
1006821a:	74 4b                	je     0x10068267
1006821c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10068222:	6a 01                	push   0x1
10068224:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10068227:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
1006822e:	00 00 00 
10068231:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10068237:	8b 01                	mov    eax,DWORD PTR [ecx]
10068239:	ff 71 04             	push   DWORD PTR [ecx+0x4]
1006823c:	ff 50 6c             	call   DWORD PTR [eax+0x6c]
1006823f:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10068245:	6a 01                	push   0x1
10068247:	51                   	push   ecx
10068248:	83 ec 0c             	sub    esp,0xc
1006824b:	8b 01                	mov    eax,DWORD PTR [ecx]
1006824d:	54                   	push   esp
1006824e:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
10068254:	6a 01                	push   0x1
10068256:	6a 00                	push   0x0
10068258:	68 48 76 1b 10       	push   0x101b7648
1006825d:	e8 de e7 0a 00       	call   0x10116a40
10068262:	83 c4 20             	add    esp,0x20
10068265:	5e                   	pop    esi
10068266:	c3                   	ret
10068267:	8b 06                	mov    eax,DWORD PTR [esi]
10068269:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
1006826f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10068274:	8b ce                	mov    ecx,esi
10068276:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006827a:	8b 06                	mov    eax,DWORD PTR [esi]
1006827c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006827f:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
10068286:	10 
10068287:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1006828b:	f3 0f 11 86 b0 01 00 	movss  DWORD PTR [esi+0x1b0],xmm0
10068292:	00 
10068293:	5e                   	pop    esi
10068294:	ff a0 7c 01 00 00    	jmp    DWORD PTR [eax+0x17c]
