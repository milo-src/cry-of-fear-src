
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10092610 <.text+0x91610>:
10092610:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10092615:	56                   	push   esi
10092616:	8b f1                	mov    esi,ecx
10092618:	51                   	push   ecx
10092619:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1009261d:	f3 0f 5c 86 dc 00 00 	subss  xmm0,DWORD PTR [esi+0xdc]
10092624:	00 
10092625:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10092628:	f3 0f 59 82 3c 01 00 	mulss  xmm0,DWORD PTR [edx+0x13c]
1009262f:	00 
10092630:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10092635:	e8 56 ff ff ff       	call   0x10092590
1009263a:	8b 06                	mov    eax,DWORD PTR [esi]
1009263c:	51                   	push   ecx
1009263d:	8b ce                	mov    ecx,esi
1009263f:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10092646:	ff 50 08             	call   DWORD PTR [eax+0x8]
10092649:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009264e:	8b 00                	mov    eax,DWORD PTR [eax]
10092650:	89 86 dc 00 00 00    	mov    DWORD PTR [esi+0xdc],eax
10092656:	5e                   	pop    esi
10092657:	c3                   	ret
