
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a97e0 <.text+0xa87e0>:
100a97e0:	55                   	push   ebp
100a97e1:	8b ec                	mov    ebp,esp
100a97e3:	56                   	push   esi
100a97e4:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100a97e7:	8b f1                	mov    esi,ecx
100a97e9:	8d 8e e4 00 00 00    	lea    ecx,[esi+0xe4]
100a97ef:	e8 4c df f6 ff       	call   0x10017740
100a97f4:	8b 06                	mov    eax,DWORD PTR [esi]
100a97f6:	51                   	push   ecx
100a97f7:	8b ce                	mov    ecx,esi
100a97f9:	c7 46 78 10 c0 09 10 	mov    DWORD PTR [esi+0x78],0x1009c010
100a9800:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a9807:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a980a:	5e                   	pop    esi
100a980b:	5d                   	pop    ebp
100a980c:	c2 10 00             	ret    0x10
