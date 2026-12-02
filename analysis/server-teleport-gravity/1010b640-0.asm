
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010b640 <.text+0x10a640>:
1010b640:	55                   	push   ebp
1010b641:	8b ec                	mov    ebp,esp
1010b643:	56                   	push   esi
1010b644:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010b647:	57                   	push   edi
1010b648:	8b f9                	mov    edi,ecx
1010b64a:	8b ce                	mov    ecx,esi
1010b64c:	8b 06                	mov    eax,DWORD PTR [esi]
1010b64e:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1010b654:	85 c0                	test   eax,eax
1010b656:	74 12                	je     0x1010b66a
1010b658:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010b65b:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1010b65e:	8b 80 1c 01 00 00    	mov    eax,DWORD PTR [eax+0x11c]
1010b664:	89 81 1c 01 00 00    	mov    DWORD PTR [ecx+0x11c],eax
1010b66a:	5f                   	pop    edi
1010b66b:	5e                   	pop    esi
1010b66c:	5d                   	pop    ebp
1010b66d:	c2 04 00             	ret    0x4
