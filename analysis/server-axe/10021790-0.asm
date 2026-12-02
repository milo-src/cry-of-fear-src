
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10021790 <.text+0x20790>:
10021790:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10021795:	ba 14 a3 1a 10       	mov    edx,0x101aa314
1002179a:	56                   	push   esi
1002179b:	8b f1                	mov    esi,ecx
1002179d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
100217a3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100217a6:	89 10                	mov    DWORD PTR [eax],edx
100217a8:	8b 06                	mov    eax,DWORD PTR [esi]
100217aa:	ff 50 30             	call   DWORD PTR [eax+0x30]
100217ad:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
100217b3:	c7 86 68 01 00 00 18 	mov    DWORD PTR [esi+0x168],0x18
100217ba:	00 00 00 
100217bd:	85 c9                	test   ecx,ecx
100217bf:	74 10                	je     0x100217d1
100217c1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100217c6:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100217cc:	03 c1                	add    eax,ecx
100217ce:	50                   	push   eax
100217cf:	eb 05                	jmp    0x100217d6
100217d1:	68 20 a3 1a 10       	push   0x101aa320
100217d6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100217d9:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100217df:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100217e5:	83 c4 08             	add    esp,0x8
100217e8:	c7 86 e4 01 00 00 ff 	mov    DWORD PTR [esi+0x1e4],0xffffffff
100217ef:	ff ff ff 
100217f2:	8b ce                	mov    ecx,esi
100217f4:	e8 57 b9 0f 00       	call   0x1011d150
100217f9:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
10021800:	75 26                	jne    0x10021828
10021802:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
10021806:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
1002180d:	00 00 00 
10021810:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10021815:	b9 40 a3 1a 10       	mov    ecx,0x101aa340
1002181a:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10021820:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
10021826:	74 e8                	je     0x10021810
10021828:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
1002182e:	85 c0                	test   eax,eax
10021830:	74 06                	je     0x10021838
10021832:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
10021838:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002183b:	b9 20 a3 1a 10       	mov    ecx,0x101aa320
10021840:	c7 80 60 01 00 00 63 	mov    DWORD PTR [eax+0x160],0x63
10021847:	00 00 00 
1002184a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002184f:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10021855:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
1002185b:	5e                   	pop    esi
1002185c:	c3                   	ret
