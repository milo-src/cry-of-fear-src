
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100418a0 <.text+0x408a0>:
100418a0:	56                   	push   esi
100418a1:	6a 05                	push   0x5
100418a3:	6a 00                	push   0x0
100418a5:	8b f1                	mov    esi,ecx
100418a7:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100418ad:	83 c4 08             	add    esp,0x8
100418b0:	83 f8 02             	cmp    eax,0x2
100418b3:	7d 4a                	jge    0x100418ff
100418b5:	6a 69                	push   0x69
100418b7:	6a 5f                	push   0x5f
100418b9:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100418bf:	83 c4 08             	add    esp,0x8
100418c2:	50                   	push   eax
100418c3:	6a 00                	push   0x0
100418c5:	83 ec 08             	sub    esp,0x8
100418c8:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100418cf:	3f 
100418d0:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100418d7:	6a 00                	push   0x0
100418d9:	6a 00                	push   0x0
100418db:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100418e1:	83 c4 08             	add    esp,0x8
100418e4:	8b 04 85 08 23 21 10 	mov    eax,DWORD PTR [eax*4+0x10212308]
100418eb:	50                   	push   eax
100418ec:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100418ef:	6a 02                	push   0x2
100418f1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100418f7:	e8 f4 b0 0b 00       	call   0x100fc9f0
100418fc:	83 c4 1c             	add    esp,0x1c
100418ff:	5e                   	pop    esi
10041900:	c3                   	ret
