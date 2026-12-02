
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008cee0 <.text+0x8bee0>:
1008cee0:	55                   	push   ebp
1008cee1:	8b ec                	mov    ebp,esp
1008cee3:	81 ec 14 0c 00 00    	sub    esp,0xc14
1008cee9:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1008ceee:	33 c5                	xor    eax,ebp
1008cef0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1008cef3:	56                   	push   esi
1008cef4:	57                   	push   edi
1008cef5:	8b f9                	mov    edi,ecx
1008cef7:	89 bd 18 f4 ff ff    	mov    DWORD PTR [ebp-0xbe8],edi
1008cefd:	ff 15 c8 57 54 10    	call   DWORD PTR ds:0x105457c8
1008cf03:	89 47 30             	mov    DWORD PTR [edi+0x30],eax
1008cf06:	85 c0                	test   eax,eax
1008cf08:	0f 84 ed 04 00 00    	je     0x1008d3fb
