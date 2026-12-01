
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009be80 <.text+0x9ae80>:
1009be80:	55                   	push   ebp
1009be81:	8b ec                	mov    ebp,esp
1009be83:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
1009be86:	8b c2                	mov    eax,edx
1009be88:	53                   	push   ebx
1009be89:	56                   	push   esi
1009be8a:	8b d9                	mov    ebx,ecx
1009be8c:	25 ff 0f 00 00       	and    eax,0xfff
1009be91:	57                   	push   edi
1009be92:	52                   	push   edx
1009be93:	8b 7b 04             	mov    edi,DWORD PTR [ebx+0x4]
1009be96:	8b b7 10 01 00 00    	mov    esi,DWORD PTR [edi+0x110]
1009be9c:	81 e6 00 f0 00 00    	and    esi,0xf000
1009bea2:	c1 e6 0c             	shl    esi,0xc
1009bea5:	0b f0                	or     esi,eax
1009bea7:	89 b7 10 01 00 00    	mov    DWORD PTR [edi+0x110],esi
1009bead:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
1009beb3:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1009beb6:	83 c4 04             	add    esp,0x4
1009beb9:	5f                   	pop    edi
1009beba:	5e                   	pop    esi
1009bebb:	89 81 98 01 00 00    	mov    DWORD PTR [ecx+0x198],eax
1009bec1:	5b                   	pop    ebx
1009bec2:	5d                   	pop    ebp
1009bec3:	c2 04 00             	ret    0x4
