
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100742f0 <.text+0x732f0>:
100742f0:	56                   	push   esi
100742f1:	8b f1                	mov    esi,ecx
100742f3:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
100742f9:	83 f8 01             	cmp    eax,0x1
100742fc:	0f 84 b0 00 00 00    	je     0x100743b2
10074302:	83 f8 03             	cmp    eax,0x3
10074305:	0f 84 a7 00 00 00    	je     0x100743b2
1007430b:	83 f8 04             	cmp    eax,0x4
1007430e:	0f 84 9e 00 00 00    	je     0x100743b2
10074314:	83 e8 00             	sub    eax,0x0
10074317:	74 51                	je     0x1007436a
10074319:	83 e8 02             	sub    eax,0x2
1007431c:	0f 85 8a 00 00 00    	jne    0x100743ac
10074322:	68 a0 a9 1b 10       	push   0x101ba9a0
10074327:	e8 04 10 00 00       	call   0x10075330
1007432c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007432f:	6a 64                	push   0x64
10074331:	6a 00                	push   0x0
10074333:	83 ec 08             	sub    esp,0x8
10074336:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007433d:	3f 
1007433e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074345:	68 10 a9 1b 10       	push   0x101ba910
1007434a:	6a 04                	push   0x4
1007434c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074352:	e8 99 86 08 00       	call   0x100fc9f0
10074357:	83 c4 1c             	add    esp,0x1c
1007435a:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
10074361:	00 00 00 
10074364:	5e                   	pop    esi
10074365:	e9 c6 fc ff ff       	jmp    0x10074030
1007436a:	68 60 a9 1b 10       	push   0x101ba960
1007436f:	e8 bc 0f 00 00       	call   0x10075330
10074374:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074377:	6a 64                	push   0x64
10074379:	6a 00                	push   0x0
1007437b:	83 ec 08             	sub    esp,0x8
1007437e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074385:	3f 
10074386:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007438d:	68 10 a9 1b 10       	push   0x101ba910
10074392:	6a 04                	push   0x4
10074394:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007439a:	e8 51 86 08 00       	call   0x100fc9f0
1007439f:	c7 86 00 01 00 00 04 	mov    DWORD PTR [esi+0x100],0x4
100743a6:	00 00 00 
100743a9:	83 c4 1c             	add    esp,0x1c
100743ac:	5e                   	pop    esi
100743ad:	e9 7e fc ff ff       	jmp    0x10074030
100743b2:	5e                   	pop    esi
100743b3:	c3                   	ret
