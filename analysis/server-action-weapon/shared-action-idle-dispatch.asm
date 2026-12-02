
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011da74 <.text+0x11ca74>:
1011da74:	8b 07                	mov    eax,DWORD PTR [edi]
1011da76:	8b cf                	mov    ecx,edi
1011da78:	ff 90 cc 01 00 00    	call   DWORD PTR [eax+0x1cc]
1011da7e:	85 c0                	test   eax,eax
1011da80:	74 13                	je     0x1011da95
1011da82:	83 bf 68 01 00 00 11 	cmp    DWORD PTR [edi+0x168],0x11
1011da89:	75 0a                	jne    0x1011da95
1011da8b:	8b 07                	mov    eax,DWORD PTR [edi]
1011da8d:	8b cf                	mov    ecx,edi
1011da8f:	ff 90 c4 01 00 00    	call   DWORD PTR [eax+0x1c4]
1011da95:	5f                   	pop    edi
1011da96:	5e                   	pop    esi
1011da97:	5b                   	pop    ebx
1011da98:	8b e5                	mov    esp,ebp
1011da9a:	5d                   	pop    ebp
1011da9b:	c3                   	ret
