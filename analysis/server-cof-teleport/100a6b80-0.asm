
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a6b80 <.text+0xa5b80>:
100a6b80:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a6b85:	56                   	push   esi
100a6b86:	8b f1                	mov    esi,ecx
100a6b88:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100a6b8e:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100a6b91:	03 82 cc 01 00 00    	add    eax,DWORD PTR [edx+0x1cc]
100a6b97:	50                   	push   eax
100a6b98:	6a 00                	push   0x0
100a6b9a:	e8 f1 19 07 00       	call   0x10118590
100a6b9f:	83 c4 08             	add    esp,0x8
100a6ba2:	85 c0                	test   eax,eax
100a6ba4:	74 10                	je     0x100a6bb6
100a6ba6:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a6ba9:	83 c1 08             	add    ecx,0x8
100a6bac:	51                   	push   ecx
100a6bad:	50                   	push   eax
100a6bae:	e8 2d 34 07 00       	call   0x10119fe0
100a6bb3:	83 c4 08             	add    esp,0x8
100a6bb6:	5e                   	pop    esi
100a6bb7:	c2 10 00             	ret    0x10
