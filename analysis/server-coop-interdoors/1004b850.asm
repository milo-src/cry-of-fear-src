
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1004b850 <.text+0x4a850>:
1004b850:	55                   	push   ebp
1004b851:	8b ec                	mov    ebp,esp
1004b853:	51                   	push   ecx
1004b854:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1004b857:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
1004b85d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004b862:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1004b868:	51                   	push   ecx
1004b869:	6a 00                	push   0x0
1004b86b:	e8 20 cd 0c 00       	call   0x10118590
1004b870:	83 c4 08             	add    esp,0x8
1004b873:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1004b876:	85 c0                	test   eax,eax
1004b878:	0f 84 7c 01 00 00    	je     0x1004b9fa
1004b87e:	56                   	push   esi
1004b87f:	51                   	push   ecx
1004b880:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1004b883:	83 c1 08             	add    ecx,0x8
1004b886:	c7 04 24 00 00 80 44 	mov    DWORD PTR [esp],0x44800000
1004b88d:	51                   	push   ecx
1004b88e:	6a 00                	push   0x0
1004b890:	e8 1b ce 0c 00       	call   0x101186b0
1004b895:	8b f0                	mov    esi,eax
1004b897:	83 c4 0c             	add    esp,0xc
1004b89a:	85 f6                	test   esi,esi
1004b89c:	0f 84 57 01 00 00    	je     0x1004b9f9
1004b8a2:	53                   	push   ebx
1004b8a3:	57                   	push   edi
1004b8a4:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004b8a7:	8b 39                	mov    edi,DWORD PTR [ecx]
1004b8a9:	85 ff                	test   edi,edi
1004b8ab:	0f 84 21 01 00 00    	je     0x1004b9d2
1004b8b1:	8b 89 0c 02 00 00    	mov    ecx,DWORD PTR [ecx+0x20c]
1004b8b7:	ba f0 0d 1b 10       	mov    edx,0x101b0df0
1004b8bc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004b8c1:	8b 98 98 00 00 00    	mov    ebx,DWORD PTR [eax+0x98]
1004b8c7:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
1004b8cd:	f7 d9                	neg    ecx
1004b8cf:	1b c9                	sbb    ecx,ecx
1004b8d1:	23 c8                	and    ecx,eax
1004b8d3:	8b 01                	mov    eax,DWORD PTR [ecx]
1004b8d5:	03 c3                	add    eax,ebx
1004b8d7:	8a 08                	mov    cl,BYTE PTR [eax]
1004b8d9:	3a 0a                	cmp    cl,BYTE PTR [edx]
1004b8db:	75 1a                	jne    0x1004b8f7
1004b8dd:	84 c9                	test   cl,cl
1004b8df:	74 12                	je     0x1004b8f3
1004b8e1:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1004b8e4:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1004b8e7:	75 0e                	jne    0x1004b8f7
1004b8e9:	83 c0 02             	add    eax,0x2
1004b8ec:	83 c2 02             	add    edx,0x2
1004b8ef:	84 c9                	test   cl,cl
1004b8f1:	75 e4                	jne    0x1004b8d7
1004b8f3:	33 c0                	xor    eax,eax
1004b8f5:	eb 05                	jmp    0x1004b8fc
1004b8f7:	1b c0                	sbb    eax,eax
1004b8f9:	83 c8 01             	or     eax,0x1
1004b8fc:	85 c0                	test   eax,eax
1004b8fe:	0f 84 ce 00 00 00    	je     0x1004b9d2
1004b904:	8d 04 1f             	lea    eax,[edi+ebx*1]
1004b907:	68 d8 60 1a 10       	push   0x101a60d8
1004b90c:	50                   	push   eax
1004b90d:	e8 de 3c 0f 00       	call   0x1013f5f0
1004b912:	83 c4 08             	add    esp,0x8
1004b915:	85 c0                	test   eax,eax
1004b917:	0f 84 b5 00 00 00    	je     0x1004b9d2
1004b91d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004b920:	ba e4 60 1a 10       	mov    edx,0x101a60e4
1004b925:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
1004b92b:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
1004b931:	f7 d9                	neg    ecx
1004b933:	1b c9                	sbb    ecx,ecx
1004b935:	23 c8                	and    ecx,eax
1004b937:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004b93c:	8b 09                	mov    ecx,DWORD PTR [ecx]
1004b93e:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1004b944:	8a 01                	mov    al,BYTE PTR [ecx]
1004b946:	3a 02                	cmp    al,BYTE PTR [edx]
1004b948:	75 1a                	jne    0x1004b964
1004b94a:	84 c0                	test   al,al
1004b94c:	74 12                	je     0x1004b960
1004b94e:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
1004b951:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
1004b954:	75 0e                	jne    0x1004b964
1004b956:	83 c1 02             	add    ecx,0x2
1004b959:	83 c2 02             	add    edx,0x2
1004b95c:	84 c0                	test   al,al
1004b95e:	75 e4                	jne    0x1004b944
1004b960:	33 c0                	xor    eax,eax
1004b962:	eb 05                	jmp    0x1004b969
1004b964:	1b c0                	sbb    eax,eax
1004b966:	83 c8 01             	or     eax,0x1
1004b969:	85 c0                	test   eax,eax
1004b96b:	74 65                	je     0x1004b9d2
1004b96d:	8b 06                	mov    eax,DWORD PTR [esi]
1004b96f:	8b ce                	mov    ecx,esi
1004b971:	ff 90 bc 00 00 00    	call   DWORD PTR [eax+0xbc]
1004b977:	85 c0                	test   eax,eax
1004b979:	74 57                	je     0x1004b9d2
1004b97b:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1004b97e:	8b 01                	mov    eax,DWORD PTR [ecx]
1004b980:	ff 50 78             	call   DWORD PTR [eax+0x78]
1004b983:	8b d0                	mov    edx,eax
1004b985:	85 d2                	test   edx,edx
1004b987:	74 49                	je     0x1004b9d2
1004b989:	f3 0f 10 82 e4 01 00 	movss  xmm0,DWORD PTR [edx+0x1e4]
1004b990:	00 
1004b991:	8d 8a e4 01 00 00    	lea    ecx,[edx+0x1e4]
1004b997:	0f 2e 05 34 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f34
1004b99e:	9f                   	lahf
1004b99f:	f6 c4 44             	test   ah,0x44
1004b9a2:	7a 24                	jp     0x1004b9c8
1004b9a4:	f3 0f 10 41 04       	movss  xmm0,DWORD PTR [ecx+0x4]
1004b9a9:	0f 2e 05 38 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f38
1004b9b0:	9f                   	lahf
1004b9b1:	f6 c4 44             	test   ah,0x44
1004b9b4:	7a 12                	jp     0x1004b9c8
1004b9b6:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
1004b9bb:	0f 2e 05 3c 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f3c
1004b9c2:	9f                   	lahf
1004b9c3:	f6 c4 44             	test   ah,0x44
1004b9c6:	7b 0a                	jnp    0x1004b9d2
1004b9c8:	51                   	push   ecx
1004b9c9:	52                   	push   edx
1004b9ca:	e8 11 e6 0c 00       	call   0x10119fe0
1004b9cf:	83 c4 08             	add    esp,0x8
1004b9d2:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1004b9d5:	51                   	push   ecx
1004b9d6:	c7 04 24 00 00 80 44 	mov    DWORD PTR [esp],0x44800000
1004b9dd:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1004b9e0:	83 c0 08             	add    eax,0x8
1004b9e3:	50                   	push   eax
1004b9e4:	56                   	push   esi
1004b9e5:	e8 c6 cc 0c 00       	call   0x101186b0
1004b9ea:	8b f0                	mov    esi,eax
1004b9ec:	83 c4 0c             	add    esp,0xc
1004b9ef:	85 f6                	test   esi,esi
1004b9f1:	0f 85 ad fe ff ff    	jne    0x1004b8a4
1004b9f7:	5f                   	pop    edi
1004b9f8:	5b                   	pop    ebx
1004b9f9:	5e                   	pop    esi
1004b9fa:	8b e5                	mov    esp,ebp
1004b9fc:	5d                   	pop    ebp
1004b9fd:	c3                   	ret
