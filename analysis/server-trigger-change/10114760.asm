
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10114760 <.text+0x113760>:
10114760:	55                   	push   ebp
10114761:	8b ec                	mov    ebp,esp
10114763:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10114768:	83 ec 10             	sub    esp,0x10
1011476b:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10114771:	56                   	push   esi
10114772:	8b f1                	mov    esi,ecx
10114774:	57                   	push   edi
10114775:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10114778:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1011477b:	03 82 cc 01 00 00    	add    eax,DWORD PTR [edx+0x1cc]
10114781:	50                   	push   eax
10114782:	6a 00                	push   0x0
10114784:	e8 77 3d 00 00       	call   0x10118500
10114789:	8b f8                	mov    edi,eax
1011478b:	83 c4 0c             	add    esp,0xc
1011478e:	85 ff                	test   edi,edi
10114790:	74 39                	je     0x101147cb
10114792:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10114795:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
1011479b:	8b 86 ec 00 00 00    	mov    eax,DWORD PTR [esi+0xec]
101147a1:	8b 89 d4 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d4]
101147a7:	03 8a 98 00 00 00    	add    ecx,DWORD PTR [edx+0x98]
101147ad:	89 4d f4             	mov    DWORD PTR [ebp-0xc],ecx
101147b0:	8d 4d f0             	lea    ecx,[ebp-0x10]
101147b3:	03 82 98 00 00 00    	add    eax,DWORD PTR [edx+0x98]
101147b9:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
101147bc:	8b 07                	mov    eax,DWORD PTR [edi]
101147be:	51                   	push   ecx
101147bf:	8b cf                	mov    ecx,edi
101147c1:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
101147c8:	ff 50 34             	call   DWORD PTR [eax+0x34]
101147cb:	5f                   	pop    edi
101147cc:	5e                   	pop    esi
101147cd:	8b e5                	mov    esp,ebp
101147cf:	5d                   	pop    ebp
101147d0:	c2 10 00             	ret    0x10
