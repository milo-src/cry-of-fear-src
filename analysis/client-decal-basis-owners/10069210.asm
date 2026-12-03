
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10069210 <.text+0x68210>:
10069210:	55                   	push   ebp
10069211:	8b ec                	mov    ebp,esp
10069213:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
10069216:	56                   	push   esi
10069217:	8b f1                	mov    esi,ecx
10069219:	8b d6                	mov    edx,esi
1006921b:	89 46 20             	mov    DWORD PTR [esi+0x20],eax
1006921e:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10069221:	2b d0                	sub    edx,eax
10069223:	8a 08                	mov    cl,BYTE PTR [eax]
10069225:	8d 40 01             	lea    eax,[eax+0x1]
10069228:	88 4c 02 ff          	mov    BYTE PTR [edx+eax*1-0x1],cl
1006922c:	84 c9                	test   cl,cl
1006922e:	75 f3                	jne    0x10069223
10069230:	a1 48 11 4e 10       	mov    eax,ds:0x104e1148
10069235:	89 46 24             	mov    DWORD PTR [esi+0x24],eax
10069238:	8b c6                	mov    eax,esi
1006923a:	89 35 48 11 4e 10    	mov    DWORD PTR ds:0x104e1148,esi
10069240:	5e                   	pop    esi
10069241:	5d                   	pop    ebp
10069242:	c2 08 00             	ret    0x8
