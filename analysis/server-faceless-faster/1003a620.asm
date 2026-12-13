
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003a620 <.text+0x39620>:
1003a620:	56                   	push   esi
1003a621:	57                   	push   edi
1003a622:	6a 09                	push   0x9
1003a624:	6a 00                	push   0x0
1003a626:	8b f9                	mov    edi,ecx
1003a628:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003a62e:	6a 05                	push   0x5
1003a630:	6a 00                	push   0x0
1003a632:	8d 70 5f             	lea    esi,[eax+0x5f]
1003a635:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003a63b:	83 c4 10             	add    esp,0x10
1003a63e:	83 f8 02             	cmp    eax,0x2
1003a641:	7d 3d                	jge    0x1003a680
1003a643:	56                   	push   esi
1003a644:	6a 00                	push   0x0
1003a646:	83 ec 08             	sub    esp,0x8
1003a649:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003a650:	3f 
1003a651:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003a658:	6a 01                	push   0x1
1003a65a:	6a 00                	push   0x0
1003a65c:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003a662:	83 c4 08             	add    esp,0x8
1003a665:	8b 04 85 8c 22 21 10 	mov    eax,DWORD PTR [eax*4+0x1021228c]
1003a66c:	50                   	push   eax
1003a66d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003a670:	6a 02                	push   0x2
1003a672:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003a678:	e8 73 23 0c 00       	call   0x100fc9f0
1003a67d:	83 c4 1c             	add    esp,0x1c
1003a680:	5f                   	pop    edi
1003a681:	5e                   	pop    esi
1003a682:	c3                   	ret
