
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10098750 <.text+0x97750>:
10098750:	55                   	push   ebp
10098751:	8b ec                	mov    ebp,esp
10098753:	56                   	push   esi
10098754:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10098757:	57                   	push   edi
10098758:	8b f9                	mov    edi,ecx
1009875a:	85 f6                	test   esi,esi
1009875c:	0f 84 cd 00 00 00    	je     0x1009882f
10098762:	8b 06                	mov    eax,DWORD PTR [esi]
10098764:	8b ce                	mov    ecx,esi
10098766:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1009876c:	85 c0                	test   eax,eax
1009876e:	74 61                	je     0x100987d1
10098770:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10098773:	ba a0 61 1c 10       	mov    edx,0x101c61a0
10098778:	8b 88 d0 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d0]
1009877e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10098783:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10098789:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
10098790:	8a 01                	mov    al,BYTE PTR [ecx]
10098792:	3a 02                	cmp    al,BYTE PTR [edx]
10098794:	75 1a                	jne    0x100987b0
10098796:	84 c0                	test   al,al
10098798:	74 12                	je     0x100987ac
1009879a:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
1009879d:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100987a0:	75 0e                	jne    0x100987b0
100987a2:	83 c1 02             	add    ecx,0x2
100987a5:	83 c2 02             	add    edx,0x2
100987a8:	84 c0                	test   al,al
100987aa:	75 e4                	jne    0x10098790
100987ac:	33 c0                	xor    eax,eax
100987ae:	eb 05                	jmp    0x100987b5
100987b0:	1b c0                	sbb    eax,eax
100987b2:	83 c8 01             	or     eax,0x1
100987b5:	85 c0                	test   eax,eax
100987b7:	75 18                	jne    0x100987d1
100987b9:	ff 76 04             	push   DWORD PTR [esi+0x4]
100987bc:	e8 1f 9e f7 ff       	call   0x100125e0
100987c1:	83 c4 04             	add    esp,0x4
100987c4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100987c7:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x0
100987ce:	00 00 00 
100987d1:	8b 8f f0 00 00 00    	mov    ecx,DWORD PTR [edi+0xf0]
100987d7:	85 c9                	test   ecx,ecx
100987d9:	74 28                	je     0x10098803
100987db:	66 0f 6e 87 f8 00 00 	movd   xmm0,DWORD PTR [edi+0xf8]
100987e2:	00 
100987e3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100987e8:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100987eb:	51                   	push   ecx
100987ec:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100987f2:	03 c1                	add    eax,ecx
100987f4:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100987f9:	50                   	push   eax
100987fa:	ff 15 34 30 22 10    	call   DWORD PTR ds:0x10223034
10098800:	83 c4 08             	add    esp,0x8
10098803:	8b 8f e8 00 00 00    	mov    ecx,DWORD PTR [edi+0xe8]
10098809:	85 c9                	test   ecx,ecx
1009880b:	74 22                	je     0x1009882f
1009880d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10098812:	51                   	push   ecx
10098813:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1009881a:	6a 03                	push   0x3
1009881c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10098822:	56                   	push   esi
10098823:	03 c1                	add    eax,ecx
10098825:	56                   	push   esi
10098826:	50                   	push   eax
10098827:	e8 c4 97 06 00       	call   0x10101ff0
1009882c:	83 c4 14             	add    esp,0x14
1009882f:	5f                   	pop    edi
10098830:	5e                   	pop    esi
10098831:	5d                   	pop    ebp
10098832:	c2 04 00             	ret    0x4
