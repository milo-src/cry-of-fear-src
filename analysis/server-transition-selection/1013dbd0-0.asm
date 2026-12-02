
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1013dbd0 <.text+0x13cbd0>:
1013dbd0:	51                   	push   ecx
1013dbd1:	8d 4c 24 04          	lea    ecx,[esp+0x4]
1013dbd5:	2b c8                	sub    ecx,eax
1013dbd7:	1b c0                	sbb    eax,eax
1013dbd9:	f7 d0                	not    eax
1013dbdb:	23 c8                	and    ecx,eax
1013dbdd:	8b c4                	mov    eax,esp
1013dbdf:	25 00 f0 ff ff       	and    eax,0xfffff000
1013dbe4:	3b c8                	cmp    ecx,eax
1013dbe6:	f2 72 0b             	bnd jb 0x1013dbf4
1013dbe9:	8b c1                	mov    eax,ecx
1013dbeb:	59                   	pop    ecx
1013dbec:	94                   	xchg   esp,eax
1013dbed:	8b 00                	mov    eax,DWORD PTR [eax]
1013dbef:	89 04 24             	mov    DWORD PTR [esp],eax
1013dbf2:	f2 c3                	bnd ret
1013dbf4:	2d 00 10 00 00       	sub    eax,0x1000
1013dbf9:	85 00                	test   DWORD PTR [eax],eax
1013dbfb:	eb e7                	jmp    0x1013dbe4
