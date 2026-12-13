
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007b600 <.text+0x7a600>:
1007b600:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b605:	ba bc c2 1a 10       	mov    edx,0x101ac2bc
1007b60a:	56                   	push   esi
1007b60b:	8b f1                	mov    esi,ecx
1007b60d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
1007b613:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007b616:	89 10                	mov    DWORD PTR [eax],edx
1007b618:	8b 06                	mov    eax,DWORD PTR [esi]
1007b61a:	ff 50 30             	call   DWORD PTR [eax+0x30]
1007b61d:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
1007b623:	c7 86 68 01 00 00 08 	mov    DWORD PTR [esi+0x168],0x8
1007b62a:	00 00 00 
1007b62d:	85 c9                	test   ecx,ecx
1007b62f:	74 10                	je     0x1007b641
1007b631:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b636:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007b63c:	03 c1                	add    eax,ecx
1007b63e:	50                   	push   eax
1007b63f:	eb 05                	jmp    0x1007b646
1007b641:	68 48 bd 1b 10       	push   0x101bbd48
1007b646:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007b649:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007b64f:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1007b655:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007b658:	83 c4 08             	add    esp,0x8
1007b65b:	c7 86 f8 01 00 00 00 	mov    DWORD PTR [esi+0x1f8],0x0
1007b662:	00 00 00 
1007b665:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
1007b66c:	00 
1007b66d:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
1007b674:	f3 0f 2c c0          	cvttss2si eax,xmm0
1007b678:	77 05                	ja     0x1007b67f
1007b67a:	b8 01 00 00 00       	mov    eax,0x1
1007b67f:	8b ce                	mov    ecx,esi
1007b681:	89 86 f4 01 00 00    	mov    DWORD PTR [esi+0x1f4],eax
1007b687:	e8 c4 1a 0a 00       	call   0x1011d150
1007b68c:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
1007b693:	c7 86 58 01 00 00 07 	mov    DWORD PTR [esi+0x158],0x7
1007b69a:	00 00 00 
1007b69d:	c7 86 5c 01 00 00 9a 	mov    DWORD PTR [esi+0x15c],0x29a
1007b6a4:	02 00 00 
1007b6a7:	75 1f                	jne    0x1007b6c8
1007b6a9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
1007b6b0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b6b5:	b9 70 bd 1b 10       	mov    ecx,0x101bbd70
1007b6ba:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1007b6c0:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
1007b6c6:	74 e8                	je     0x1007b6b0
1007b6c8:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
1007b6ce:	85 c0                	test   eax,eax
1007b6d0:	74 06                	je     0x1007b6d8
1007b6d2:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
1007b6d8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007b6db:	b9 48 bd 1b 10       	mov    ecx,0x101bbd48
1007b6e0:	c7 80 60 01 00 00 63 	mov    DWORD PTR [eax+0x160],0x63
1007b6e7:	00 00 00 
1007b6ea:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007b6ef:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1007b6f5:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
1007b6fb:	5e                   	pop    esi
1007b6fc:	c3                   	ret
