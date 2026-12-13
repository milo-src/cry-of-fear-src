
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010eb90 <.text+0x10db90>:
1010eb90:	55                   	push   ebp
1010eb91:	8b ec                	mov    ebp,esp
1010eb93:	81 ec 90 00 00 00    	sub    esp,0x90
1010eb99:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1010eb9e:	33 c5                	xor    eax,ebp
1010eba0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1010eba3:	56                   	push   esi
1010eba4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010eba7:	57                   	push   edi
1010eba8:	8b f9                	mov    edi,ecx
1010ebaa:	85 f6                	test   esi,esi
1010ebac:	0f 84 94 00 00 00    	je     0x1010ec46
1010ebb2:	8b 06                	mov    eax,DWORD PTR [esi]
1010ebb4:	8b ce                	mov    ecx,esi
1010ebb6:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1010ebbc:	85 c0                	test   eax,eax
1010ebbe:	0f 84 82 00 00 00    	je     0x1010ec46
1010ebc4:	8d 45 f0             	lea    eax,[ebp-0x10]
1010ebc7:	50                   	push   eax
1010ebc8:	e8 4e 63 06 00       	call   0x10174f1b
1010ebcd:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010ebd0:	83 c4 04             	add    esp,0x4
1010ebd3:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
1010ebda:	8d 45 f0             	lea    eax,[ebp-0x10]
1010ebdd:	50                   	push   eax
1010ebde:	8d 85 70 ff ff ff    	lea    eax,[ebp-0x90]
1010ebe4:	75 27                	jne    0x1010ec0d
1010ebe6:	68 a4 4b 1e 10       	push   0x101e4ba4
1010ebeb:	50                   	push   eax
1010ebec:	e8 6f 05 f1 ff       	call   0x1001f160
1010ebf1:	6a 00                	push   0x0
1010ebf3:	6a 02                	push   0x2
1010ebf5:	8d 85 70 ff ff ff    	lea    eax,[ebp-0x90]
1010ebfb:	50                   	push   eax
1010ebfc:	56                   	push   esi
1010ebfd:	e8 0e ac 00 00       	call   0x10119810
1010ec02:	8d 45 f0             	lea    eax,[ebp-0x10]
1010ec05:	50                   	push   eax
1010ec06:	68 cc 4b 1e 10       	push   0x101e4bcc
1010ec0b:	eb 25                	jmp    0x1010ec32
1010ec0d:	68 e0 4b 1e 10       	push   0x101e4be0
1010ec12:	50                   	push   eax
1010ec13:	e8 48 05 f1 ff       	call   0x1001f160
1010ec18:	6a 00                	push   0x0
1010ec1a:	6a 02                	push   0x2
1010ec1c:	8d 85 70 ff ff ff    	lea    eax,[ebp-0x90]
1010ec22:	50                   	push   eax
1010ec23:	56                   	push   esi
1010ec24:	e8 e7 ab 00 00       	call   0x10119810
1010ec29:	8d 45 f0             	lea    eax,[ebp-0x10]
1010ec2c:	50                   	push   eax
1010ec2d:	68 08 4c 1e 10       	push   0x101e4c08
1010ec32:	6a 01                	push   0x1
1010ec34:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010ec3a:	83 c4 28             	add    esp,0x28
1010ec3d:	57                   	push   edi
1010ec3e:	e8 bd ac 00 00       	call   0x10119900
1010ec43:	83 c4 04             	add    esp,0x4
1010ec46:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010ec49:	5f                   	pop    edi
1010ec4a:	33 cd                	xor    ecx,ebp
1010ec4c:	5e                   	pop    esi
1010ec4d:	e8 61 ef 02 00       	call   0x1013dbb3
1010ec52:	8b e5                	mov    esp,ebp
1010ec54:	5d                   	pop    ebp
1010ec55:	c2 04 00             	ret    0x4
