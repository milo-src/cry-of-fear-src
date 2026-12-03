
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10057cc0 <.text+0x56cc0>:
10057cc0:	56                   	push   esi
10057cc1:	57                   	push   edi
10057cc2:	6a 00                	push   0x0
10057cc4:	ff 15 dc 26 1b 10    	call   DWORD PTR ds:0x101b26dc
10057cca:	83 c4 04             	add    esp,0x4
10057ccd:	83 b8 94 0b 00 00 00 	cmp    DWORD PTR [eax+0xb94],0x0
10057cd4:	74 5f                	je     0x10057d35
10057cd6:	33 ff                	xor    edi,edi
10057cd8:	39 3d 54 f3 1b 10    	cmp    DWORD PTR ds:0x101bf354,edi
10057cde:	7e 4b                	jle    0x10057d2b
10057ce0:	be 7c 93 1c 10       	mov    esi,0x101c937c
10057ce5:	ff 76 14             	push   DWORD PTR [esi+0x14]
10057ce8:	8d 46 04             	lea    eax,[esi+0x4]
10057ceb:	50                   	push   eax
10057cec:	8b 46 f8             	mov    eax,DWORD PTR [esi-0x8]
10057cef:	83 ec 0c             	sub    esp,0xc
10057cf2:	8b cc                	mov    ecx,esp
10057cf4:	83 ec 0c             	sub    esp,0xc
10057cf7:	89 01                	mov    DWORD PTR [ecx],eax
10057cf9:	8b 46 fc             	mov    eax,DWORD PTR [esi-0x4]
10057cfc:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10057cff:	8b 06                	mov    eax,DWORD PTR [esi]
10057d01:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10057d04:	8b cc                	mov    ecx,esp
10057d06:	8b 46 ec             	mov    eax,DWORD PTR [esi-0x14]
10057d09:	89 01                	mov    DWORD PTR [ecx],eax
10057d0b:	8b 46 f0             	mov    eax,DWORD PTR [esi-0x10]
10057d0e:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10057d11:	8b 46 f4             	mov    eax,DWORD PTR [esi-0xc]
10057d14:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10057d17:	e8 84 00 00 00       	call   0x10057da0
10057d1c:	47                   	inc    edi
10057d1d:	8d 76 2c             	lea    esi,[esi+0x2c]
10057d20:	83 c4 20             	add    esp,0x20
10057d23:	3b 3d 54 f3 1b 10    	cmp    edi,DWORD PTR ds:0x101bf354
10057d29:	7c ba                	jl     0x10057ce5
10057d2b:	c7 05 54 f3 1b 10 00 	mov    DWORD PTR ds:0x101bf354,0x0
10057d32:	00 00 00 
10057d35:	5f                   	pop    edi
10057d36:	5e                   	pop    esi
10057d37:	c3                   	ret
