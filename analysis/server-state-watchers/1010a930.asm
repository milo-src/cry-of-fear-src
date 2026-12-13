
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010a930 <.text+0x109930>:
1010a930:	55                   	push   ebp
1010a931:	8b ec                	mov    ebp,esp
1010a933:	83 ec 08             	sub    esp,0x8
1010a936:	53                   	push   ebx
1010a937:	56                   	push   esi
1010a938:	57                   	push   edi
1010a939:	8b f9                	mov    edi,ecx
1010a93b:	33 d2                	xor    edx,edx
1010a93d:	33 db                	xor    ebx,ebx
1010a93f:	89 55 fc             	mov    DWORD PTR [ebp-0x4],edx
1010a942:	39 97 84 01 00 00    	cmp    DWORD PTR [edi+0x184],edx
1010a948:	0f 8e e5 00 00 00    	jle    0x1010aa33
1010a94e:	8d 8f 88 01 00 00    	lea    ecx,[edi+0x188]
1010a954:	89 4d f8             	mov    DWORD PTR [ebp-0x8],ecx
1010a957:	66 0f 1f 84 00 00 00 	nop    WORD PTR [eax+eax*1+0x0]
1010a95e:	00 00 
1010a960:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010a965:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1010a968:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1010a96e:	03 01                	add    eax,DWORD PTR [ecx]
1010a970:	50                   	push   eax
1010a971:	6a 00                	push   0x0
1010a973:	e8 88 db 00 00       	call   0x10118500
1010a978:	8b c8                	mov    ecx,eax
1010a97a:	83 c4 0c             	add    esp,0xc
1010a97d:	85 c9                	test   ecx,ecx
1010a97f:	0f 84 95 00 00 00    	je     0x1010aa1a
1010a985:	8b 01                	mov    eax,DWORD PTR [ecx]
1010a987:	33 f6                	xor    esi,esi
1010a989:	ff 50 5c             	call   DWORD PTR [eax+0x5c]
1010a98c:	83 f8 04             	cmp    eax,0x4
1010a98f:	77 18                	ja     0x1010a9a9
1010a991:	ff 24 85 7c aa 10 10 	jmp    DWORD PTR [eax*4+0x1010aa7c]
1010a998:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010a99b:	8b b0 a4 01 00 00    	mov    esi,DWORD PTR [eax+0x1a4]
1010a9a1:	c1 ee 03             	shr    esi,0x3
1010a9a4:	f7 d6                	not    esi
1010a9a6:	83 e6 01             	and    esi,0x1
1010a9a9:	8b 87 80 01 00 00    	mov    eax,DWORD PTR [edi+0x180]
1010a9af:	85 f6                	test   esi,esi
1010a9b1:	74 5d                	je     0x1010aa10
1010a9b3:	48                   	dec    eax
1010a9b4:	83 f8 04             	cmp    eax,0x4
1010a9b7:	77 61                	ja     0x1010aa1a
1010a9b9:	ff 24 85 90 aa 10 10 	jmp    DWORD PTR [eax*4+0x1010aa90]
1010a9c0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010a9c3:	8b b0 a4 01 00 00    	mov    esi,DWORD PTR [eax+0x1a4]
1010a9c9:	c1 ee 04             	shr    esi,0x4
1010a9cc:	eb d8                	jmp    0x1010a9a6
1010a9ce:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010a9d1:	8b b0 a4 01 00 00    	mov    esi,DWORD PTR [eax+0x1a4]
1010a9d7:	c1 ee 05             	shr    esi,0x5
1010a9da:	eb ca                	jmp    0x1010a9a6
1010a9dc:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010a9df:	f6 80 a4 01 00 00 80 	test   BYTE PTR [eax+0x1a4],0x80
1010a9e6:	74 c1                	je     0x1010a9a9
1010a9e8:	8b 87 80 01 00 00    	mov    eax,DWORD PTR [edi+0x180]
1010a9ee:	eb c3                	jmp    0x1010a9b3
1010a9f0:	83 7d fc 00          	cmp    DWORD PTR [ebp-0x4],0x0
1010a9f4:	75 78                	jne    0x1010aa6e
1010a9f6:	ba 01 00 00 00       	mov    edx,0x1
1010a9fb:	89 55 fc             	mov    DWORD PTR [ebp-0x4],edx
1010a9fe:	eb 1d                	jmp    0x1010aa1d
1010aa00:	83 7d fc 00          	cmp    DWORD PTR [ebp-0x4],0x0
1010aa04:	75 3f                	jne    0x1010aa45
1010aa06:	ba 01 00 00 00       	mov    edx,0x1
1010aa0b:	89 55 fc             	mov    DWORD PTR [ebp-0x4],edx
1010aa0e:	eb 0d                	jmp    0x1010aa1d
1010aa10:	83 e8 00             	sub    eax,0x0
1010aa13:	74 59                	je     0x1010aa6e
1010aa15:	83 e8 02             	sub    eax,0x2
1010aa18:	74 2b                	je     0x1010aa45
1010aa1a:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
1010aa1d:	8b 4d f8             	mov    ecx,DWORD PTR [ebp-0x8]
1010aa20:	43                   	inc    ebx
1010aa21:	83 c1 04             	add    ecx,0x4
1010aa24:	89 4d f8             	mov    DWORD PTR [ebp-0x8],ecx
1010aa27:	3b 9f 84 01 00 00    	cmp    ebx,DWORD PTR [edi+0x184]
1010aa2d:	0f 8c 2d ff ff ff    	jl     0x1010a960
1010aa33:	8b 87 80 01 00 00    	mov    eax,DWORD PTR [edi+0x180]
1010aa39:	83 f8 05             	cmp    eax,0x5
1010aa3c:	77 30                	ja     0x1010aa6e
1010aa3e:	ff 24 85 a4 aa 10 10 	jmp    DWORD PTR [eax*4+0x1010aaa4]
1010aa45:	5f                   	pop    edi
1010aa46:	5e                   	pop    esi
1010aa47:	b8 01 00 00 00       	mov    eax,0x1
1010aa4c:	5b                   	pop    ebx
1010aa4d:	8b e5                	mov    esp,ebp
1010aa4f:	5d                   	pop    ebp
1010aa50:	c2 04 00             	ret    0x4
1010aa53:	5f                   	pop    edi
1010aa54:	5e                   	pop    esi
1010aa55:	8b c2                	mov    eax,edx
1010aa57:	5b                   	pop    ebx
1010aa58:	8b e5                	mov    esp,ebp
1010aa5a:	5d                   	pop    ebp
1010aa5b:	c2 04 00             	ret    0x4
1010aa5e:	33 c0                	xor    eax,eax
1010aa60:	85 d2                	test   edx,edx
1010aa62:	5f                   	pop    edi
1010aa63:	5e                   	pop    esi
1010aa64:	0f 94 c0             	sete   al
1010aa67:	5b                   	pop    ebx
1010aa68:	8b e5                	mov    esp,ebp
1010aa6a:	5d                   	pop    ebp
1010aa6b:	c2 04 00             	ret    0x4
1010aa6e:	5f                   	pop    edi
1010aa6f:	5e                   	pop    esi
1010aa70:	33 c0                	xor    eax,eax
1010aa72:	5b                   	pop    ebx
1010aa73:	8b e5                	mov    esp,ebp
1010aa75:	5d                   	pop    ebp
1010aa76:	c2 04 00             	ret    0x4
