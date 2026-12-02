
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110de0 <.text+0x10fde0>:
10110de0:	57                   	push   edi
10110de1:	8b f9                	mov    edi,ecx
10110de3:	e8 98 ac ff ff       	call   0x1010ba80
10110de8:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10110deb:	33 d2                	xor    edx,edx
10110ded:	c7 47 7c 00 b7 10 10 	mov    DWORD PTR [edi+0x7c],0x1010b700
10110df4:	b8 60 2f 11 10       	mov    eax,0x10112f60
10110df9:	39 91 d0 01 00 00    	cmp    DWORD PTR [ecx+0x1d0],edx
10110dff:	0f 44 c2             	cmove  eax,edx
10110e02:	89 87 80 00 00 00    	mov    DWORD PTR [edi+0x80],eax
10110e08:	f7 87 78 01 00 00 00 	test   DWORD PTR [edi+0x178],0x40000
10110e0f:	00 04 00 
10110e12:	74 2d                	je     0x10110e41
10110e14:	56                   	push   esi
10110e15:	8b 37                	mov    esi,DWORD PTR [edi]
10110e17:	83 ec 08             	sub    esp,0x8
10110e1a:	c7 47 78 00 f1 10 10 	mov    DWORD PTR [edi+0x78],0x1010f100
10110e21:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
10110e28:	3f 
10110e29:	89 14 24             	mov    DWORD PTR [esp],edx
10110e2c:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10110e32:	83 c4 04             	add    esp,0x4
10110e35:	8b cf                	mov    ecx,edi
10110e37:	d9 1c 24             	fstp   DWORD PTR [esp]
10110e3a:	ff 56 08             	call   DWORD PTR [esi+0x8]
10110e3d:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10110e40:	5e                   	pop    esi
10110e41:	f6 81 a4 01 00 00 02 	test   BYTE PTR [ecx+0x1a4],0x2
10110e48:	74 0d                	je     0x10110e57
10110e4a:	c7 81 0c 01 00 00 00 	mov    DWORD PTR [ecx+0x10c],0x0
10110e51:	00 00 00 
10110e54:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10110e57:	8d 41 08             	lea    eax,[ecx+0x8]
10110e5a:	50                   	push   eax
10110e5b:	57                   	push   edi
10110e5c:	e8 7f 91 00 00       	call   0x10119fe0
10110e61:	83 c4 08             	add    esp,0x8
10110e64:	5f                   	pop    edi
10110e65:	c3                   	ret
