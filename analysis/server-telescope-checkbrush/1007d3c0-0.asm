
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007d3c0 <.text+0x7c3c0>:
1007d3c0:	55                   	push   ebp
1007d3c1:	8b ec                	mov    ebp,esp
1007d3c3:	56                   	push   esi
1007d3c4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1007d3c7:	57                   	push   edi
1007d3c8:	8b f9                	mov    edi,ecx
1007d3ca:	85 f6                	test   esi,esi
1007d3cc:	74 53                	je     0x1007d421
1007d3ce:	8b 06                	mov    eax,DWORD PTR [esi]
1007d3d0:	8b ce                	mov    ecx,esi
1007d3d2:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1007d3d8:	85 c0                	test   eax,eax
1007d3da:	74 45                	je     0x1007d421
1007d3dc:	ff 76 04             	push   DWORD PTR [esi+0x4]
1007d3df:	e8 fc 51 f9 ff       	call   0x100125e0
1007d3e4:	83 c4 04             	add    esp,0x4
1007d3e7:	85 c0                	test   eax,eax
1007d3e9:	74 36                	je     0x1007d421
1007d3eb:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007d3ee:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
1007d3f4:	85 c9                	test   ecx,ecx
1007d3f6:	74 29                	je     0x1007d421
1007d3f8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007d3fd:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1007d403:	03 c1                	add    eax,ecx
1007d405:	50                   	push   eax
1007d406:	6a 00                	push   0x0
1007d408:	e8 83 b1 09 00       	call   0x10118590
1007d40d:	83 c4 08             	add    esp,0x8
1007d410:	85 c0                	test   eax,eax
1007d412:	74 0d                	je     0x1007d421
1007d414:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d417:	c7 80 68 01 00 00 00 	mov    DWORD PTR [eax+0x168],0x3f800000
1007d41e:	00 80 3f 
1007d421:	5f                   	pop    edi
1007d422:	5e                   	pop    esi
1007d423:	5d                   	pop    ebp
1007d424:	c2 10 00             	ret    0x10
