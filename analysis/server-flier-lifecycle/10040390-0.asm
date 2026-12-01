
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10040390 <.text+0x3f390>:
10040390:	56                   	push   esi
10040391:	6a 69                	push   0x69
10040393:	6a 5f                	push   0x5f
10040395:	8b f1                	mov    esi,ecx
10040397:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1004039d:	83 c4 08             	add    esp,0x8
100403a0:	50                   	push   eax
100403a1:	6a 00                	push   0x0
100403a3:	83 ec 08             	sub    esp,0x8
100403a6:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100403ad:	3f 
100403ae:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100403b5:	6a 01                	push   0x1
100403b7:	6a 00                	push   0x0
100403b9:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100403bf:	83 c4 08             	add    esp,0x8
100403c2:	8b 04 85 00 23 21 10 	mov    eax,DWORD PTR [eax*4+0x10212300]
100403c9:	50                   	push   eax
100403ca:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100403cd:	6a 02                	push   0x2
100403cf:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100403d5:	e8 16 c6 0b 00       	call   0x100fc9f0
100403da:	83 c4 1c             	add    esp,0x1c
100403dd:	5e                   	pop    esi
100403de:	c3                   	ret
