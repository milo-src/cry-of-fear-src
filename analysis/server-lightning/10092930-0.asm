
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10092930 <.text+0x91930>:
10092930:	55                   	push   ebp
10092931:	8b ec                	mov    ebp,esp
10092933:	51                   	push   ecx
10092934:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10092939:	53                   	push   ebx
1009293a:	56                   	push   esi
1009293b:	57                   	push   edi
1009293c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10092942:	8b f9                	mov    edi,ecx
10092944:	03 87 e0 00 00 00    	add    eax,DWORD PTR [edi+0xe0]
1009294a:	50                   	push   eax
1009294b:	6a 00                	push   0x0
1009294d:	e8 3e 5c 08 00       	call   0x10118590
10092952:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10092958:	8b f0                	mov    esi,eax
1009295a:	89 75 fc             	mov    DWORD PTR [ebp-0x4],esi
1009295d:	8b 89 98 00 00 00    	mov    ecx,DWORD PTR [ecx+0x98]
10092963:	03 8f e4 00 00 00    	add    ecx,DWORD PTR [edi+0xe4]
10092969:	51                   	push   ecx
1009296a:	6a 00                	push   0x0
1009296c:	e8 1f 5c 08 00       	call   0x10118590
10092971:	83 c4 10             	add    esp,0x10
10092974:	8b d8                	mov    ebx,eax
10092976:	85 f6                	test   esi,esi
10092978:	0f 84 ee 00 00 00    	je     0x10092a6c
1009297e:	85 db                	test   ebx,ebx
10092980:	0f 84 e6 00 00 00    	je     0x10092a6c
10092986:	56                   	push   esi
10092987:	e8 04 28 00 00       	call   0x10095190
1009298c:	53                   	push   ebx
1009298d:	8b f0                	mov    esi,eax
1009298f:	e8 fc 27 00 00       	call   0x10095190
10092994:	83 c4 08             	add    esp,0x8
10092997:	85 f6                	test   esi,esi
10092999:	75 67                	jne    0x10092a02
1009299b:	85 c0                	test   eax,eax
1009299d:	74 07                	je     0x100929a6
1009299f:	8b d3                	mov    edx,ebx
100929a1:	8b 5d fc             	mov    ebx,DWORD PTR [ebp-0x4]
100929a4:	eb 63                	jmp    0x10092a09
100929a6:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100929a9:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
100929ac:	8b 81 4c 01 00 00    	mov    eax,DWORD PTR [ecx+0x14c]
100929b2:	25 f0 00 00 00       	and    eax,0xf0
100929b7:	83 c8 02             	or     eax,0x2
100929ba:	89 81 4c 01 00 00    	mov    DWORD PTR [ecx+0x14c],eax
100929c0:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
100929c3:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100929c9:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100929cf:	83 c4 04             	add    esp,0x4
100929d2:	8b cf                	mov    ecx,edi
100929d4:	50                   	push   eax
100929d5:	e8 e6 95 00 00       	call   0x1009bfc0
100929da:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100929dd:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100929e3:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100929e9:	83 c4 04             	add    esp,0x4
100929ec:	8b cf                	mov    ecx,edi
100929ee:	50                   	push   eax
100929ef:	e8 8c 94 00 00       	call   0x1009be80
100929f4:	8b cf                	mov    ecx,edi
100929f6:	e8 e5 76 00 00       	call   0x1009a0e0
100929fb:	5f                   	pop    edi
100929fc:	5e                   	pop    esi
100929fd:	5b                   	pop    ebx
100929fe:	8b e5                	mov    esp,ebp
10092a00:	5d                   	pop    ebp
10092a01:	c3                   	ret
10092a02:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
10092a05:	85 c0                	test   eax,eax
10092a07:	75 1d                	jne    0x10092a26
10092a09:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10092a0c:	be 01 00 00 00       	mov    esi,0x1
10092a11:	8b 81 4c 01 00 00    	mov    eax,DWORD PTR [ecx+0x14c]
10092a17:	25 f0 00 00 00       	and    eax,0xf0
10092a1c:	0b c6                	or     eax,esi
10092a1e:	89 81 4c 01 00 00    	mov    DWORD PTR [ecx+0x14c],eax
10092a24:	eb 0f                	jmp    0x10092a35
10092a26:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10092a29:	33 f6                	xor    esi,esi
10092a2b:	81 a0 4c 01 00 00 f0 	and    DWORD PTR [eax+0x14c],0xf0
10092a32:	00 00 00 
10092a35:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
10092a38:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10092a3b:	f3 0f 7e 40 08       	movq   xmm0,QWORD PTR [eax+0x8]
10092a40:	66 0f d6 41 08       	movq   QWORD PTR [ecx+0x8],xmm0
10092a45:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
10092a48:	89 41 10             	mov    DWORD PTR [ecx+0x10],eax
10092a4b:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10092a4e:	85 f6                	test   esi,esi
10092a50:	75 8b                	jne    0x100929dd
10092a52:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10092a55:	f3 0f 7e 40 08       	movq   xmm0,QWORD PTR [eax+0x8]
10092a5a:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
10092a5f:	8b 40 10             	mov    eax,DWORD PTR [eax+0x10]
10092a62:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
10092a65:	8b cf                	mov    ecx,edi
10092a67:	e8 74 76 00 00       	call   0x1009a0e0
10092a6c:	5f                   	pop    edi
10092a6d:	5e                   	pop    esi
10092a6e:	5b                   	pop    ebx
10092a6f:	8b e5                	mov    esp,ebp
10092a71:	5d                   	pop    ebp
10092a72:	c3                   	ret
