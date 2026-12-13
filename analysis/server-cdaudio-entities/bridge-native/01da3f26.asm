
D:\Steam\steamapps\common\Cry of Fear\hw.dll:     file format pei-i386


Disassembly of section .text:

01da3f26 <.text+0xa2f26>:
 1da3f26:	55                   	push   ebp
 1da3f27:	8b ec                	mov    ebp,esp
 1da3f29:	83 ec 0c             	sub    esp,0xc
 1da3f2c:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 1da3f2f:	50                   	push   eax
 1da3f30:	e8 d0 44 00 00       	call   0x1da8405
 1da3f35:	83 c4 04             	add    esp,0x4
 1da3f38:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
 1da3f3b:	8d 4d 10             	lea    ecx,[ebp+0x10]
 1da3f3e:	89 4d f8             	mov    DWORD PTR [ebp-0x8],ecx
 1da3f41:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
 1da3f44:	52                   	push   edx
 1da3f45:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
 1da3f48:	50                   	push   eax
 1da3f49:	68 00 04 00 00       	push   0x400
 1da3f4e:	68 f0 ec 42 02       	push   0x242ecf0
 1da3f53:	e8 56 e6 0c 00       	call   0x1e725ae
 1da3f58:	83 c4 10             	add    esp,0x10
 1da3f5b:	c6 05 ef f0 42 02 00 	mov    BYTE PTR ds:0x242f0ef,0x0
 1da3f62:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
 1da3f69:	83 7d fc 01          	cmp    DWORD PTR [ebp-0x4],0x1
 1da3f6d:	7c 0b                	jl     0x1da3f7a
 1da3f6f:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
 1da3f72:	3b 0d 28 f3 51 02    	cmp    ecx,DWORD PTR ds:0x251f328
 1da3f78:	7e 1f                	jle    0x1da3f99
 1da3f7a:	8b 15 28 f3 51 02    	mov    edx,DWORD PTR ds:0x251f328
 1da3f80:	52                   	push   edx
 1da3f81:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 1da3f84:	50                   	push   eax
 1da3f85:	68 f0 ec 42 02       	push   0x242ecf0
 1da3f8a:	68 4c 1c ec 01       	push   0x1ec1c4c
 1da3f8f:	e8 05 6b fa ff       	call   0x1d4aa99
 1da3f94:	83 c4 10             	add    esp,0x10
 1da3f97:	eb 61                	jmp    0x1da3ffa
 1da3f99:	68 f0 ec 42 02       	push   0x242ecf0
 1da3f9e:	e8 3f ff ff ff       	call   0x1da3ee2
 1da3fa3:	83 c4 04             	add    esp,0x4
 1da3fa6:	85 c0                	test   eax,eax
 1da3fa8:	74 3e                	je     0x1da3fe8
 1da3faa:	8b 0d 1c c1 7f 02    	mov    ecx,DWORD PTR ds:0x27fc11c
 1da3fb0:	89 4d f4             	mov    DWORD PTR [ebp-0xc],ecx
 1da3fb3:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
 1da3fb6:	83 ea 01             	sub    edx,0x1
 1da3fb9:	69 d2 18 50 00 00    	imul   edx,edx,0x5018
 1da3fbf:	a1 24 f3 51 02       	mov    eax,ds:0x251f324
 1da3fc4:	03 c2                	add    eax,edx
 1da3fc6:	a3 1c c1 7f 02       	mov    ds:0x27fc11c,eax
 1da3fcb:	68 f0 ec 42 02       	push   0x242ecf0
 1da3fd0:	68 c8 1c ec 01       	push   0x1ec1cc8
 1da3fd5:	e8 7c a2 fd ff       	call   0x1d7e256
 1da3fda:	83 c4 08             	add    esp,0x8
 1da3fdd:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
 1da3fe0:	89 0d 1c c1 7f 02    	mov    DWORD PTR ds:0x27fc11c,ecx
 1da3fe6:	eb 12                	jmp    0x1da3ffa
 1da3fe8:	68 f0 ec 42 02       	push   0x242ecf0
 1da3fed:	68 cc 1c ec 01       	push   0x1ec1ccc
 1da3ff2:	e8 a2 6a fa ff       	call   0x1d4aa99
 1da3ff7:	83 c4 08             	add    esp,0x8
 1da3ffa:	8b e5                	mov    esp,ebp
 1da3ffc:	5d                   	pop    ebp
 1da3ffd:	c3                   	ret
