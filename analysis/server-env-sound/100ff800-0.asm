
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ff800 <.text+0xfe800>:
100ff800:	55                   	push   ebp
100ff801:	8b ec                	mov    ebp,esp
100ff803:	83 ec 08             	sub    esp,0x8
100ff806:	53                   	push   ebx
100ff807:	56                   	push   esi
100ff808:	57                   	push   edi
100ff809:	8b f9                	mov    edi,ecx
100ff80b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ff80e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ff814:	ff 15 8c 2f 22 10    	call   DWORD PTR ds:0x10222f8c
100ff81a:	8b d8                	mov    ebx,eax
100ff81c:	83 c4 04             	add    esp,0x4
100ff81f:	85 db                	test   ebx,ebx
100ff821:	0f 84 cc 00 00 00    	je     0x100ff8f3
100ff827:	53                   	push   ebx
100ff828:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
100ff82e:	83 c4 04             	add    esp,0x4
100ff831:	85 c0                	test   eax,eax
100ff833:	0f 84 ba 00 00 00    	je     0x100ff8f3
100ff839:	8d 83 80 00 00 00    	lea    eax,[ebx+0x80]
100ff83f:	50                   	push   eax
100ff840:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
100ff843:	e8 98 2d f1 ff       	call   0x100125e0
100ff848:	8b f0                	mov    esi,eax
100ff84a:	83 c4 04             	add    esp,0x4
100ff84d:	8b 86 b8 22 00 00    	mov    eax,DWORD PTR [esi+0x22b8]
100ff853:	85 c0                	test   eax,eax
100ff855:	0f 84 ae 00 00 00    	je     0x100ff909
100ff85b:	50                   	push   eax
100ff85c:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
100ff862:	83 c4 04             	add    esp,0x4
100ff865:	85 c0                	test   eax,eax
100ff867:	0f 84 9c 00 00 00    	je     0x100ff909
100ff86d:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100ff870:	8b 86 b8 22 00 00    	mov    eax,DWORD PTR [esi+0x22b8]
100ff876:	3b 81 0c 02 00 00    	cmp    eax,DWORD PTR [ecx+0x20c]
100ff87c:	0f 85 8a 00 00 00    	jne    0x100ff90c
100ff882:	f3 0f 10 86 bc 22 00 	movss  xmm0,DWORD PTR [esi+0x22bc]
100ff889:	00 
100ff88a:	0f 57 c9             	xorps  xmm1,xmm1
100ff88d:	0f 2e c1             	ucomiss xmm0,xmm1
100ff890:	9f                   	lahf
100ff891:	f6 c4 44             	test   ah,0x44
100ff894:	7b 5d                	jnp    0x100ff8f3
100ff896:	f3 0f 10 86 c0 22 00 	movss  xmm0,DWORD PTR [esi+0x22c0]
100ff89d:	00 
100ff89e:	0f 2e c1             	ucomiss xmm0,xmm1
100ff8a1:	9f                   	lahf
100ff8a2:	f6 c4 44             	test   ah,0x44
100ff8a5:	7b 4c                	jnp    0x100ff8f3
100ff8a7:	8d 45 fc             	lea    eax,[ebp-0x4]
100ff8aa:	50                   	push   eax
100ff8ab:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
100ff8ae:	50                   	push   eax
100ff8af:	51                   	push   ecx
100ff8b0:	e8 bb d2 ff ff       	call   0x100fcb70
100ff8b5:	83 c4 0c             	add    esp,0xc
100ff8b8:	85 c0                	test   eax,eax
100ff8ba:	74 23                	je     0x100ff8df
100ff8bc:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100ff8c1:	f3 0f 11 86 c0 22 00 	movss  DWORD PTR [esi+0x22c0],xmm0
100ff8c8:	00 
100ff8c9:	8b 07                	mov    eax,DWORD PTR [edi]
100ff8cb:	51                   	push   ecx
100ff8cc:	8b cf                	mov    ecx,edi
100ff8ce:	c7 04 24 00 00 80 3e 	mov    DWORD PTR [esp],0x3e800000
100ff8d5:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ff8d8:	5f                   	pop    edi
100ff8d9:	5e                   	pop    esi
100ff8da:	5b                   	pop    ebx
100ff8db:	8b e5                	mov    esp,ebp
100ff8dd:	5d                   	pop    ebp
100ff8de:	c3                   	ret
100ff8df:	c7 86 c0 22 00 00 00 	mov    DWORD PTR [esi+0x22c0],0x0
100ff8e6:	00 00 00 
100ff8e9:	c7 86 bc 22 00 00 00 	mov    DWORD PTR [esi+0x22bc],0x0
100ff8f0:	00 00 00 
100ff8f3:	8b 07                	mov    eax,DWORD PTR [edi]
100ff8f5:	51                   	push   ecx
100ff8f6:	8b cf                	mov    ecx,edi
100ff8f8:	c7 04 24 00 00 40 3f 	mov    DWORD PTR [esp],0x3f400000
100ff8ff:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ff902:	5f                   	pop    edi
100ff903:	5e                   	pop    esi
100ff904:	5b                   	pop    ebx
100ff905:	8b e5                	mov    esp,ebp
100ff907:	5d                   	pop    ebp
100ff908:	c3                   	ret
100ff909:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100ff90c:	8d 45 fc             	lea    eax,[ebp-0x4]
100ff90f:	50                   	push   eax
100ff910:	8d 83 80 00 00 00    	lea    eax,[ebx+0x80]
100ff916:	50                   	push   eax
100ff917:	51                   	push   ecx
100ff918:	e8 53 d2 ff ff       	call   0x100fcb70
100ff91d:	83 c4 0c             	add    esp,0xc
100ff920:	85 c0                	test   eax,eax
100ff922:	74 68                	je     0x100ff98c
100ff924:	f3 0f 10 86 c0 22 00 	movss  xmm0,DWORD PTR [esi+0x22c0]
100ff92b:	00 
100ff92c:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
100ff931:	0f 2f c1             	comiss xmm0,xmm1
100ff934:	77 0d                	ja     0x100ff943
100ff936:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
100ff93d:	9f                   	lahf
100ff93e:	f6 c4 44             	test   ah,0x44
100ff941:	7a 49                	jp     0x100ff98c
100ff943:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ff946:	53                   	push   ebx
100ff947:	6a 00                	push   0x0
100ff949:	6a 25                	push   0x25
100ff94b:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100ff951:	89 86 b8 22 00 00    	mov    DWORD PTR [esi+0x22b8],eax
100ff957:	8b 87 e0 00 00 00    	mov    eax,DWORD PTR [edi+0xe0]
100ff95d:	6a 01                	push   0x1
100ff95f:	89 86 bc 22 00 00    	mov    DWORD PTR [esi+0x22bc],eax
100ff965:	f3 0f 11 8e c0 22 00 	movss  DWORD PTR [esi+0x22c0],xmm1
100ff96c:	00 
100ff96d:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100ff973:	f3 0f 2c 87 e0 00 00 	cvttss2si eax,DWORD PTR [edi+0xe0]
100ff97a:	00 
100ff97b:	98                   	cwde
100ff97c:	50                   	push   eax
100ff97d:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100ff983:	83 c4 14             	add    esp,0x14
100ff986:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100ff98c:	8b 07                	mov    eax,DWORD PTR [edi]
100ff98e:	51                   	push   ecx
100ff98f:	8b cf                	mov    ecx,edi
100ff991:	c7 04 24 00 00 80 3e 	mov    DWORD PTR [esp],0x3e800000
100ff998:	ff 50 08             	call   DWORD PTR [eax+0x8]
100ff99b:	5f                   	pop    edi
100ff99c:	5e                   	pop    esi
100ff99d:	5b                   	pop    ebx
100ff99e:	8b e5                	mov    esp,ebp
100ff9a0:	5d                   	pop    ebp
100ff9a1:	c3                   	ret
