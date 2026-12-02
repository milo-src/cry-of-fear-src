
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10028980 <.text+0x27980>:
10028980:	55                   	push   ebp
10028981:	8b ec                	mov    ebp,esp
10028983:	53                   	push   ebx
10028984:	56                   	push   esi
10028985:	57                   	push   edi
10028986:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10028989:	8b d9                	mov    ebx,ecx
1002898b:	ba fc c0 1a 10       	mov    edx,0x101ac0fc
10028990:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
10028993:	8b c6                	mov    eax,esi
10028995:	8a 08                	mov    cl,BYTE PTR [eax]
10028997:	3a 0a                	cmp    cl,BYTE PTR [edx]
10028999:	75 1a                	jne    0x100289b5
1002899b:	84 c9                	test   cl,cl
1002899d:	74 12                	je     0x100289b1
1002899f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100289a2:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
100289a5:	75 0e                	jne    0x100289b5
100289a7:	83 c0 02             	add    eax,0x2
100289aa:	83 c2 02             	add    edx,0x2
100289ad:	84 c9                	test   cl,cl
100289af:	75 e4                	jne    0x10028995
100289b1:	33 c0                	xor    eax,eax
100289b3:	eb 05                	jmp    0x100289ba
100289b5:	1b c0                	sbb    eax,eax
100289b7:	83 c8 01             	or     eax,0x1
100289ba:	85 c0                	test   eax,eax
100289bc:	75 23                	jne    0x100289e1
100289be:	ff 77 08             	push   DWORD PTR [edi+0x8]
100289c1:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100289c7:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100289ca:	83 c4 04             	add    esp,0x4
100289cd:	89 81 ec 01 00 00    	mov    DWORD PTR [ecx+0x1ec],eax
100289d3:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100289da:	5f                   	pop    edi
100289db:	5e                   	pop    esi
100289dc:	5b                   	pop    ebx
100289dd:	5d                   	pop    ebp
100289de:	c2 04 00             	ret    0x4
100289e1:	b9 a0 52 1a 10       	mov    ecx,0x101a52a0
100289e6:	8b c6                	mov    eax,esi
100289e8:	8a 10                	mov    dl,BYTE PTR [eax]
100289ea:	3a 11                	cmp    dl,BYTE PTR [ecx]
100289ec:	75 1a                	jne    0x10028a08
100289ee:	84 d2                	test   dl,dl
100289f0:	74 12                	je     0x10028a04
100289f2:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100289f5:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100289f8:	75 0e                	jne    0x10028a08
100289fa:	83 c0 02             	add    eax,0x2
100289fd:	83 c1 02             	add    ecx,0x2
10028a00:	84 d2                	test   dl,dl
10028a02:	75 e4                	jne    0x100289e8
10028a04:	33 c0                	xor    eax,eax
10028a06:	eb 05                	jmp    0x10028a0d
10028a08:	1b c0                	sbb    eax,eax
10028a0a:	83 c8 01             	or     eax,0x1
10028a0d:	85 c0                	test   eax,eax
10028a0f:	75 20                	jne    0x10028a31
10028a11:	ff 77 08             	push   DWORD PTR [edi+0x8]
10028a14:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10028a1a:	83 c4 04             	add    esp,0x4
10028a1d:	89 83 7c 01 00 00    	mov    DWORD PTR [ebx+0x17c],eax
10028a23:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10028a2a:	5f                   	pop    edi
10028a2b:	5e                   	pop    esi
10028a2c:	5b                   	pop    ebx
10028a2d:	5d                   	pop    ebp
10028a2e:	c2 04 00             	ret    0x4
10028a31:	b8 08 c1 1a 10       	mov    eax,0x101ac108
10028a36:	8a 0e                	mov    cl,BYTE PTR [esi]
10028a38:	3a 08                	cmp    cl,BYTE PTR [eax]
10028a3a:	75 1a                	jne    0x10028a56
10028a3c:	84 c9                	test   cl,cl
10028a3e:	74 12                	je     0x10028a52
10028a40:	8a 4e 01             	mov    cl,BYTE PTR [esi+0x1]
10028a43:	3a 48 01             	cmp    cl,BYTE PTR [eax+0x1]
10028a46:	75 0e                	jne    0x10028a56
10028a48:	83 c6 02             	add    esi,0x2
10028a4b:	83 c0 02             	add    eax,0x2
10028a4e:	84 c9                	test   cl,cl
10028a50:	75 e4                	jne    0x10028a36
10028a52:	33 c0                	xor    eax,eax
10028a54:	eb 05                	jmp    0x10028a5b
10028a56:	1b c0                	sbb    eax,eax
10028a58:	83 c8 01             	or     eax,0x1
10028a5b:	85 c0                	test   eax,eax
10028a5d:	75 28                	jne    0x10028a87
10028a5f:	ff 77 08             	push   DWORD PTR [edi+0x8]
10028a62:	e8 f7 2a 14 00       	call   0x1016b55e
10028a67:	83 c4 04             	add    esp,0x4
10028a6a:	66 0f 6e c0          	movd   xmm0,eax
10028a6e:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10028a71:	f3 0f 11 83 84 01 00 	movss  DWORD PTR [ebx+0x184],xmm0
10028a78:	00 
10028a79:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10028a80:	5f                   	pop    edi
10028a81:	5e                   	pop    esi
10028a82:	5b                   	pop    ebx
10028a83:	5d                   	pop    ebp
10028a84:	c2 04 00             	ret    0x4
10028a87:	57                   	push   edi
10028a88:	8b cb                	mov    ecx,ebx
10028a8a:	e8 f1 99 0d 00       	call   0x10102480
10028a8f:	5f                   	pop    edi
10028a90:	5e                   	pop    esi
10028a91:	5b                   	pop    ebx
10028a92:	5d                   	pop    ebp
10028a93:	c2 04 00             	ret    0x4
