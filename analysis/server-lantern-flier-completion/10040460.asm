
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10040460 <.text+0x3f460>:
10040460:	56                   	push   esi
10040461:	6a 69                	push   0x69
10040463:	6a 5f                	push   0x5f
10040465:	8b f1                	mov    esi,ecx
10040467:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1004046d:	83 c4 08             	add    esp,0x8
10040470:	50                   	push   eax
10040471:	6a 00                	push   0x0
10040473:	83 ec 08             	sub    esp,0x8
10040476:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1004047d:	3f 
1004047e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10040485:	6a 01                	push   0x1
10040487:	6a 00                	push   0x0
10040489:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1004048f:	83 c4 08             	add    esp,0x8
10040492:	8b 04 85 f4 22 21 10 	mov    eax,DWORD PTR [eax*4+0x102122f4]
10040499:	50                   	push   eax
1004049a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004049d:	6a 02                	push   0x2
1004049f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100404a5:	e8 46 c5 0b 00       	call   0x100fc9f0
100404aa:	83 c4 1c             	add    esp,0x1c
100404ad:	5e                   	pop    esi
100404ae:	c3                   	ret
