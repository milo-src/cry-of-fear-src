
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e87d0 <.text+0xe77d0>:
100e87d0:	55                   	push   ebp
100e87d1:	8b ec                	mov    ebp,esp
100e87d3:	83 ec 68             	sub    esp,0x68
100e87d6:	53                   	push   ebx
100e87d7:	56                   	push   esi
100e87d8:	57                   	push   edi
100e87d9:	6a 0a                	push   0xa
100e87db:	6a 01                	push   0x1
100e87dd:	8b f1                	mov    esi,ecx
100e87df:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e87e5:	83 c4 08             	add    esp,0x8
100e87e8:	83 f8 07             	cmp    eax,0x7
100e87eb:	7f 07                	jg     0x100e87f4
100e87ed:	8b ce                	mov    ecx,esi
100e87ef:	e8 bc d5 00 00       	call   0x100f5db0
100e87f4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e87f7:	83 c0 74             	add    eax,0x74
100e87fa:	50                   	push   eax
100e87fb:	e8 20 0b 03 00       	call   0x10119320
100e8800:	8b 06                	mov    eax,DWORD PTR [esi]
100e8802:	8d 4d f4             	lea    ecx,[ebp-0xc]
100e8805:	83 c4 04             	add    esp,0x4
100e8808:	51                   	push   ecx
100e8809:	8b ce                	mov    ecx,esi
100e880b:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
100e8811:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e8816:	f3 0f 10 05 28 97 1a 	movss  xmm0,DWORD PTR ds:0x101a9728
100e881d:	10 
100e881e:	f3 0f 10 65 f4       	movss  xmm4,DWORD PTR [ebp-0xc]
100e8823:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
100e8828:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
100e882d:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
100e8832:	8d 45 98             	lea    eax,[ebp-0x68]
100e8835:	f3 0f 59 c8          	mulss  xmm1,xmm0
100e8839:	50                   	push   eax
100e883a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e883d:	f3 0f 59 d0          	mulss  xmm2,xmm0
100e8841:	f3 0f 59 d8          	mulss  xmm3,xmm0
100e8845:	f3 0f 58 e1          	addss  xmm4,xmm1
100e8849:	f3 0f 10 4d f8       	movss  xmm1,DWORD PTR [ebp-0x8]
100e884e:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100e8853:	f3 0f 58 ca          	addss  xmm1,xmm2
100e8857:	f3 0f 58 c3          	addss  xmm0,xmm3
100e885b:	f3 0f 11 65 e8       	movss  DWORD PTR [ebp-0x18],xmm4
100e8860:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
100e8865:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
100e886a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e8870:	8d 45 e8             	lea    eax,[ebp-0x18]
100e8873:	6a 00                	push   0x0
100e8875:	50                   	push   eax
100e8876:	8d 45 f4             	lea    eax,[ebp-0xc]
100e8879:	50                   	push   eax
100e887a:	e8 81 1f 03 00       	call   0x1011a800
100e887f:	83 c4 08             	add    esp,0x8
100e8882:	8b ce                	mov    ecx,esi
100e8884:	c7 44 24 08 00 00 00 	mov    DWORD PTR [esp+0x8],0x0
100e888b:	00 
100e888c:	c7 44 24 04 00 00 a0 	mov    DWORD PTR [esp+0x4],0xc0a00000
100e8893:	c0 
100e8894:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100e889b:	e8 10 09 01 00       	call   0x100f91b0
100e88a0:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e88a5:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e88ac:	10 
100e88ad:	0f 2f c1             	comiss xmm0,xmm1
100e88b0:	0f 82 c3 00 00 00    	jb     0x100e8979
100e88b6:	8d 45 98             	lea    eax,[ebp-0x68]
100e88b9:	50                   	push   eax
100e88ba:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e88bd:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e88c3:	8d 45 e8             	lea    eax,[ebp-0x18]
100e88c6:	6a 03                	push   0x3
100e88c8:	6a 00                	push   0x0
100e88ca:	50                   	push   eax
100e88cb:	8d 45 f4             	lea    eax,[ebp-0xc]
100e88ce:	50                   	push   eax
100e88cf:	e8 0c 1f 03 00       	call   0x1011a7e0
100e88d4:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100e88db:	10 
100e88dc:	83 c4 18             	add    esp,0x18
100e88df:	0f 2f 45 a8          	comiss xmm0,DWORD PTR [ebp-0x58]
100e88e3:	0f 86 50 02 00 00    	jbe    0x100e8b39
100e88e9:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e88ec:	85 c0                	test   eax,eax
100e88ee:	75 0e                	jne    0x100e88fe
100e88f0:	50                   	push   eax
100e88f1:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e88f7:	83 c4 04             	add    esp,0x4
100e88fa:	85 c0                	test   eax,eax
100e88fc:	74 13                	je     0x100e8911
100e88fe:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
100e8901:	85 c9                	test   ecx,ecx
100e8903:	74 0c                	je     0x100e8911
100e8905:	8b 01                	mov    eax,DWORD PTR [ecx]
100e8907:	ff 90 c0 00 00 00    	call   DWORD PTR [eax+0xc0]
100e890d:	85 c0                	test   eax,eax
100e890f:	74 4b                	je     0x100e895c
100e8911:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e8914:	8b ce                	mov    ecx,esi
100e8916:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100e891c:	50                   	push   eax
100e891d:	8d 45 dc             	lea    eax,[ebp-0x24]
100e8920:	c7 45 dc 00 00 80 41 	mov    DWORD PTR [ebp-0x24],0x41800000
100e8927:	50                   	push   eax
100e8928:	8d 45 d0             	lea    eax,[ebp-0x30]
100e892b:	c7 45 e0 00 00 80 41 	mov    DWORD PTR [ebp-0x20],0x41800000
100e8932:	50                   	push   eax
100e8933:	8d 45 98             	lea    eax,[ebp-0x68]
100e8936:	c7 45 e4 00 00 90 41 	mov    DWORD PTR [ebp-0x1c],0x41900000
100e893d:	50                   	push   eax
100e893e:	8d 45 f4             	lea    eax,[ebp-0xc]
100e8941:	c7 45 d0 00 00 80 c1 	mov    DWORD PTR [ebp-0x30],0xc1800000
100e8948:	50                   	push   eax
100e8949:	c7 45 d4 00 00 80 c1 	mov    DWORD PTR [ebp-0x2c],0xc1800000
100e8950:	c7 45 d8 00 00 90 c1 	mov    DWORD PTR [ebp-0x28],0xc1900000
100e8957:	e8 c4 6e ff ff       	call   0x100df820
100e895c:	f3 0f 7e 45 ac       	movq   xmm0,QWORD PTR [ebp-0x54]
100e8961:	8b 45 b4             	mov    eax,DWORD PTR [ebp-0x4c]
100e8964:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e896b:	10 
100e896c:	66 0f d6 45 e8       	movq   QWORD PTR [ebp-0x18],xmm0
100e8971:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e8976:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
100e8979:	0f 2f c8             	comiss xmm1,xmm0
100e897c:	0f 86 b7 01 00 00    	jbe    0x100e8b39
100e8982:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e8985:	85 c0                	test   eax,eax
100e8987:	75 12                	jne    0x100e899b
100e8989:	50                   	push   eax
100e898a:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e8990:	83 c4 04             	add    esp,0x4
100e8993:	85 c0                	test   eax,eax
100e8995:	0f 84 1e 01 00 00    	je     0x100e8ab9
100e899b:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
100e899e:	85 ff                	test   edi,edi
100e89a0:	0f 84 13 01 00 00    	je     0x100e8ab9
100e89a6:	e8 c5 36 03 00       	call   0x1011c070
100e89ab:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100e89b1:	8d 45 98             	lea    eax,[ebp-0x68]
100e89b4:	68 00 10 00 04       	push   0x4001000
100e89b9:	50                   	push   eax
100e89ba:	83 ec 0c             	sub    esp,0xc
100e89bd:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
100e89c0:	8b cc                	mov    ecx,esp
100e89c2:	51                   	push   ecx
100e89c3:	89 01                	mov    DWORD PTR [ecx],eax
100e89c5:	8b 42 2c             	mov    eax,DWORD PTR [edx+0x2c]
100e89c8:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100e89cb:	8b 42 30             	mov    eax,DWORD PTR [edx+0x30]
100e89ce:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100e89d1:	8b cf                	mov    ecx,edi
100e89d3:	f3 0f 10 05 3c 68 22 	movss  xmm0,DWORD PTR ds:0x1022683c
100e89da:	10 
100e89db:	8b 07                	mov    eax,DWORD PTR [edi]
100e89dd:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100e89e2:	ff 76 04             	push   DWORD PTR [esi+0x4]
100e89e5:	ff 50 60             	call   DWORD PTR [eax+0x60]
100e89e8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e89eb:	50                   	push   eax
100e89ec:	50                   	push   eax
100e89ed:	e8 fe 2e 03 00       	call   0x1011b8f0
100e89f2:	8b 07                	mov    eax,DWORD PTR [edi]
100e89f4:	83 c4 08             	add    esp,0x8
100e89f7:	8b cf                	mov    ecx,edi
100e89f9:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e89fc:	85 c0                	test   eax,eax
100e89fe:	0f 84 b5 00 00 00    	je     0x100e8ab9
100e8a04:	8b 07                	mov    eax,DWORD PTR [edi]
100e8a06:	8b cf                	mov    ecx,edi
100e8a08:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e8a0b:	83 f8 01             	cmp    eax,0x1
100e8a0e:	0f 84 a5 00 00 00    	je     0x100e8ab9
100e8a14:	6a 01                	push   0x1
100e8a16:	6a 00                	push   0x0
100e8a18:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e8a1e:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100e8a21:	83 c4 08             	add    esp,0x8
100e8a24:	83 f8 01             	cmp    eax,0x1
100e8a27:	b9 54 ba 1b 10       	mov    ecx,0x101bba54
100e8a2c:	bb 84 ba 1b 10       	mov    ebx,0x101bba84
100e8a31:	0f 45 cb             	cmovne ecx,ebx
100e8a34:	6a 64                	push   0x64
100e8a36:	6a 00                	push   0x0
100e8a38:	83 ec 08             	sub    esp,0x8
100e8a3b:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e8a42:	3f 
100e8a43:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e8a4a:	8b 82 0c 02 00 00    	mov    eax,DWORD PTR [edx+0x20c]
100e8a50:	51                   	push   ecx
100e8a51:	6a 01                	push   0x1
100e8a53:	50                   	push   eax
100e8a54:	e8 97 3f 01 00       	call   0x100fc9f0
100e8a59:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e8a5c:	83 c4 0c             	add    esp,0xc
100e8a5f:	83 c0 08             	add    eax,0x8
100e8a62:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e8a69:	40 
100e8a6a:	c7 44 24 08 cd cc cc 	mov    DWORD PTR [esp+0x8],0x3dcccccd
100e8a71:	3d 
100e8a72:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e8a79:	3e 
100e8a7a:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e8a81:	50                   	push   eax
100e8a82:	e8 59 13 03 00       	call   0x10119de0
100e8a87:	8b 07                	mov    eax,DWORD PTR [edi]
100e8a89:	83 c4 14             	add    esp,0x14
100e8a8c:	8b cf                	mov    ecx,edi
100e8a8e:	ff 50 70             	call   DWORD PTR [eax+0x70]
100e8a91:	3d f7 00 00 00       	cmp    eax,0xf7
100e8a96:	0f 85 9d 00 00 00    	jne    0x100e8b39
100e8a9c:	8b 86 08 1f 00 00    	mov    eax,DWORD PTR [esi+0x1f08]
100e8aa2:	83 f8 0a             	cmp    eax,0xa
100e8aa5:	0f 8d 8e 00 00 00    	jge    0x100e8b39
100e8aab:	40                   	inc    eax
100e8aac:	89 86 08 1f 00 00    	mov    DWORD PTR [esi+0x1f08],eax
100e8ab2:	5f                   	pop    edi
100e8ab3:	5e                   	pop    esi
100e8ab4:	5b                   	pop    ebx
100e8ab5:	8b e5                	mov    esp,ebp
100e8ab7:	5d                   	pop    ebp
100e8ab8:	c3                   	ret
100e8ab9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e8abc:	83 ec 10             	sub    esp,0x10
100e8abf:	83 c0 08             	add    eax,0x8
100e8ac2:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e8ac9:	40 
100e8aca:	c7 44 24 08 9a 99 19 	mov    DWORD PTR [esp+0x8],0x3e19999a
100e8ad1:	3e 
100e8ad2:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e8ad9:	3e 
100e8ada:	c7 04 24 00 00 40 40 	mov    DWORD PTR [esp],0x40400000
100e8ae1:	50                   	push   eax
100e8ae2:	e8 f9 12 03 00       	call   0x10119de0
100e8ae7:	8d 45 98             	lea    eax,[ebp-0x68]
100e8aea:	6a 05                	push   0x5
100e8aec:	50                   	push   eax
100e8aed:	e8 ce 35 03 00       	call   0x1011c0c0
100e8af2:	6a 01                	push   0x1
100e8af4:	6a 00                	push   0x0
100e8af6:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e8afc:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100e8aff:	83 c4 24             	add    esp,0x24
100e8b02:	6a 64                	push   0x64
100e8b04:	6a 00                	push   0x0
100e8b06:	83 ec 08             	sub    esp,0x8
100e8b09:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e8b10:	3f 
100e8b11:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e8b18:	83 f8 01             	cmp    eax,0x1
100e8b1b:	75 07                	jne    0x100e8b24
100e8b1d:	68 08 ed 1a 10       	push   0x101aed08
100e8b22:	eb 05                	jmp    0x100e8b29
100e8b24:	68 38 ed 1a 10       	push   0x101aed38
100e8b29:	6a 01                	push   0x1
100e8b2b:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100e8b31:	e8 ba 3e 01 00       	call   0x100fc9f0
100e8b36:	83 c4 1c             	add    esp,0x1c
100e8b39:	5f                   	pop    edi
100e8b3a:	5e                   	pop    esi
100e8b3b:	5b                   	pop    ebx
100e8b3c:	8b e5                	mov    esp,ebp
100e8b3e:	5d                   	pop    ebp
100e8b3f:	c3                   	ret
