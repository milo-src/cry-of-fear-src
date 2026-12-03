
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10024510 <.text+0x23510>:
10024510:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10024515:	ba 74 ab 1a 10       	mov    edx,0x101aab74
1002451a:	56                   	push   esi
1002451b:	8b f1                	mov    esi,ecx
1002451d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
10024523:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10024526:	89 10                	mov    DWORD PTR [eax],edx
10024528:	8b 06                	mov    eax,DWORD PTR [esi]
1002452a:	ff 50 30             	call   DWORD PTR [eax+0x30]
1002452d:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
10024533:	c7 86 68 01 00 00 19 	mov    DWORD PTR [esi+0x168],0x19
1002453a:	00 00 00 
1002453d:	85 c9                	test   ecx,ecx
1002453f:	74 10                	je     0x10024551
10024541:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10024546:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1002454c:	03 c1                	add    eax,ecx
1002454e:	50                   	push   eax
1002454f:	eb 05                	jmp    0x10024556
10024551:	68 88 ab 1a 10       	push   0x101aab88
10024556:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10024559:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002455f:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10024565:	83 c4 08             	add    esp,0x8
10024568:	c7 86 e4 01 00 00 ff 	mov    DWORD PTR [esi+0x1e4],0xffffffff
1002456f:	ff ff ff 
10024572:	8b ce                	mov    ecx,esi
10024574:	e8 d7 8b 0f 00       	call   0x1011d150
10024579:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
10024580:	75 26                	jne    0x100245a8
10024582:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
10024586:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
1002458d:	00 00 00 
10024590:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10024595:	b9 b4 ab 1a 10       	mov    ecx,0x101aabb4
1002459a:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100245a0:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
100245a6:	74 e8                	je     0x10024590
100245a8:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
100245ae:	85 c0                	test   eax,eax
100245b0:	74 06                	je     0x100245b8
100245b2:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
100245b8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100245bb:	b9 88 ab 1a 10       	mov    ecx,0x101aab88
100245c0:	c7 80 60 01 00 00 63 	mov    DWORD PTR [eax+0x160],0x63
100245c7:	00 00 00 
100245ca:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100245cf:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100245d5:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
100245db:	5e                   	pop    esi
100245dc:	c3                   	ret
