
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005d330 <.text+0x5c330>:
1005d330:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005d335:	ba 50 4d 1b 10       	mov    edx,0x101b4d50
1005d33a:	56                   	push   esi
1005d33b:	8b f1                	mov    esi,ecx
1005d33d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
1005d343:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005d346:	89 10                	mov    DWORD PTR [eax],edx
1005d348:	8b 06                	mov    eax,DWORD PTR [esi]
1005d34a:	ff 50 30             	call   DWORD PTR [eax+0x30]
1005d34d:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
1005d353:	c7 86 68 01 00 00 0c 	mov    DWORD PTR [esi+0x168],0xc
1005d35a:	00 00 00 
1005d35d:	85 c9                	test   ecx,ecx
1005d35f:	74 10                	je     0x1005d371
1005d361:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005d366:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1005d36c:	03 c1                	add    eax,ecx
1005d36e:	50                   	push   eax
1005d36f:	eb 05                	jmp    0x1005d376
1005d371:	68 64 4d 1b 10       	push   0x101b4d64
1005d376:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005d379:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005d37f:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1005d385:	83 c4 08             	add    esp,0x8
1005d388:	c7 86 e4 01 00 00 ff 	mov    DWORD PTR [esi+0x1e4],0xffffffff
1005d38f:	ff ff ff 
1005d392:	8b ce                	mov    ecx,esi
1005d394:	e8 b7 fd 0b 00       	call   0x1011d150
1005d399:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
1005d3a0:	75 26                	jne    0x1005d3c8
1005d3a2:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
1005d3a6:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
1005d3ad:	00 00 00 
1005d3b0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005d3b5:	b9 90 4d 1b 10       	mov    ecx,0x101b4d90
1005d3ba:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1005d3c0:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
1005d3c6:	74 e8                	je     0x1005d3b0
1005d3c8:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
1005d3ce:	85 c0                	test   eax,eax
1005d3d0:	74 06                	je     0x1005d3d8
1005d3d2:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
1005d3d8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005d3db:	b9 64 4d 1b 10       	mov    ecx,0x101b4d64
1005d3e0:	c7 80 60 01 00 00 63 	mov    DWORD PTR [eax+0x160],0x63
1005d3e7:	00 00 00 
1005d3ea:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005d3ef:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1005d3f5:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
1005d3fb:	5e                   	pop    esi
1005d3fc:	c3                   	ret
