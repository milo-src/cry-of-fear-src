
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fe830 <.text+0xfd830>:
100fe830:	56                   	push   esi
100fe831:	8b f1                	mov    esi,ecx
100fe833:	57                   	push   edi
100fe834:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100fe837:	8b 82 a4 01 00 00    	mov    eax,DWORD PTR [edx+0x1a4]
100fe83d:	a8 01                	test   al,0x1
100fe83f:	74 0c                	je     0x100fe84d
100fe841:	c7 86 dc 00 00 00 00 	mov    DWORD PTR [esi+0xdc],0x0
100fe848:	00 00 00 
100fe84b:	eb 2e                	jmp    0x100fe87b
100fe84d:	a8 02                	test   al,0x2
100fe84f:	74 0c                	je     0x100fe85d
100fe851:	c7 86 dc 00 00 00 00 	mov    DWORD PTR [esi+0xdc],0x40000000
100fe858:	00 00 40 
100fe85b:	eb 1e                	jmp    0x100fe87b
100fe85d:	a8 04                	test   al,0x4
100fe85f:	75 10                	jne    0x100fe871
100fe861:	a8 08                	test   al,0x8
100fe863:	74 0c                	je     0x100fe871
100fe865:	c7 86 dc 00 00 00 cd 	mov    DWORD PTR [esi+0xdc],0x3f4ccccd
100fe86c:	cc 4c 3f 
100fe86f:	eb 0a                	jmp    0x100fe87b
100fe871:	c7 86 dc 00 00 00 00 	mov    DWORD PTR [esi+0xdc],0x3fa00000
100fe878:	00 a0 3f 
100fe87b:	8b 82 d8 01 00 00    	mov    eax,DWORD PTR [edx+0x1d8]
100fe881:	8b 3d 88 31 22 10    	mov    edi,DWORD PTR ds:0x10223188
100fe887:	85 c0                	test   eax,eax
100fe889:	74 74                	je     0x100fe8ff
100fe88b:	8b 8f 98 00 00 00    	mov    ecx,DWORD PTR [edi+0x98]
100fe891:	03 c8                	add    ecx,eax
100fe893:	53                   	push   ebx
100fe894:	8d 59 01             	lea    ebx,[ecx+0x1]
100fe897:	8a 01                	mov    al,BYTE PTR [ecx]
100fe899:	41                   	inc    ecx
100fe89a:	84 c0                	test   al,al
100fe89c:	75 f9                	jne    0x100fe897
100fe89e:	2b cb                	sub    ecx,ebx
100fe8a0:	5b                   	pop    ebx
100fe8a1:	83 f9 01             	cmp    ecx,0x1
100fe8a4:	72 59                	jb     0x100fe8ff
100fe8a6:	c7 82 0c 01 00 00 00 	mov    DWORD PTR [edx+0x10c],0x0
100fe8ad:	00 00 00 
100fe8b0:	8b ce                	mov    ecx,esi
100fe8b2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100fe8b5:	c7 80 08 01 00 00 00 	mov    DWORD PTR [eax+0x108],0x0
100fe8bc:	00 00 00 
100fe8bf:	c7 46 78 70 d8 0f 10 	mov    DWORD PTR [esi+0x78],0x100fd870
100fe8c6:	e8 05 92 f1 ff       	call   0x10017ad0
100fe8cb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100fe8ce:	8b ce                	mov    ecx,esi
100fe8d0:	c7 86 80 00 00 00 b0 	mov    DWORD PTR [esi+0x80],0x100ff9b0
100fe8d7:	f9 0f 10 
100fe8da:	c7 86 44 01 00 00 00 	mov    DWORD PTR [esi+0x144],0x0
100fe8e1:	00 00 00 
100fe8e4:	5f                   	pop    edi
100fe8e5:	8b 80 a4 01 00 00    	mov    eax,DWORD PTR [eax+0x1a4]
100fe8eb:	c1 e8 05             	shr    eax,0x5
100fe8ee:	f7 d0                	not    eax
100fe8f0:	83 e0 01             	and    eax,0x1
100fe8f3:	89 86 48 01 00 00    	mov    DWORD PTR [esi+0x148],eax
100fe8f9:	8b 06                	mov    eax,DWORD PTR [esi]
100fe8fb:	5e                   	pop    esi
100fe8fc:	ff 60 30             	jmp    DWORD PTR [eax+0x30]
100fe8ff:	f3 0f 10 42 10       	movss  xmm0,DWORD PTR [edx+0x10]
100fe904:	83 ec 18             	sub    esp,0x18
100fe907:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
100fe90d:	0f 5a c0             	cvtps2pd xmm0,xmm0
100fe910:	03 87 98 00 00 00    	add    eax,DWORD PTR [edi+0x98]
100fe916:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
100fe91c:	f3 0f 10 42 0c       	movss  xmm0,DWORD PTR [edx+0xc]
100fe921:	0f 5a c0             	cvtps2pd xmm0,xmm0
100fe924:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
100fe92a:	f3 0f 10 42 08       	movss  xmm0,DWORD PTR [edx+0x8]
100fe92f:	0f 5a c0             	cvtps2pd xmm0,xmm0
100fe932:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
100fe937:	50                   	push   eax
100fe938:	68 28 e6 1d 10       	push   0x101de628
100fe93d:	6a 04                	push   0x4
100fe93f:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100fe945:	8b 06                	mov    eax,DWORD PTR [esi]
100fe947:	83 c4 20             	add    esp,0x20
100fe94a:	8b ce                	mov    ecx,esi
100fe94c:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100fe953:	ff 50 08             	call   DWORD PTR [eax+0x8]
100fe956:	5f                   	pop    edi
100fe957:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
100fe95e:	5e                   	pop    esi
100fe95f:	c3                   	ret
