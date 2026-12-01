
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100424c0 <.text+0x414c0>:
100424c0:	55                   	push   ebp
100424c1:	8b ec                	mov    ebp,esp
100424c3:	56                   	push   esi
100424c4:	8b 75 1c             	mov    esi,DWORD PTR [ebp+0x1c]
100424c7:	57                   	push   edi
100424c8:	8b f9                	mov    edi,ecx
100424ca:	83 7e 34 08          	cmp    DWORD PTR [esi+0x34],0x8
100424ce:	75 1d                	jne    0x100424ed
100424d0:	8d 46 14             	lea    eax,[esi+0x14]
100424d3:	0f 57 c0             	xorps  xmm0,xmm0
100424d6:	50                   	push   eax
100424d7:	f3 0f 11 45 1c       	movss  DWORD PTR [ebp+0x1c],xmm0
100424dc:	e8 af 7d 0d 00       	call   0x1011a290
100424e1:	83 c4 04             	add    esp,0x4
100424e4:	8b cf                	mov    ecx,edi
100424e6:	e8 b5 eb ff ff       	call   0x100410a0
100424eb:	eb 0a                	jmp    0x100424f7
100424ed:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
100424f2:	f3 0f 11 45 1c       	movss  DWORD PTR [ebp+0x1c],xmm0
100424f7:	ff 75 20             	push   DWORD PTR [ebp+0x20]
100424fa:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
100424ff:	56                   	push   esi
10042500:	83 ec 0c             	sub    esp,0xc
10042503:	8b c4                	mov    eax,esp
10042505:	51                   	push   ecx
10042506:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1004250a:	8b cf                	mov    ecx,edi
1004250c:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
10042511:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10042516:	f3 0f 10 45 18       	movss  xmm0,DWORD PTR [ebp+0x18]
1004251b:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10042520:	f3 0f 10 45 1c       	movss  xmm0,DWORD PTR [ebp+0x1c]
10042525:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1004252a:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1004252d:	e8 9e 9f 04 00       	call   0x1008c4d0
10042532:	5f                   	pop    edi
10042533:	5e                   	pop    esi
10042534:	5d                   	pop    ebp
10042535:	c2 1c 00             	ret    0x1c
