
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10028c40 <.text+0x27c40>:
10028c40:	55                   	push   ebp
10028c41:	8b ec                	mov    ebp,esp
10028c43:	81 ec 04 01 00 00    	sub    esp,0x104
10028c49:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
10028c4e:	33 c5                	xor    eax,ebp
10028c50:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10028c53:	56                   	push   esi
10028c54:	57                   	push   edi
10028c55:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10028c58:	8b f1                	mov    esi,ecx
10028c5a:	85 ff                	test   edi,edi
10028c5c:	0f 84 13 01 00 00    	je     0x10028d75
10028c62:	8b 07                	mov    eax,DWORD PTR [edi]
10028c64:	8b cf                	mov    ecx,edi
10028c66:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10028c6c:	85 c0                	test   eax,eax
10028c6e:	0f 84 01 01 00 00    	je     0x10028d75
10028c74:	57                   	push   edi
10028c75:	ff b6 7c 01 00 00    	push   DWORD PTR [esi+0x17c]
10028c7b:	e8 e0 03 0f 00       	call   0x10119060
10028c80:	83 c4 08             	add    esp,0x8
10028c83:	85 c0                	test   eax,eax
10028c85:	0f 84 ea 00 00 00    	je     0x10028d75
10028c8b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10028c90:	f3 0f 10 86 80 01 00 	movss  xmm0,DWORD PTR [esi+0x180]
10028c97:	00 
10028c98:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10028c9b:	0f 87 d4 00 00 00    	ja     0x10028d75
10028ca1:	53                   	push   ebx
10028ca2:	ff 77 04             	push   DWORD PTR [edi+0x4]
10028ca5:	e8 36 99 fe ff       	call   0x100125e0
10028caa:	8b d8                	mov    ebx,eax
10028cac:	83 c4 04             	add    esp,0x4
10028caf:	85 db                	test   ebx,ebx
10028cb1:	0f 84 bd 00 00 00    	je     0x10028d74
10028cb7:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10028cba:	f6 81 a4 01 00 00 01 	test   BYTE PTR [ecx+0x1a4],0x1
10028cc1:	74 35                	je     0x10028cf8
10028cc3:	8b 83 40 20 00 00    	mov    eax,DWORD PTR [ebx+0x2040]
10028cc9:	3d 0f 27 00 00       	cmp    eax,0x270f
10028cce:	74 47                	je     0x10028d17
10028cd0:	50                   	push   eax
10028cd1:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
10028cd7:	68 14 c1 1a 10       	push   0x101ac114
10028cdc:	50                   	push   eax
10028cdd:	e8 7e 64 ff ff       	call   0x1001f160
10028ce2:	6a 00                	push   0x0
10028ce4:	6a 05                	push   0x5
10028ce6:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
10028cec:	50                   	push   eax
10028ced:	53                   	push   ebx
10028cee:	e8 1d 0b 0f 00       	call   0x10119810
10028cf3:	83 c4 1c             	add    esp,0x1c
10028cf6:	eb 1f                	jmp    0x10028d17
10028cf8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10028cfd:	8b 89 d8 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d8]
10028d03:	6a 00                	push   0x0
10028d05:	6a 05                	push   0x5
10028d07:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10028d0d:	51                   	push   ecx
10028d0e:	53                   	push   ebx
10028d0f:	e8 fc 0a 0f 00       	call   0x10119810
10028d14:	83 c4 10             	add    esp,0x10
10028d17:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10028d1a:	8b 88 ec 01 00 00    	mov    ecx,DWORD PTR [eax+0x1ec]
10028d20:	85 c9                	test   ecx,ecx
10028d22:	74 37                	je     0x10028d5b
10028d24:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10028d29:	6a 64                	push   0x64
10028d2b:	6a 00                	push   0x0
10028d2d:	83 ec 08             	sub    esp,0x8
10028d30:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10028d36:	03 c1                	add    eax,ecx
10028d38:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10028d3f:	3f 
10028d40:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10028d47:	50                   	push   eax
10028d48:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10028d4b:	6a 00                	push   0x0
10028d4d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10028d53:	e8 98 3c 0d 00       	call   0x100fc9f0
10028d58:	83 c4 1c             	add    esp,0x1c
10028d5b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10028d60:	f3 0f 10 86 84 01 00 	movss  xmm0,DWORD PTR [esi+0x184]
10028d67:	00 
10028d68:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10028d6c:	f3 0f 11 86 80 01 00 	movss  DWORD PTR [esi+0x180],xmm0
10028d73:	00 
10028d74:	5b                   	pop    ebx
10028d75:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10028d78:	5f                   	pop    edi
10028d79:	33 cd                	xor    ecx,ebp
10028d7b:	5e                   	pop    esi
10028d7c:	e8 32 4e 11 00       	call   0x1013dbb3
10028d81:	8b e5                	mov    esp,ebp
10028d83:	5d                   	pop    ebp
10028d84:	c2 10 00             	ret    0x10
