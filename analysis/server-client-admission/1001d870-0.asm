
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001d870 <.text+0x1c870>:
1001d870:	55                   	push   ebp
1001d871:	8b ec                	mov    ebp,esp
1001d873:	81 ec 04 02 00 00    	sub    esp,0x204
1001d879:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1001d87e:	33 c5                	xor    eax,ebp
1001d880:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1001d883:	53                   	push   ebx
1001d884:	8b 5d 0c             	mov    ebx,DWORD PTR [ebp+0xc]
1001d887:	57                   	push   edi
1001d888:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1001d88b:	83 7f 7c 00          	cmp    DWORD PTR [edi+0x7c],0x0
1001d88f:	0f 84 dc 01 00 00    	je     0x1001da71
1001d895:	8b 8f 54 02 00 00    	mov    ecx,DWORD PTR [edi+0x254]
1001d89b:	85 c9                	test   ecx,ecx
1001d89d:	0f 84 ab 01 00 00    	je     0x1001da4e
1001d8a3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001d8a8:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1001d8ae:	80 3c 01 00          	cmp    BYTE PTR [ecx+eax*1],0x0
1001d8b2:	0f 84 96 01 00 00    	je     0x1001da4e
1001d8b8:	68 c4 8d 1a 10       	push   0x101a8dc4
1001d8bd:	53                   	push   ebx
1001d8be:	ff 15 f4 30 22 10    	call   DWORD PTR ds:0x102230f4
1001d8c4:	50                   	push   eax
1001d8c5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001d8ca:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1001d8d0:	03 87 54 02 00 00    	add    eax,DWORD PTR [edi+0x254]
1001d8d6:	50                   	push   eax
1001d8d7:	e8 c4 d2 fe ff       	call   0x1000aba0
1001d8dc:	83 c4 10             	add    esp,0x10
1001d8df:	85 c0                	test   eax,eax
1001d8e1:	0f 85 67 01 00 00    	jne    0x1001da4e
1001d8e7:	68 c4 8d 1a 10       	push   0x101a8dc4
1001d8ec:	53                   	push   ebx
1001d8ed:	ff 15 f4 30 22 10    	call   DWORD PTR ds:0x102230f4
1001d8f3:	68 ff 00 00 00       	push   0xff
1001d8f8:	50                   	push   eax
1001d8f9:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
1001d8ff:	50                   	push   eax
1001d900:	e8 fb 1d 15 00       	call   0x1016f700
1001d905:	83 c4 14             	add    esp,0x14
1001d908:	c6 45 fb 00          	mov    BYTE PTR [ebp-0x5],0x0
1001d90c:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
1001d912:	8a 08                	mov    cl,BYTE PTR [eax]
1001d914:	84 c9                	test   cl,cl
1001d916:	74 0d                	je     0x1001d925
1001d918:	80 f9 25             	cmp    cl,0x25
1001d91b:	75 03                	jne    0x1001d920
1001d91d:	c6 00 20             	mov    BYTE PTR [eax],0x20
1001d920:	83 c0 01             	add    eax,0x1
1001d923:	75 ed                	jne    0x1001d912
1001d925:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
1001d92b:	50                   	push   eax
1001d92c:	68 c4 8d 1a 10       	push   0x101a8dc4
1001d931:	53                   	push   ebx
1001d932:	57                   	push   edi
1001d933:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1001d939:	83 c4 04             	add    esp,0x4
1001d93c:	50                   	push   eax
1001d93d:	ff 15 fc 30 22 10    	call   DWORD PTR ds:0x102230fc
1001d943:	68 c4 8d 1a 10       	push   0x101a8dc4
1001d948:	53                   	push   ebx
1001d949:	ff 15 f4 30 22 10    	call   DWORD PTR ds:0x102230f4
1001d94f:	50                   	push   eax
1001d950:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001d955:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1001d95b:	03 87 54 02 00 00    	add    eax,DWORD PTR [edi+0x254]
1001d961:	50                   	push   eax
1001d962:	8d 85 fc fd ff ff    	lea    eax,[ebp-0x204]
1001d968:	68 cc 8d 1a 10       	push   0x101a8dcc
1001d96d:	50                   	push   eax
1001d96e:	e8 ed 17 00 00       	call   0x1001f160
1001d973:	6a 00                	push   0x0
1001d975:	6a 00                	push   0x0
1001d977:	ff 35 18 65 22 10    	push   DWORD PTR ds:0x10226518
1001d97d:	6a 02                	push   0x2
1001d97f:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1001d985:	57                   	push   edi
1001d986:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1001d98c:	50                   	push   eax
1001d98d:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1001d993:	83 c4 40             	add    esp,0x40
1001d996:	8d 85 fc fd ff ff    	lea    eax,[ebp-0x204]
1001d99c:	50                   	push   eax
1001d99d:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1001d9a3:	83 c4 04             	add    esp,0x4
1001d9a6:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1001d9ac:	83 3d e8 2e 22 10 00 	cmp    DWORD PTR ds:0x10222ee8,0x0
1001d9b3:	68 c4 8d 1a 10       	push   0x101a8dc4
1001d9b8:	53                   	push   ebx
1001d9b9:	74 49                	je     0x1001da04
1001d9bb:	ff 15 f4 30 22 10    	call   DWORD PTR ds:0x102230f4
1001d9c1:	83 c4 08             	add    esp,0x8
1001d9c4:	50                   	push   eax
1001d9c5:	68 cc 84 1a 10       	push   0x101a84cc
1001d9ca:	53                   	push   ebx
1001d9cb:	ff 15 f4 30 22 10    	call   DWORD PTR ds:0x102230f4
1001d9d1:	83 c4 08             	add    esp,0x8
1001d9d4:	50                   	push   eax
1001d9d5:	57                   	push   edi
1001d9d6:	ff 15 84 31 22 10    	call   DWORD PTR ds:0x10223184
1001d9dc:	83 c4 04             	add    esp,0x4
1001d9df:	50                   	push   eax
1001d9e0:	57                   	push   edi
1001d9e1:	ff 15 0c 31 22 10    	call   DWORD PTR ds:0x1022310c
1001d9e7:	83 c4 04             	add    esp,0x4
1001d9ea:	50                   	push   eax
1001d9eb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001d9f0:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1001d9f6:	03 87 54 02 00 00    	add    eax,DWORD PTR [edi+0x254]
1001d9fc:	50                   	push   eax
1001d9fd:	68 e8 8d 1a 10       	push   0x101a8de8
1001da02:	eb 42                	jmp    0x1001da46
1001da04:	ff 15 f4 30 22 10    	call   DWORD PTR ds:0x102230f4
1001da0a:	83 c4 08             	add    esp,0x8
1001da0d:	50                   	push   eax
1001da0e:	57                   	push   edi
1001da0f:	ff 15 0c 31 22 10    	call   DWORD PTR ds:0x1022310c
1001da15:	83 c4 04             	add    esp,0x4
1001da18:	50                   	push   eax
1001da19:	57                   	push   edi
1001da1a:	ff 15 84 31 22 10    	call   DWORD PTR ds:0x10223184
1001da20:	83 c4 04             	add    esp,0x4
1001da23:	50                   	push   eax
1001da24:	57                   	push   edi
1001da25:	ff 15 0c 31 22 10    	call   DWORD PTR ds:0x1022310c
1001da2b:	83 c4 04             	add    esp,0x4
1001da2e:	50                   	push   eax
1001da2f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001da34:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1001da3a:	03 87 54 02 00 00    	add    eax,DWORD PTR [edi+0x254]
1001da40:	50                   	push   eax
1001da41:	68 10 8e 1a 10       	push   0x101a8e10
1001da46:	e8 b5 b7 0f 00       	call   0x10119200
1001da4b:	83 c4 18             	add    esp,0x18
1001da4e:	a1 e4 2e 22 10       	mov    eax,ds:0x10222ee4
1001da53:	56                   	push   esi
1001da54:	53                   	push   ebx
1001da55:	8b 30                	mov    esi,DWORD PTR [eax]
1001da57:	8d 87 80 00 00 00    	lea    eax,[edi+0x80]
1001da5d:	50                   	push   eax
1001da5e:	e8 7d 4b ff ff       	call   0x100125e0
1001da63:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1001da69:	83 c4 04             	add    esp,0x4
1001da6c:	50                   	push   eax
1001da6d:	ff 56 6c             	call   DWORD PTR [esi+0x6c]
1001da70:	5e                   	pop    esi
1001da71:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1001da74:	5f                   	pop    edi
1001da75:	33 cd                	xor    ecx,ebp
1001da77:	5b                   	pop    ebx
1001da78:	e8 36 01 12 00       	call   0x1013dbb3
1001da7d:	8b e5                	mov    esp,ebp
1001da7f:	5d                   	pop    ebp
1001da80:	c3                   	ret
