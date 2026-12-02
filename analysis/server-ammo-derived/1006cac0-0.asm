
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006cac0 <.text+0x6bac0>:
1006cac0:	55                   	push   ebp
1006cac1:	8b ec                	mov    ebp,esp
1006cac3:	56                   	push   esi
1006cac4:	8b f1                	mov    esi,ecx
1006cac6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006cac9:	8b 90 d8 01 00 00    	mov    edx,DWORD PTR [eax+0x1d8]
1006cacf:	85 d2                	test   edx,edx
1006cad1:	74 52                	je     0x1006cb25
1006cad3:	6a 00                	push   0x0
1006cad5:	6a 32                	push   0x32
1006cad7:	68 e0 91 1b 10       	push   0x101b91e0
1006cadc:	52                   	push   edx
1006cadd:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1006cae0:	8b 01                	mov    eax,DWORD PTR [ecx]
1006cae2:	ff 90 94 00 00 00    	call   DWORD PTR [eax+0x94]
1006cae8:	83 f8 ff             	cmp    eax,0xffffffff
1006caeb:	74 7a                	je     0x1006cb67
1006caed:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006caf0:	6a 64                	push   0x64
1006caf2:	6a 00                	push   0x0
1006caf4:	83 ec 08             	sub    esp,0x8
1006caf7:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1006cafe:	3f 
1006caff:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1006cb06:	68 3c b5 1a 10       	push   0x101ab53c
1006cb0b:	6a 03                	push   0x3
1006cb0d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006cb13:	e8 d8 fe 08 00       	call   0x100fc9f0
1006cb18:	83 c4 1c             	add    esp,0x1c
1006cb1b:	b8 01 00 00 00       	mov    eax,0x1
1006cb20:	5e                   	pop    esi
1006cb21:	5d                   	pop    ebp
1006cb22:	c2 04 00             	ret    0x4
1006cb25:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1006cb2b:	85 c9                	test   ecx,ecx
1006cb2d:	74 28                	je     0x1006cb57
1006cb2f:	8b 01                	mov    eax,DWORD PTR [ecx]
1006cb31:	ff 50 20             	call   DWORD PTR [eax+0x20]
1006cb34:	85 c0                	test   eax,eax
1006cb36:	74 1f                	je     0x1006cb57
1006cb38:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1006cb3b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006cb3e:	6a 00                	push   0x0
1006cb40:	6a 1b                	push   0x1b
1006cb42:	8b 11                	mov    edx,DWORD PTR [ecx]
1006cb44:	68 e0 91 1b 10       	push   0x101b91e0
1006cb49:	ff b0 48 02 00 00    	push   DWORD PTR [eax+0x248]
1006cb4f:	ff 92 94 00 00 00    	call   DWORD PTR [edx+0x94]
1006cb55:	eb 91                	jmp    0x1006cae8
1006cb57:	6a 00                	push   0x0
1006cb59:	6a 32                	push   0x32
1006cb5b:	68 e0 91 1b 10       	push   0x101b91e0
1006cb60:	6a 09                	push   0x9
1006cb62:	e9 76 ff ff ff       	jmp    0x1006cadd
1006cb67:	33 c0                	xor    eax,eax
1006cb69:	5e                   	pop    esi
1006cb6a:	5d                   	pop    ebp
1006cb6b:	c2 04 00             	ret    0x4
