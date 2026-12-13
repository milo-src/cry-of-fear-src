
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10112930 <.text+0x111930>:
10112930:	56                   	push   esi
10112931:	8b f1                	mov    esi,ecx
10112933:	8b 8e 88 01 00 00    	mov    ecx,DWORD PTR [esi+0x188]
10112939:	e8 32 c7 ff ff       	call   0x1010f070
1011293e:	89 86 88 01 00 00    	mov    DWORD PTR [esi+0x188],eax
10112944:	83 b8 e0 00 00 00 00 	cmp    DWORD PTR [eax+0xe0],0x0
1011294b:	75 08                	jne    0x10112955
1011294d:	8b ce                	mov    ecx,esi
1011294f:	5e                   	pop    esi
10112950:	e9 7b 51 f0 ff       	jmp    0x10017ad0
10112955:	8b 06                	mov    eax,DWORD PTR [esi]
10112957:	51                   	push   ecx
10112958:	8b ce                	mov    ecx,esi
1011295a:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10112961:	ff 50 08             	call   DWORD PTR [eax+0x8]
10112964:	5e                   	pop    esi
10112965:	c3                   	ret
