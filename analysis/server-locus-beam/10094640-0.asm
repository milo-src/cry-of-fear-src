
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10094640 <.text+0x93640>:
10094640:	55                   	push   ebp
10094641:	8b ec                	mov    ebp,esp
10094643:	56                   	push   esi
10094644:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10094647:	8b f1                	mov    esi,ecx
10094649:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1009464c:	8b 82 4c 01 00 00    	mov    eax,DWORD PTR [edx+0x14c]
10094652:	25 f0 00 00 00       	and    eax,0xf0
10094657:	83 c8 02             	or     eax,0x2
1009465a:	89 82 4c 01 00 00    	mov    DWORD PTR [edx+0x14c],eax
10094660:	e8 5b 79 00 00       	call   0x1009bfc0
10094665:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10094668:	8b ce                	mov    ecx,esi
1009466a:	e8 11 78 00 00       	call   0x1009be80
1009466f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10094672:	8b ce                	mov    ecx,esi
10094674:	81 a0 2c 01 00 00 ff 	and    DWORD PTR [eax+0x12c],0xfff
1009467b:	0f 00 00 
1009467e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10094681:	81 a0 10 01 00 00 ff 	and    DWORD PTR [eax+0x110],0xfff
10094688:	0f 00 00 
1009468b:	e8 50 5a 00 00       	call   0x1009a0e0
10094690:	5e                   	pop    esi
10094691:	5d                   	pop    ebp
10094692:	c2 08 00             	ret    0x8
