
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100af810 <.text+0xae810>:
100af810:	55                   	push   ebp
100af811:	8b ec                	mov    ebp,esp
100af813:	51                   	push   ecx
100af814:	68 18 88 1a 10       	push   0x101a8818
100af819:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
100af81f:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
100af822:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
100af827:	83 c4 04             	add    esp,0x4
100af82a:	a3 fc 2e 22 10       	mov    ds:0x10222efc,eax
100af82f:	83 f8 01             	cmp    eax,0x1
100af832:	7d 07                	jge    0x100af83b
100af834:	b8 01 00 00 00       	mov    eax,0x1
100af839:	eb 0a                	jmp    0x100af845
100af83b:	b9 04 00 00 00       	mov    ecx,0x4
100af840:	3b c1                	cmp    eax,ecx
100af842:	0f 4f c1             	cmovg  eax,ecx
100af845:	50                   	push   eax
100af846:	68 fc d9 1c 10       	push   0x101cd9fc
100af84b:	6a 01                	push   0x1
100af84d:	a3 28 67 22 10       	mov    ds:0x10226728,eax
100af852:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
