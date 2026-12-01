
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001b8a4 <.text+0x1a8a4>:
1001b8a4:	68 b0 8b 1a 10       	push   0x101a8bb0
1001b8a9:	57                   	push   edi
1001b8aa:	e8 f1 f2 fe ff       	call   0x1000aba0
1001b8af:	83 c4 08             	add    esp,0x8
1001b8b2:	85 c0                	test   eax,eax
1001b8b4:	0f 84 9e 00 00 00    	je     0x1001b958
1001b8ba:	53                   	push   ebx
1001b8bb:	e8 20 6d ff ff       	call   0x100125e0
1001b8c0:	8b f0                	mov    esi,eax
1001b8c2:	83 c4 04             	add    esp,0x4
1001b8c5:	85 f6                	test   esi,esi
1001b8c7:	0f 84 73 13 00 00    	je     0x1001cc40
1001b8cd:	8d 8e 78 03 00 00    	lea    ecx,[esi+0x378]
1001b8d3:	e8 a8 be ff ff       	call   0x10017780
1001b8d8:	85 c0                	test   eax,eax
1001b8da:	0f 84 60 13 00 00    	je     0x1001cc40
1001b8e0:	6a 01                	push   0x1
1001b8e2:	ff 15 94 30 22 10    	call   DWORD PTR ds:0x10223094
1001b8e8:	50                   	push   eax
1001b8e9:	e8 70 fc 14 00       	call   0x1016b55e
1001b8ee:	83 c4 08             	add    esp,0x8
1001b8f1:	83 f8 05             	cmp    eax,0x5
1001b8f4:	75 31                	jne    0x1001b927
1001b8f6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001b8f9:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
1001b8ff:	50                   	push   eax
1001b900:	50                   	push   eax
1001b901:	e8 7a b8 0f 00       	call   0x10117180
1001b906:	83 c4 08             	add    esp,0x8
1001b909:	8d 8e 78 03 00 00    	lea    ecx,[esi+0x378]
1001b90f:	6a 00                	push   0x0
1001b911:	e8 2a be ff ff       	call   0x10017740
1001b916:	5f                   	pop    edi
1001b917:	5e                   	pop    esi
1001b918:	5b                   	pop    ebx
1001b919:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1001b91c:	33 cd                	xor    ecx,ebp
1001b91e:	e8 90 22 12 00       	call   0x1013dbb3
1001b923:	8b e5                	mov    esp,ebp
1001b925:	5d                   	pop    ebp
1001b926:	c3                   	ret
1001b927:	56                   	push   esi
1001b928:	50                   	push   eax
1001b929:	8d 8e 78 03 00 00    	lea    ecx,[esi+0x378]
1001b92f:	e8 6c be ff ff       	call   0x100177a0
1001b934:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1001b937:	50                   	push   eax
1001b938:	e8 63 ce ff ff       	call   0x100187a0
1001b93d:	83 c4 04             	add    esp,0x4
1001b940:	8b c8                	mov    ecx,eax
1001b942:	e8 19 7b 04 00       	call   0x10063460
1001b947:	5f                   	pop    edi
1001b948:	5e                   	pop    esi
1001b949:	5b                   	pop    ebx
1001b94a:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1001b94d:	33 cd                	xor    ecx,ebp
1001b94f:	e8 5f 22 12 00       	call   0x1013dbb3
1001b954:	8b e5                	mov    esp,ebp
1001b956:	5d                   	pop    ebp
1001b957:	c3                   	ret
