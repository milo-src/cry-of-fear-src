
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10069250 <.text+0x68250>:
10069250:	55                   	push   ebp
10069251:	8b ec                	mov    ebp,esp
10069253:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10069256:	56                   	push   esi
10069257:	8b f1                	mov    esi,ecx
10069259:	2b f0                	sub    esi,eax
1006925b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
10069260:	8a 10                	mov    dl,BYTE PTR [eax]
10069262:	8d 40 01             	lea    eax,[eax+0x1]
10069265:	88 54 06 ff          	mov    BYTE PTR [esi+eax*1-0x1],dl
10069269:	84 d2                	test   dl,dl
1006926b:	75 f3                	jne    0x10069260
1006926d:	a1 4c 11 4e 10       	mov    eax,ds:0x104e114c
10069272:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10069275:	8b c1                	mov    eax,ecx
10069277:	89 0d 4c 11 4e 10    	mov    DWORD PTR ds:0x104e114c,ecx
1006927d:	5e                   	pop    esi
1006927e:	5d                   	pop    ebp
1006927f:	c2 04 00             	ret    0x4
