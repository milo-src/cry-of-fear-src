
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a58f0 <.text+0xa48f0>:
100a58f0:	57                   	push   edi
100a58f1:	8b f9                	mov    edi,ecx
100a58f3:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100a58f6:	83 b9 4c 02 00 00 01 	cmp    DWORD PTR [ecx+0x24c],0x1
100a58fd:	0f 84 f8 00 00 00    	je     0x100a59fb
100a5903:	83 b9 cc 01 00 00 00 	cmp    DWORD PTR [ecx+0x1cc],0x0
100a590a:	0f 84 eb 00 00 00    	je     0x100a59fb
100a5910:	83 b9 d8 01 00 00 00 	cmp    DWORD PTR [ecx+0x1d8],0x0
100a5917:	0f 84 de 00 00 00    	je     0x100a59fb
100a591d:	66 c7 87 dc 00 00 00 	mov    WORD PTR [edi+0xdc],0x101
100a5924:	01 01 
100a5926:	8b 81 d8 01 00 00    	mov    eax,DWORD PTR [ecx+0x1d8]
100a592c:	89 87 e0 00 00 00    	mov    DWORD PTR [edi+0xe0],eax
100a5932:	8b 81 cc 01 00 00    	mov    eax,DWORD PTR [ecx+0x1cc]
100a5938:	89 87 e4 00 00 00    	mov    DWORD PTR [edi+0xe4],eax
100a593e:	8b 81 48 02 00 00    	mov    eax,DWORD PTR [ecx+0x248]
100a5944:	89 87 e8 00 00 00    	mov    DWORD PTR [edi+0xe8],eax
100a594a:	c7 87 ec 00 00 00 00 	mov    DWORD PTR [edi+0xec],0x0
100a5951:	00 00 00 
100a5954:	c7 81 4c 02 00 00 01 	mov    DWORD PTR [ecx+0x24c],0x1
100a595b:	00 00 00 
100a595e:	8b 07                	mov    eax,DWORD PTR [edi]
100a5960:	56                   	push   esi
100a5961:	51                   	push   ecx
100a5962:	8b cf                	mov    ecx,edi
100a5964:	c7 47 78 d0 03 0a 10 	mov    DWORD PTR [edi+0x78],0x100a03d0
100a596b:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100a5972:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a5975:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a597a:	be 01 00 00 00       	mov    esi,0x1
100a597f:	c7 05 14 2f 22 10 01 	mov    DWORD PTR ds:0x10222f14,0x1
100a5986:	00 00 00 
100a5989:	39 b0 90 00 00 00    	cmp    DWORD PTR [eax+0x90],esi
100a598f:	7c 69                	jl     0x100a59fa
100a5991:	56                   	push   esi
100a5992:	e8 e9 3c 07 00       	call   0x10119680
100a5997:	83 c4 04             	add    esp,0x4
100a599a:	85 c0                	test   eax,eax
100a599c:	74 4e                	je     0x100a59ec
100a599e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a59a1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a59a7:	6a 00                	push   0x0
100a59a9:	ff 35 a4 66 22 10    	push   DWORD PTR ds:0x102266a4
100a59af:	6a 01                	push   0x1
100a59b1:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a59b7:	6a 01                	push   0x1
100a59b9:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a59bf:	6a 00                	push   0x0
100a59c1:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a59c7:	6a 00                	push   0x0
100a59c9:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a59cf:	6a 00                	push   0x0
100a59d1:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a59d7:	ff b7 e8 00 00 00    	push   DWORD PTR [edi+0xe8]
100a59dd:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100a59e3:	83 c4 24             	add    esp,0x24
100a59e6:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a59ec:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a59f1:	46                   	inc    esi
100a59f2:	3b b0 90 00 00 00    	cmp    esi,DWORD PTR [eax+0x90]
100a59f8:	7e 97                	jle    0x100a5991
100a59fa:	5e                   	pop    esi
100a59fb:	5f                   	pop    edi
100a59fc:	c2 10 00             	ret    0x10
