
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005cba0 <.text+0x5bba0>:
1005cba0:	56                   	push   esi
1005cba1:	8b f1                	mov    esi,ecx
1005cba3:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1005cba9:	85 c9                	test   ecx,ecx
1005cbab:	74 27                	je     0x1005cbd4
1005cbad:	8b 01                	mov    eax,DWORD PTR [ecx]
1005cbaf:	ff 50 20             	call   DWORD PTR [eax+0x20]
1005cbb2:	85 c0                	test   eax,eax
1005cbb4:	74 1e                	je     0x1005cbd4
1005cbb6:	6a 00                	push   0x0
1005cbb8:	6a 00                	push   0x0
1005cbba:	68 48 9b 1a 10       	push   0x101a9b48
1005cbbf:	6a 01                	push   0x1
1005cbc1:	68 98 4e 1b 10       	push   0x101b4e98
1005cbc6:	68 ac dd 1a 10       	push   0x101addac
1005cbcb:	8b ce                	mov    ecx,esi
1005cbcd:	e8 ce f5 0b 00       	call   0x1011c1a0
1005cbd2:	5e                   	pop    esi
1005cbd3:	c3                   	ret
1005cbd4:	6a 00                	push   0x0
1005cbd6:	6a 00                	push   0x0
1005cbd8:	68 48 9b 1a 10       	push   0x101a9b48
1005cbdd:	6a 01                	push   0x1
1005cbdf:	68 f4 9a 1a 10       	push   0x101a9af4
1005cbe4:	68 ac dd 1a 10       	push   0x101addac
1005cbe9:	8b ce                	mov    ecx,esi
1005cbeb:	e8 b0 f5 0b 00       	call   0x1011c1a0
1005cbf0:	5e                   	pop    esi
1005cbf1:	c3                   	ret
