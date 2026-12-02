
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e8b40 <.text+0xe7b40>:
100e8b40:	55                   	push   ebp
100e8b41:	8b ec                	mov    ebp,esp
100e8b43:	83 ec 0c             	sub    esp,0xc
100e8b46:	0f 57 c0             	xorps  xmm0,xmm0
100e8b49:	53                   	push   ebx
100e8b4a:	8b d9                	mov    ebx,ecx
100e8b4c:	0f 2f 83 f0 21 00 00 	comiss xmm0,DWORD PTR [ebx+0x21f0]
100e8b53:	0f 83 33 01 00 00    	jae    0x100e8c8c
100e8b59:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100e8b5c:	6a 64                	push   0x64
100e8b5e:	6a 00                	push   0x0
100e8b60:	83 ec 08             	sub    esp,0x8
100e8b63:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e8b6a:	3f 
100e8b6b:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e8b72:	68 74 cc 1d 10       	push   0x101dcc74
100e8b77:	6a 01                	push   0x1
100e8b79:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e8b7f:	e8 6c 3e 01 00       	call   0x100fc9f0
100e8b84:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100e8b87:	83 c0 74             	add    eax,0x74
100e8b8a:	50                   	push   eax
100e8b8b:	e8 90 07 03 00       	call   0x10119320
100e8b90:	8b 03                	mov    eax,DWORD PTR [ebx]
100e8b92:	8d 4d f4             	lea    ecx,[ebp-0xc]
100e8b95:	83 c4 20             	add    esp,0x20
100e8b98:	51                   	push   ecx
100e8b99:	8b cb                	mov    ecx,ebx
100e8b9b:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
100e8ba1:	80 bb e8 21 00 00 00 	cmp    BYTE PTR [ebx+0x21e8],0x0
100e8ba8:	75 18                	jne    0x100e8bc2
100e8baa:	f3 0f 10 83 f0 21 00 	movss  xmm0,DWORD PTR [ebx+0x21f0]
100e8bb1:	00 
100e8bb2:	f3 0f 5c 05 90 eb 1c 	subss  xmm0,DWORD PTR ds:0x101ceb90
100e8bb9:	10 
100e8bba:	f3 0f 11 83 f0 21 00 	movss  DWORD PTR [ebx+0x21f0],xmm0
100e8bc1:	00 
100e8bc2:	56                   	push   esi
100e8bc3:	83 ec 0c             	sub    esp,0xc
100e8bc6:	8b cb                	mov    ecx,ebx
100e8bc8:	c7 44 24 08 00 00 00 	mov    DWORD PTR [esp+0x8],0xc1000000
100e8bcf:	c1 
100e8bd0:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100e8bd7:	3f 
100e8bd8:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e8bdf:	e8 cc 05 01 00       	call   0x100f91b0
100e8be4:	51                   	push   ecx
100e8be5:	8d 45 f4             	lea    eax,[ebp-0xc]
100e8be8:	c7 04 24 00 00 20 42 	mov    DWORD PTR [esp],0x42200000
100e8bef:	50                   	push   eax
100e8bf0:	6a 00                	push   0x0
100e8bf2:	e8 b9 fa 02 00       	call   0x101186b0
100e8bf7:	8b f0                	mov    esi,eax
100e8bf9:	83 c4 0c             	add    esp,0xc
100e8bfc:	85 f6                	test   esi,esi
100e8bfe:	0f 84 87 00 00 00    	je     0x100e8c8b
100e8c04:	57                   	push   edi
100e8c05:	3b f3                	cmp    esi,ebx
100e8c07:	74 62                	je     0x100e8c6b
100e8c09:	8b 06                	mov    eax,DWORD PTR [esi]
100e8c0b:	8b ce                	mov    ecx,esi
100e8c0d:	ff 50 78             	call   DWORD PTR [eax+0x78]
100e8c10:	8b f8                	mov    edi,eax
100e8c12:	85 ff                	test   edi,edi
100e8c14:	74 55                	je     0x100e8c6b
100e8c16:	8b 17                	mov    edx,DWORD PTR [edi]
100e8c18:	8b cf                	mov    ecx,edi
100e8c1a:	ff 92 bc 00 00 00    	call   DWORD PTR [edx+0xbc]
100e8c20:	85 c0                	test   eax,eax
100e8c22:	74 47                	je     0x100e8c6b
100e8c24:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100e8c27:	8b 17                	mov    edx,DWORD PTR [edi]
100e8c29:	68 00 10 00 05       	push   0x5001000
100e8c2e:	51                   	push   ecx
100e8c2f:	c7 04 24 00 00 40 40 	mov    DWORD PTR [esp],0x40400000
100e8c36:	8b cf                	mov    ecx,edi
100e8c38:	50                   	push   eax
100e8c39:	50                   	push   eax
100e8c3a:	ff 52 64             	call   DWORD PTR [edx+0x64]
100e8c3d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e8c40:	6a 64                	push   0x64
100e8c42:	6a 00                	push   0x0
100e8c44:	83 ec 08             	sub    esp,0x8
100e8c47:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e8c4e:	3f 
100e8c4f:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e8c56:	68 8c cc 1d 10       	push   0x101dcc8c
100e8c5b:	6a 00                	push   0x0
100e8c5d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e8c63:	e8 88 3d 01 00       	call   0x100fc9f0
100e8c68:	83 c4 1c             	add    esp,0x1c
100e8c6b:	51                   	push   ecx
100e8c6c:	8d 45 f4             	lea    eax,[ebp-0xc]
100e8c6f:	c7 04 24 00 00 20 42 	mov    DWORD PTR [esp],0x42200000
100e8c76:	50                   	push   eax
100e8c77:	56                   	push   esi
100e8c78:	e8 33 fa 02 00       	call   0x101186b0
100e8c7d:	8b f0                	mov    esi,eax
100e8c7f:	83 c4 0c             	add    esp,0xc
100e8c82:	85 f6                	test   esi,esi
100e8c84:	0f 85 7b ff ff ff    	jne    0x100e8c05
100e8c8a:	5f                   	pop    edi
100e8c8b:	5e                   	pop    esi
100e8c8c:	5b                   	pop    ebx
100e8c8d:	8b e5                	mov    esp,ebp
100e8c8f:	5d                   	pop    ebp
100e8c90:	c3                   	ret
