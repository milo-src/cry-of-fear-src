
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10068520 <.text+0x67520>:
10068520:	56                   	push   esi
10068521:	8b f1                	mov    esi,ecx
10068523:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10068529:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006852c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10068532:	6a 00                	push   0x0
10068534:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
1006853a:	6a 01                	push   0x1
1006853c:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10068542:	83 c4 0c             	add    esp,0xc
10068545:	c7 04 24 00 00 c8 43 	mov    DWORD PTR [esp],0x43c80000
1006854c:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10068552:	6a 01                	push   0x1
10068554:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1006855a:	6a 01                	push   0x1
1006855c:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10068562:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10068568:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006856e:	83 c4 08             	add    esp,0x8
10068571:	8b ce                	mov    ecx,esi
10068573:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10068576:	c7 04 24 9a 99 19 3e 	mov    DWORD PTR [esp],0x3e19999a
1006857d:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x42aa0000
10068584:	00 aa 42 
10068587:	8b 06                	mov    eax,DWORD PTR [esi]
10068589:	ff 50 08             	call   DWORD PTR [eax+0x8]
1006858c:	c7 46 78 60 6f 06 10 	mov    DWORD PTR [esi+0x78],0x10066f60
10068593:	5e                   	pop    esi
10068594:	c3                   	ret
