
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010bb40 <.text+0x10ab40>:
1010bb40:	55                   	push   ebp
1010bb41:	8b ec                	mov    ebp,esp
1010bb43:	81 ec 8c 00 00 00    	sub    esp,0x8c
1010bb49:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1010bb4e:	33 c5                	xor    eax,ebp
1010bb50:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1010bb53:	53                   	push   ebx
1010bb54:	8b d9                	mov    ebx,ecx
1010bb56:	0f 57 c0             	xorps  xmm0,xmm0
1010bb59:	56                   	push   esi
1010bb5a:	57                   	push   edi
1010bb5b:	6a 08                	push   0x8
1010bb5d:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1010bb60:	0f 11 85 7c ff ff ff 	movups XMMWORD PTR [ebp-0x84],xmm0
1010bb67:	0f 11 45 8c          	movups XMMWORD PTR [ebp-0x74],xmm0
1010bb6b:	8d 81 e8 00 00 00    	lea    eax,[ecx+0xe8]
1010bb71:	50                   	push   eax
1010bb72:	8d 81 dc 00 00 00    	lea    eax,[ecx+0xdc]
1010bb78:	50                   	push   eax
1010bb79:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1010bb7f:	6a 20                	push   0x20
1010bb81:	50                   	push   eax
1010bb82:	0f 11 45 9c          	movups XMMWORD PTR [ebp-0x64],xmm0
1010bb86:	0f 11 45 ac          	movups XMMWORD PTR [ebp-0x54],xmm0
1010bb8a:	0f 11 45 bc          	movups XMMWORD PTR [ebp-0x44],xmm0
1010bb8e:	0f 11 45 cc          	movups XMMWORD PTR [ebp-0x34],xmm0
1010bb92:	0f 11 45 dc          	movups XMMWORD PTR [ebp-0x24],xmm0
1010bb96:	0f 11 45 ec          	movups XMMWORD PTR [ebp-0x14],xmm0
1010bb9a:	e8 f1 c7 00 00       	call   0x10118390
1010bb9f:	83 c4 14             	add    esp,0x14
1010bba2:	8b f0                	mov    esi,eax
1010bba4:	89 b5 78 ff ff ff    	mov    DWORD PTR [ebp-0x88],esi
1010bbaa:	e8 51 e8 ff ff       	call   0x1010a400
1010bbaf:	33 ff                	xor    edi,edi
1010bbb1:	89 85 74 ff ff ff    	mov    DWORD PTR [ebp-0x8c],eax
1010bbb7:	85 f6                	test   esi,esi
1010bbb9:	74 2b                	je     0x1010bbe6
1010bbbb:	33 f6                	xor    esi,esi
1010bbbd:	39 b5 78 ff ff ff    	cmp    DWORD PTR [ebp-0x88],esi
1010bbc3:	7e 21                	jle    0x1010bbe6
1010bbc5:	8b 84 b5 7c ff ff ff 	mov    eax,DWORD PTR [ebp+esi*4-0x84]
1010bbcc:	85 c0                	test   eax,eax
1010bbce:	74 0d                	je     0x1010bbdd
1010bbd0:	50                   	push   eax
1010bbd1:	8b cb                	mov    ecx,ebx
1010bbd3:	e8 a8 c1 f0 ff       	call   0x10017d80
1010bbd8:	85 c0                	test   eax,eax
1010bbda:	74 01                	je     0x1010bbdd
1010bbdc:	47                   	inc    edi
1010bbdd:	46                   	inc    esi
1010bbde:	3b b5 78 ff ff ff    	cmp    esi,DWORD PTR [ebp-0x88]
1010bbe4:	7c df                	jl     0x1010bbc5
1010bbe6:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1010bbe9:	3b bd 74 ff ff ff    	cmp    edi,DWORD PTR [ebp-0x8c]
1010bbef:	7c 15                	jl     0x1010bc06
1010bbf1:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1010bbf8:	74 1f                	je     0x1010bc19
1010bbfa:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
1010bc01:	00 00 00 
1010bc04:	eb 13                	jmp    0x1010bc19
1010bc06:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
1010bc0d:	74 0a                	je     0x1010bc19
1010bc0f:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
1010bc16:	00 00 00 
1010bc19:	8b 03                	mov    eax,DWORD PTR [ebx]
1010bc1b:	51                   	push   ecx
1010bc1c:	8b cb                	mov    ecx,ebx
1010bc1e:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1010bc25:	ff 50 08             	call   DWORD PTR [eax+0x8]
1010bc28:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010bc2b:	5f                   	pop    edi
1010bc2c:	5e                   	pop    esi
1010bc2d:	33 cd                	xor    ecx,ebp
1010bc2f:	5b                   	pop    ebx
1010bc30:	e8 7e 1f 03 00       	call   0x1013dbb3
1010bc35:	8b e5                	mov    esp,ebp
1010bc37:	5d                   	pop    ebp
1010bc38:	c3                   	ret
