
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10072710 <.text+0x71710>:
10072710:	ff 15 d4 26 1b 10    	call   DWORD PTR ds:0x101b26d4
10072716:	85 c0                	test   eax,eax
10072718:	74 1c                	je     0x10072736
1007271a:	83 3d 80 d2 18 10 00 	cmp    DWORD PTR ds:0x1018d280,0x0
10072721:	74 13                	je     0x10072736
10072723:	ff 15 d4 26 1b 10    	call   DWORD PTR ds:0x101b26d4
10072729:	8b 0d 80 d2 18 10    	mov    ecx,DWORD PTR ds:0x1018d280
1007272f:	3b 08                	cmp    ecx,DWORD PTR [eax]
10072731:	74 03                	je     0x10072736
10072733:	b0 01                	mov    al,0x1
10072735:	c3                   	ret
10072736:	32 c0                	xor    al,al
10072738:	c3                   	ret
