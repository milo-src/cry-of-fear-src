
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011c090 <.text+0x11b090>:
1011c090:	55                   	push   ebp
1011c091:	8b ec                	mov    ebp,esp
1011c093:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1011c096:	85 c9                	test   ecx,ecx
1011c098:	75 11                	jne    0x1011c0ab
1011c09a:	c7 45 0c 04 00 00 00 	mov    DWORD PTR [ebp+0xc],0x4
1011c0a1:	89 4d 08             	mov    DWORD PTR [ebp+0x8],ecx
1011c0a4:	5d                   	pop    ebp
1011c0a5:	ff 25 b0 30 22 10    	jmp    DWORD PTR ds:0x102230b0
1011c0ab:	8b 01                	mov    eax,DWORD PTR [ecx]
1011c0ad:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1011c0b0:	ff 90 a4 00 00 00    	call   DWORD PTR [eax+0xa4]
1011c0b6:	5d                   	pop    ebp
1011c0b7:	c3                   	ret
