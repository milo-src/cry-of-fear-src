
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007a670 <.text+0x79670>:
1007a670:	56                   	push   esi
1007a671:	8b f1                	mov    esi,ecx
1007a673:	8b 96 68 01 00 00    	mov    edx,DWORD PTR [esi+0x168]
1007a679:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007a67f:	c7 86 f8 01 00 00 00 	mov    DWORD PTR [esi+0x1f8],0x0
1007a686:	00 00 00 
1007a689:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1007a690:	00 00 00 
1007a693:	80 bc 02 f4 03 00 00 	cmp    BYTE PTR [edx+eax*1+0x3f4],0x0
1007a69a:	00 
1007a69b:	75 1f                	jne    0x1007a6bc
1007a69d:	6a 00                	push   0x0
1007a69f:	6a 05                	push   0x5
1007a6a1:	c6 84 02 f4 03 00 00 	mov    BYTE PTR [edx+eax*1+0x3f4],0x1
1007a6a8:	01 
1007a6a9:	68 40 be 1b 10       	push   0x101bbe40
1007a6ae:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1007a6b4:	e8 57 f1 09 00       	call   0x10119810
1007a6b9:	83 c4 10             	add    esp,0x10
1007a6bc:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1007a6c2:	85 c9                	test   ecx,ecx
1007a6c4:	74 27                	je     0x1007a6ed
1007a6c6:	8b 01                	mov    eax,DWORD PTR [ecx]
1007a6c8:	ff 50 20             	call   DWORD PTR [eax+0x20]
1007a6cb:	85 c0                	test   eax,eax
1007a6cd:	74 1e                	je     0x1007a6ed
1007a6cf:	6a 00                	push   0x0
1007a6d1:	6a 01                	push   0x1
1007a6d3:	68 48 9b 1a 10       	push   0x101a9b48
1007a6d8:	6a 01                	push   0x1
1007a6da:	68 0c be 1b 10       	push   0x101bbe0c
1007a6df:	68 9c bd 1b 10       	push   0x101bbd9c
1007a6e4:	8b ce                	mov    ecx,esi
1007a6e6:	e8 b5 1a 0a 00       	call   0x1011c1a0
1007a6eb:	5e                   	pop    esi
1007a6ec:	c3                   	ret
1007a6ed:	6a 00                	push   0x0
1007a6ef:	6a 01                	push   0x1
1007a6f1:	68 48 9b 1a 10       	push   0x101a9b48
1007a6f6:	6a 01                	push   0x1
1007a6f8:	68 f4 9a 1a 10       	push   0x101a9af4
1007a6fd:	68 9c bd 1b 10       	push   0x101bbd9c
1007a702:	8b ce                	mov    ecx,esi
1007a704:	e8 97 1a 0a 00       	call   0x1011c1a0
1007a709:	5e                   	pop    esi
1007a70a:	c3                   	ret
