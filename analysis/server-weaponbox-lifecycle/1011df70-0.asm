
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011df70 <.text+0x11cf70>:
1011df70:	55                   	push   ebp
1011df71:	8b ec                	mov    ebp,esp
1011df73:	57                   	push   edi
1011df74:	8b f9                	mov    edi,ecx
1011df76:	83 bf f8 01 00 00 20 	cmp    DWORD PTR [edi+0x1f8],0x20
1011df7d:	7d 37                	jge    0x1011dfb6
1011df7f:	56                   	push   esi
1011df80:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1011df83:	ff 76 08             	push   DWORD PTR [esi+0x8]
1011df86:	e8 d3 d5 04 00       	call   0x1016b55e
1011df8b:	83 c4 04             	add    esp,0x4
1011df8e:	50                   	push   eax
1011df8f:	ff 76 04             	push   DWORD PTR [esi+0x4]
1011df92:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1011df98:	83 c4 04             	add    esp,0x4
1011df9b:	8b cf                	mov    ecx,edi
1011df9d:	50                   	push   eax
1011df9e:	e8 8d 03 00 00       	call   0x1011e330
1011dfa3:	ff 87 f8 01 00 00    	inc    DWORD PTR [edi+0x1f8]
1011dfa9:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1011dfb0:	5e                   	pop    esi
1011dfb1:	5f                   	pop    edi
1011dfb2:	5d                   	pop    ebp
1011dfb3:	c2 04 00             	ret    0x4
1011dfb6:	6a 20                	push   0x20
1011dfb8:	68 dc 66 1e 10       	push   0x101e66dc
1011dfbd:	6a 01                	push   0x1
1011dfbf:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1011dfc5:	83 c4 0c             	add    esp,0xc
1011dfc8:	5f                   	pop    edi
1011dfc9:	5d                   	pop    ebp
1011dfca:	c2 04 00             	ret    0x4
