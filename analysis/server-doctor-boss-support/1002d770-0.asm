
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002d770 <.text+0x2c770>:
1002d770:	56                   	push   esi
1002d771:	8b f1                	mov    esi,ecx
1002d773:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002d776:	c6 86 6c 03 00 00 01 	mov    BYTE PTR [esi+0x36c],0x1
1002d77d:	83 b8 cc 01 00 00 00 	cmp    DWORD PTR [eax+0x1cc],0x0
1002d784:	74 4e                	je     0x1002d7d4
1002d786:	57                   	push   edi
1002d787:	68 30 21 1a 10       	push   0x101a2130
1002d78c:	6a 00                	push   0x0
1002d78e:	e8 cd ac 0e 00       	call   0x10118460
1002d793:	8b f8                	mov    edi,eax
1002d795:	83 c4 08             	add    esp,0x8
1002d798:	85 ff                	test   edi,edi
1002d79a:	74 37                	je     0x1002d7d3
1002d79c:	8b 17                	mov    edx,DWORD PTR [edi]
1002d79e:	8b cf                	mov    ecx,edi
1002d7a0:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
1002d7a6:	85 c0                	test   eax,eax
1002d7a8:	74 29                	je     0x1002d7d3
1002d7aa:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002d7ad:	51                   	push   ecx
1002d7ae:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1002d7b5:	6a 03                	push   0x3
1002d7b7:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
1002d7bd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002d7c2:	57                   	push   edi
1002d7c3:	57                   	push   edi
1002d7c4:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1002d7ca:	51                   	push   ecx
1002d7cb:	e8 20 48 0d 00       	call   0x10101ff0
1002d7d0:	83 c4 14             	add    esp,0x14
1002d7d3:	5f                   	pop    edi
1002d7d4:	56                   	push   esi
1002d7d5:	e8 26 c1 0e 00       	call   0x10119900
1002d7da:	83 c4 04             	add    esp,0x4
1002d7dd:	5e                   	pop    esi
1002d7de:	c2 08 00             	ret    0x8
