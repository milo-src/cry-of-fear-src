
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a8e80 <.text+0xa7e80>:
100a8e80:	55                   	push   ebp
100a8e81:	8b ec                	mov    ebp,esp
100a8e83:	83 ec 0c             	sub    esp,0xc
100a8e86:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
100a8e8b:	33 c5                	xor    eax,ebp
100a8e8d:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100a8e90:	53                   	push   ebx
100a8e91:	8b d9                	mov    ebx,ecx
100a8e93:	56                   	push   esi
100a8e94:	83 bb 04 01 00 00 00 	cmp    DWORD PTR [ebx+0x104],0x0
100a8e9b:	74 51                	je     0x100a8eee
100a8e9d:	8b 83 0c 01 00 00    	mov    eax,DWORD PTR [ebx+0x10c]
100a8ea3:	40                   	inc    eax
100a8ea4:	50                   	push   eax
100a8ea5:	8b 83 08 01 00 00    	mov    eax,DWORD PTR [ebx+0x108]
100a8eab:	40                   	inc    eax
100a8eac:	50                   	push   eax
100a8ead:	8d 45 f4             	lea    eax,[ebp-0xc]
100a8eb0:	68 8c 11 1c 10       	push   0x101c118c
100a8eb5:	50                   	push   eax
100a8eb6:	e8 a5 62 f7 ff       	call   0x1001f160
100a8ebb:	8d 45 f4             	lea    eax,[ebp-0xc]
100a8ebe:	50                   	push   eax
100a8ebf:	e8 9a 26 0c 00       	call   0x1016b55e
100a8ec4:	68 30 21 1a 10       	push   0x101a2130
100a8ec9:	6a 00                	push   0x0
100a8ecb:	8b f0                	mov    esi,eax
100a8ecd:	e8 8e f5 06 00       	call   0x10118460
100a8ed2:	83 c4 1c             	add    esp,0x1c
100a8ed5:	85 c0                	test   eax,eax
100a8ed7:	74 15                	je     0x100a8eee
100a8ed9:	ff 70 04             	push   DWORD PTR [eax+0x4]
100a8edc:	e8 ff 96 f6 ff       	call   0x100125e0
100a8ee1:	83 c4 04             	add    esp,0x4
100a8ee4:	85 c0                	test   eax,eax
100a8ee6:	74 06                	je     0x100a8eee
100a8ee8:	89 b0 40 20 00 00    	mov    DWORD PTR [eax+0x2040],esi
100a8eee:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100a8ef1:	8b cb                	mov    ecx,ebx
100a8ef3:	8b 80 a4 01 00 00    	mov    eax,DWORD PTR [eax+0x1a4]
100a8ef9:	f7 d0                	not    eax
100a8efb:	83 e0 01             	and    eax,0x1
100a8efe:	50                   	push   eax
100a8eff:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100a8f02:	e8 99 f4 f6 ff       	call   0x100183a0
100a8f07:	85 c0                	test   eax,eax
100a8f09:	74 37                	je     0x100a8f42
100a8f0b:	57                   	push   edi
100a8f0c:	8b 7b 04             	mov    edi,DWORD PTR [ebx+0x4]
100a8f0f:	8b cb                	mov    ecx,ebx
100a8f11:	8b b7 a4 01 00 00    	mov    esi,DWORD PTR [edi+0x1a4]
100a8f17:	8b d6                	mov    edx,esi
100a8f19:	8b c6                	mov    eax,esi
100a8f1b:	83 e6 fe             	and    esi,0xfffffffe
100a8f1e:	83 c8 01             	or     eax,0x1
100a8f21:	80 e2 01             	and    dl,0x1
100a8f24:	0f 44 f0             	cmove  esi,eax
100a8f27:	89 b7 a4 01 00 00    	mov    DWORD PTR [edi+0x1a4],esi
100a8f2d:	e8 9e 2f ff ff       	call   0x1009bed0
100a8f32:	8b 03                	mov    eax,DWORD PTR [ebx]
100a8f34:	51                   	push   ecx
100a8f35:	8b cb                	mov    ecx,ebx
100a8f37:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100a8f3e:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a8f41:	5f                   	pop    edi
100a8f42:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100a8f45:	5e                   	pop    esi
100a8f46:	33 cd                	xor    ecx,ebp
100a8f48:	5b                   	pop    ebx
100a8f49:	e8 65 4c 09 00       	call   0x1013dbb3
100a8f4e:	8b e5                	mov    esp,ebp
100a8f50:	5d                   	pop    ebp
100a8f51:	c2 10 00             	ret    0x10
