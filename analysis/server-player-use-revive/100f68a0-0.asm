
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f68a0 <.text+0xf58a0>:
100f68a0:	56                   	push   esi
100f68a1:	8b f1                	mov    esi,ecx
100f68a3:	57                   	push   edi
100f68a4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f68a7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100f68ad:	6a 00                	push   0x0
100f68af:	ff 35 28 66 22 10    	push   DWORD PTR ds:0x10226628
100f68b5:	6a 01                	push   0x1
100f68b7:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100f68bd:	6a 01                	push   0x1
100f68bf:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100f68c5:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100f68cb:	83 c4 14             	add    esp,0x14
100f68ce:	85 c9                	test   ecx,ecx
100f68d0:	74 4f                	je     0x100f6921
100f68d2:	8b 01                	mov    eax,DWORD PTR [ecx]
100f68d4:	ff 50 20             	call   DWORD PTR [eax+0x20]
100f68d7:	85 c0                	test   eax,eax
100f68d9:	74 46                	je     0x100f6921
100f68db:	8d 8e 98 26 00 00    	lea    ecx,[esi+0x2698]
100f68e1:	e8 9a 0e f2 ff       	call   0x10017780
100f68e6:	85 c0                	test   eax,eax
100f68e8:	74 37                	je     0x100f6921
100f68ea:	8d 8e 98 26 00 00    	lea    ecx,[esi+0x2698]
100f68f0:	e8 ab 0e f2 ff       	call   0x100177a0
100f68f5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100f68f8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100f68fe:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100f6904:	50                   	push   eax
100f6905:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100f690b:	83 c4 08             	add    esp,0x8
100f690e:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100f6914:	5f                   	pop    edi
100f6915:	c7 86 14 28 00 00 01 	mov    DWORD PTR [esi+0x2814],0x1
100f691c:	00 00 00 
100f691f:	5e                   	pop    esi
100f6920:	c3                   	ret
100f6921:	68 ff 00 00 00       	push   0xff
100f6926:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100f692c:	83 c4 04             	add    esp,0x4
100f692f:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100f6935:	5f                   	pop    edi
100f6936:	c7 86 14 28 00 00 01 	mov    DWORD PTR [esi+0x2814],0x1
100f693d:	00 00 00 
100f6940:	5e                   	pop    esi
100f6941:	c3                   	ret
