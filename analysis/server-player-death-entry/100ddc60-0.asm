
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ddc60 <.text+0xdcc60>:
100ddc60:	56                   	push   esi
100ddc61:	8b f1                	mov    esi,ecx
100ddc63:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100ddc69:	85 c9                	test   ecx,ecx
100ddc6b:	74 42                	je     0x100ddcaf
100ddc6d:	8b 01                	mov    eax,DWORD PTR [ecx]
100ddc6f:	ff 50 20             	call   DWORD PTR [eax+0x20]
100ddc72:	85 c0                	test   eax,eax
100ddc74:	74 39                	je     0x100ddcaf
100ddc76:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ddc79:	83 b8 c4 01 00 00 03 	cmp    DWORD PTR [eax+0x1c4],0x3
100ddc80:	0f 8d 97 00 00 00    	jge    0x100ddd1d
100ddc86:	6a 64                	push   0x64
100ddc88:	6a 00                	push   0x0
100ddc8a:	83 ec 08             	sub    esp,0x8
100ddc8d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ddc94:	3f 
100ddc95:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100ddc9c:	6a 04                	push   0x4
100ddc9e:	6a 00                	push   0x0
100ddca0:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ddca6:	8b 04 85 48 7f 21 10 	mov    eax,DWORD PTR [eax*4+0x10217f48]
100ddcad:	eb 57                	jmp    0x100ddd06
100ddcaf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ddcb2:	83 b8 c4 01 00 00 03 	cmp    DWORD PTR [eax+0x1c4],0x3
100ddcb9:	7d 62                	jge    0x100ddd1d
100ddcbb:	f3 0f 10 80 68 02 00 	movss  xmm0,DWORD PTR [eax+0x268]
100ddcc2:	00 
100ddcc3:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
100ddcca:	6a 64                	push   0x64
100ddccc:	6a 00                	push   0x0
100ddcce:	9f                   	lahf
100ddccf:	83 ec 08             	sub    esp,0x8
100ddcd2:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ddcd9:	3f 
100ddcda:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100ddce1:	6a 06                	push   0x6
100ddce3:	6a 00                	push   0x0
100ddce5:	f6 c4 44             	test   ah,0x44
100ddce8:	7b 0f                	jnp    0x100ddcf9
100ddcea:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ddcf0:	8b 04 85 b4 7f 21 10 	mov    eax,DWORD PTR [eax*4+0x10217fb4]
100ddcf7:	eb 0d                	jmp    0x100ddd06
100ddcf9:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ddcff:	8b 04 85 5c 7e 21 10 	mov    eax,DWORD PTR [eax*4+0x10217e5c]
100ddd06:	83 c4 08             	add    esp,0x8
100ddd09:	50                   	push   eax
100ddd0a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ddd0d:	6a 00                	push   0x0
100ddd0f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ddd15:	e8 d6 ec 01 00       	call   0x100fc9f0
100ddd1a:	83 c4 1c             	add    esp,0x1c
100ddd1d:	5e                   	pop    esi
100ddd1e:	c3                   	ret
