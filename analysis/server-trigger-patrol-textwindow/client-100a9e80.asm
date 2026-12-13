
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100a9e80 <.text+0xa8e80>:
100a9e80:	55                   	push   ebp
100a9e81:	8b ec                	mov    ebp,esp
100a9e83:	6a ff                	push   0xffffffff
100a9e85:	68 89 63 13 10       	push   0x10136389
100a9e8a:	64 a1 00 00 00 00    	mov    eax,fs:0x0
100a9e90:	50                   	push   eax
100a9e91:	53                   	push   ebx
100a9e92:	56                   	push   esi
100a9e93:	57                   	push   edi
100a9e94:	a1 00 06 19 10       	mov    eax,ds:0x10190600
100a9e99:	33 c5                	xor    eax,ebp
100a9e9b:	50                   	push   eax
100a9e9c:	8d 45 f4             	lea    eax,[ebp-0xc]
100a9e9f:	64 a3 00 00 00 00    	mov    fs:0x0,eax
100a9ea5:	8b f1                	mov    esi,ecx
100a9ea7:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
100a9eaa:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100a9ead:	e8 9e 69 fd ff       	call   0x10080850
100a9eb2:	83 c4 08             	add    esp,0x8
100a9eb5:	e8 a6 6b fd ff       	call   0x10080a60
100a9eba:	8b 9e 08 14 00 00    	mov    ebx,DWORD PTR [esi+0x1408]
100a9ec0:	8b f8                	mov    edi,eax
100a9ec2:	85 db                	test   ebx,ebx
100a9ec4:	74 54                	je     0x100a9f1a
100a9ec6:	8b d7                	mov    edx,edi
100a9ec8:	8d 8b c0 00 00 00    	lea    ecx,[ebx+0xc0]
100a9ece:	66 90                	xchg   ax,ax
100a9ed0:	8a 01                	mov    al,BYTE PTR [ecx]
100a9ed2:	3a 02                	cmp    al,BYTE PTR [edx]
100a9ed4:	75 1a                	jne    0x100a9ef0
100a9ed6:	84 c0                	test   al,al
100a9ed8:	74 12                	je     0x100a9eec
100a9eda:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100a9edd:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100a9ee0:	75 0e                	jne    0x100a9ef0
100a9ee2:	83 c1 02             	add    ecx,0x2
100a9ee5:	83 c2 02             	add    edx,0x2
100a9ee8:	84 c0                	test   al,al
100a9eea:	75 e4                	jne    0x100a9ed0
100a9eec:	33 c0                	xor    eax,eax
100a9eee:	eb 05                	jmp    0x100a9ef5
100a9ef0:	1b c0                	sbb    eax,eax
100a9ef2:	83 c8 01             	or     eax,0x1
100a9ef5:	85 c0                	test   eax,eax
100a9ef7:	74 5d                	je     0x100a9f56
100a9ef9:	8b 06                	mov    eax,DWORD PTR [esi]
100a9efb:	8b ce                	mov    ecx,esi
100a9efd:	53                   	push   ebx
100a9efe:	ff 50 4c             	call   DWORD PTR [eax+0x4c]
100a9f01:	68 64 01 00 00       	push   0x164
100a9f06:	e8 c0 a5 00 00       	call   0x100b44cb
100a9f0b:	83 c4 04             	add    esp,0x4
100a9f0e:	89 45 0c             	mov    DWORD PTR [ebp+0xc],eax
100a9f11:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
100a9f18:	eb 17                	jmp    0x100a9f31
100a9f1a:	68 64 01 00 00       	push   0x164
100a9f1f:	e8 a7 a5 00 00       	call   0x100b44cb
100a9f24:	83 c4 04             	add    esp,0x4
100a9f27:	89 45 0c             	mov    DWORD PTR [ebp+0xc],eax
100a9f2a:	c7 45 fc 01 00 00 00 	mov    DWORD PTR [ebp-0x4],0x1
100a9f31:	85 c0                	test   eax,eax
100a9f33:	74 0c                	je     0x100a9f41
100a9f35:	57                   	push   edi
100a9f36:	8b c8                	mov    ecx,eax
100a9f38:	e8 e3 f4 fe ff       	call   0x10099420
100a9f3d:	8b c8                	mov    ecx,eax
100a9f3f:	eb 02                	jmp    0x100a9f43
100a9f41:	33 c9                	xor    ecx,ecx
100a9f43:	89 8e 08 14 00 00    	mov    DWORD PTR [esi+0x1408],ecx
100a9f49:	8b 01                	mov    eax,DWORD PTR [ecx]
100a9f4b:	56                   	push   esi
100a9f4c:	c7 45 fc ff ff ff ff 	mov    DWORD PTR [ebp-0x4],0xffffffff
100a9f53:	ff 50 40             	call   DWORD PTR [eax+0x40]
100a9f56:	8b 8e 08 14 00 00    	mov    ecx,DWORD PTR [esi+0x1408]
100a9f5c:	6a 01                	push   0x1
100a9f5e:	8b 01                	mov    eax,DWORD PTR [ecx]
100a9f60:	ff 50 24             	call   DWORD PTR [eax+0x24]
100a9f63:	8b 8e 08 14 00 00    	mov    ecx,DWORD PTR [esi+0x1408]
100a9f69:	e8 52 20 ff ff       	call   0x1009bfc0
100a9f6e:	8b ce                	mov    ecx,esi
100a9f70:	e8 5b 0b 00 00       	call   0x100aaad0
100a9f75:	b8 01 00 00 00       	mov    eax,0x1
100a9f7a:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
100a9f7d:	64 89 0d 00 00 00 00 	mov    DWORD PTR fs:0x0,ecx
100a9f84:	59                   	pop    ecx
100a9f85:	5f                   	pop    edi
100a9f86:	5e                   	pop    esi
100a9f87:	5b                   	pop    ebx
100a9f88:	8b e5                	mov    esp,ebp
100a9f8a:	5d                   	pop    ebp
100a9f8b:	c2 0c 00             	ret    0xc
