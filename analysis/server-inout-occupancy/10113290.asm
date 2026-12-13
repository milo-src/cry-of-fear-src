
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10113290 <.text+0x112290>:
10113290:	55                   	push   ebp
10113291:	8b ec                	mov    ebp,esp
10113293:	56                   	push   esi
10113294:	57                   	push   edi
10113295:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10113298:	8b f1                	mov    esi,ecx
1011329a:	ff 77 04             	push   DWORD PTR [edi+0x4]
1011329d:	e8 9e 69 ff ff       	call   0x10109c40
101132a2:	85 c0                	test   eax,eax
101132a4:	74 33                	je     0x101132d9
101132a6:	8b 8e 88 01 00 00    	mov    ecx,DWORD PTR [esi+0x188]
101132ac:	57                   	push   edi
101132ad:	e8 ce 5a ff ff       	call   0x10108d80
101132b2:	0f 57 c0             	xorps  xmm0,xmm0
101132b5:	89 86 88 01 00 00    	mov    DWORD PTR [esi+0x188],eax
101132bb:	0f 2f 46 58          	comiss xmm0,DWORD PTR [esi+0x58]
101132bf:	72 18                	jb     0x101132d9
101132c1:	83 b8 e0 00 00 00 00 	cmp    DWORD PTR [eax+0xe0],0x0
101132c8:	74 0f                	je     0x101132d9
101132ca:	8b 06                	mov    eax,DWORD PTR [esi]
101132cc:	51                   	push   ecx
101132cd:	8b ce                	mov    ecx,esi
101132cf:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
101132d6:	ff 50 08             	call   DWORD PTR [eax+0x8]
101132d9:	5f                   	pop    edi
101132da:	5e                   	pop    esi
101132db:	5d                   	pop    ebp
101132dc:	c2 04 00             	ret    0x4
