
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ec647 <.text+0xeb647>:
100ec647:	80 bf e0 21 00 00 00 	cmp    BYTE PTR [edi+0x21e0],0x0
100ec64e:	8b c1                	mov    eax,ecx
100ec650:	74 3e                	je     0x100ec690
100ec652:	83 b9 c4 01 00 00 03 	cmp    DWORD PTR [ecx+0x1c4],0x3
100ec659:	7d 35                	jge    0x100ec690
100ec65b:	6a 64                	push   0x64
100ec65d:	6a 00                	push   0x0
100ec65f:	83 ec 08             	sub    esp,0x8
100ec662:	c6 87 e0 21 00 00 00 	mov    BYTE PTR [edi+0x21e0],0x0
100ec669:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ec670:	3f 
100ec671:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100ec678:	68 2c 8f 1a 10       	push   0x101a8f2c
100ec67d:	6a 02                	push   0x2
100ec67f:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100ec685:	e8 66 03 01 00       	call   0x100fc9f0
100ec68a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100ec68d:	83 c4 1c             	add    esp,0x1c
100ec690:	80 bf a8 05 00 00 00 	cmp    BYTE PTR [edi+0x5a8],0x0
100ec697:	74 10                	je     0x100ec6a9
100ec699:	83 b8 c4 01 00 00 03 	cmp    DWORD PTR [eax+0x1c4],0x3
100ec6a0:	7d 07                	jge    0x100ec6a9
100ec6a2:	c6 87 a8 05 00 00 00 	mov    BYTE PTR [edi+0x5a8],0x0
