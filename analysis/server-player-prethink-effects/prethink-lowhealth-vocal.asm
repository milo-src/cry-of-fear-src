
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100efad2 <.text+0xeead2>:
100efad2:	8b ce                	mov    ecx,esi
100efad4:	e8 47 70 ff ff       	call   0x100e6b20
100efad9:	6a 1e                	push   0x1e
100efadb:	6a 0a                	push   0xa
100efadd:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100efae3:	83 c4 08             	add    esp,0x8
100efae6:	66 0f 6e c0          	movd   xmm0,eax
100efaea:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100efaef:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100efaf2:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100efaf6:	f3 0f 11 86 cc 21 00 	movss  DWORD PTR [esi+0x21cc],xmm0
100efafd:	00 
100efafe:	eb 41                	jmp    0x100efb41
