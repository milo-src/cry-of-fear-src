
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100664b0 <.text+0x654b0>:
100664b0:	56                   	push   esi
100664b1:	8b f1                	mov    esi,ecx
100664b3:	8b 96 dc 01 00 00    	mov    edx,DWORD PTR [esi+0x1dc]
100664b9:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100664bf:	ff 86 e4 01 00 00    	inc    DWORD PTR [esi+0x1e4]
100664c5:	ff 8c 90 40 25 00 00 	dec    DWORD PTR [eax+edx*4+0x2540]
100664cc:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100664d2:	e8 d9 f9 08 00       	call   0x100f5eb0
100664d7:	6a 0a                	push   0xa
100664d9:	6a 00                	push   0x0
100664db:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100664e1:	83 c4 08             	add    esp,0x8
100664e4:	83 c0 5f             	add    eax,0x5f
100664e7:	50                   	push   eax
100664e8:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100664ee:	6a 00                	push   0x0
100664f0:	83 ec 08             	sub    esp,0x8
100664f3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100664f6:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100664fd:	3f 
100664fe:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10066505:	68 08 08 1b 10       	push   0x101b0808
1006650a:	6a 01                	push   0x1
1006650c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10066512:	e8 d9 64 09 00       	call   0x100fc9f0
10066517:	8b 06                	mov    eax,DWORD PTR [esi]
10066519:	83 c4 18             	add    esp,0x18
1006651c:	8b ce                	mov    ecx,esi
1006651e:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
10066525:	ff 50 08             	call   DWORD PTR [eax+0x8]
10066528:	c7 46 78 e0 5f 06 10 	mov    DWORD PTR [esi+0x78],0x10065fe0
1006652f:	5e                   	pop    esi
10066530:	c3                   	ret
