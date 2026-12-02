
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10001310 <.text+0x310>:
10001310:	55                   	push   ebp
10001311:	8b ec                	mov    ebp,esp
10001313:	53                   	push   ebx
10001314:	56                   	push   esi
10001315:	57                   	push   edi
10001316:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10001319:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1000131f:	8b d8                	mov    ebx,eax
10001321:	83 c4 04             	add    esp,0x4
10001324:	8d 73 ff             	lea    esi,[ebx-0x1]
10001327:	c1 fe 05             	sar    esi,0x5
1000132a:	8d 53 ff             	lea    edx,[ebx-0x1]
1000132d:	83 e2 1f             	and    edx,0x1f
10001330:	8d 3c 9d bc 0b 22 10 	lea    edi,[ebx*4+0x10220bbc]
10001337:	8b 0c b5 b8 0a 22 10 	mov    ecx,DWORD PTR [esi*4+0x10220ab8]
1000133e:	0f ab d1             	bts    ecx,edx
10001341:	89 0c b5 b8 0a 22 10 	mov    DWORD PTR [esi*4+0x10220ab8],ecx
10001348:	33 f6                	xor    esi,esi
1000134a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
10001350:	8b c6                	mov    eax,esi
10001352:	8b ce                	mov    ecx,esi
10001354:	c1 e8 05             	shr    eax,0x5
10001357:	83 e1 1f             	and    ecx,0x1f
1000135a:	8d 14 87             	lea    edx,[edi+eax*4]
1000135d:	46                   	inc    esi
1000135e:	8b 02                	mov    eax,DWORD PTR [edx]
10001360:	0f b3 c8             	btr    eax,ecx
10001363:	89 02                	mov    DWORD PTR [edx],eax
10001365:	83 fe 20             	cmp    esi,0x20
10001368:	7c e6                	jl     0x10001350
1000136a:	33 c0                	xor    eax,eax
1000136c:	8d 3c 9d 3c 0b 22 10 	lea    edi,[ebx*4+0x10220b3c]
10001373:	8b c8                	mov    ecx,eax
10001375:	8b d0                	mov    edx,eax
10001377:	c1 e9 05             	shr    ecx,0x5
1000137a:	83 e2 1f             	and    edx,0x1f
1000137d:	8d 34 8f             	lea    esi,[edi+ecx*4]
10001380:	40                   	inc    eax
10001381:	8b 0e                	mov    ecx,DWORD PTR [esi]
10001383:	0f b3 d1             	btr    ecx,edx
10001386:	89 0e                	mov    DWORD PTR [esi],ecx
10001388:	83 f8 20             	cmp    eax,0x20
1000138b:	7c e6                	jl     0x10001373
1000138d:	5f                   	pop    edi
1000138e:	5e                   	pop    esi
1000138f:	5b                   	pop    ebx
10001390:	5d                   	pop    ebp
10001391:	c2 04 00             	ret    0x4
