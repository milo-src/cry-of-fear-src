
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f8552 <.text+0xf7552>:
100f8552:	8b cb                	mov    ecx,ebx
100f8554:	e8 67 99 ff ff       	call   0x100f1ec0
100f8559:	8b 8b 0c 23 00 00    	mov    ecx,DWORD PTR [ebx+0x230c]
100f855f:	85 c9                	test   ecx,ecx
100f8561:	74 14                	je     0x100f8577
100f8563:	8b 01                	mov    eax,DWORD PTR [ecx]
100f8565:	51                   	push   ecx
100f8566:	c7 04 24 00 00 40 40 	mov    DWORD PTR [esp],0x40400000
100f856d:	6a 02                	push   0x2
100f856f:	53                   	push   ebx
100f8570:	53                   	push   ebx
100f8571:	ff 90 e8 00 00 00    	call   DWORD PTR [eax+0xe8]
100f8577:	8d b3 14 25 00 00    	lea    esi,[ebx+0x2514]
100f857d:	bf 06 00 00 00       	mov    edi,0x6
