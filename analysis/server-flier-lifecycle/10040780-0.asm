
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10040780 <.text+0x3f780>:
10040780:	56                   	push   esi
10040781:	6a 69                	push   0x69
10040783:	6a 5f                	push   0x5f
10040785:	8b f1                	mov    esi,ecx
10040787:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1004078d:	83 c4 08             	add    esp,0x8
10040790:	50                   	push   eax
10040791:	6a 00                	push   0x0
10040793:	83 ec 08             	sub    esp,0x8
10040796:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1004079d:	3f 
1004079e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100407a5:	6a 00                	push   0x0
100407a7:	6a 00                	push   0x0
100407a9:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100407af:	83 c4 08             	add    esp,0x8
100407b2:	8b 04 85 0c 23 21 10 	mov    eax,DWORD PTR [eax*4+0x1021230c]
100407b9:	50                   	push   eax
100407ba:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100407bd:	6a 02                	push   0x2
100407bf:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100407c5:	e8 26 c2 0b 00       	call   0x100fc9f0
100407ca:	83 c4 1c             	add    esp,0x1c
100407cd:	5e                   	pop    esi
100407ce:	c3                   	ret
