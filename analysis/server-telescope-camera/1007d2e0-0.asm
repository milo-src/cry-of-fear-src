
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007d2e0 <.text+0x7c2e0>:
1007d2e0:	55                   	push   ebp
1007d2e1:	8b ec                	mov    ebp,esp
1007d2e3:	83 ec 18             	sub    esp,0x18
1007d2e6:	56                   	push   esi
1007d2e7:	8b f1                	mov    esi,ecx
1007d2e9:	8b 06                	mov    eax,DWORD PTR [esi]
1007d2eb:	ff 50 30             	call   DWORD PTR [eax+0x30]
1007d2ee:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007d2f1:	68 a0 82 1b 10       	push   0x101b82a0
1007d2f6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007d2fc:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1007d302:	8d 45 f4             	lea    eax,[ebp-0xc]
1007d305:	c7 45 f4 00 00 80 41 	mov    DWORD PTR [ebp-0xc],0x41800000
1007d30c:	50                   	push   eax
1007d30d:	8d 45 e8             	lea    eax,[ebp-0x18]
1007d310:	c7 45 f8 00 00 80 41 	mov    DWORD PTR [ebp-0x8],0x41800000
1007d317:	50                   	push   eax
1007d318:	ff 76 04             	push   DWORD PTR [esi+0x4]
1007d31b:	c7 45 fc 00 00 10 42 	mov    DWORD PTR [ebp-0x4],0x42100000
1007d322:	c7 45 e8 00 00 80 c1 	mov    DWORD PTR [ebp-0x18],0xc1800000
1007d329:	c7 45 ec 00 00 80 c1 	mov    DWORD PTR [ebp-0x14],0xc1800000
1007d330:	c7 45 f0 00 00 10 c2 	mov    DWORD PTR [ebp-0x10],0xc2100000
1007d337:	e8 f4 cc 09 00       	call   0x1011a030
1007d33c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007d33f:	83 c4 14             	add    esp,0x14
1007d342:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1007d349:	00 00 00 
1007d34c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007d34f:	c7 80 08 01 00 00 08 	mov    DWORD PTR [eax+0x108],0x8
1007d356:	00 00 00 
1007d359:	c7 86 1c 03 00 00 ff 	mov    DWORD PTR [esi+0x31c],0xffffffff
1007d360:	ff ff ff 
1007d363:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
1007d36a:	00 00 00 
1007d36d:	5e                   	pop    esi
1007d36e:	8b e5                	mov    esp,ebp
1007d370:	5d                   	pop    ebp
1007d371:	c3                   	ret
