
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10087640 <.text+0x86640>:
10087640:	55                   	push   ebp
10087641:	8b ec                	mov    ebp,esp
10087643:	56                   	push   esi
10087644:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10087647:	57                   	push   edi
10087648:	8b f9                	mov    edi,ecx
1008764a:	85 f6                	test   esi,esi
1008764c:	74 4c                	je     0x1008769a
1008764e:	8b 06                	mov    eax,DWORD PTR [esi]
10087650:	8b ce                	mov    ecx,esi
10087652:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10087658:	85 c0                	test   eax,eax
1008765a:	74 3e                	je     0x1008769a
1008765c:	83 bf 84 03 00 00 00 	cmp    DWORD PTR [edi+0x384],0x0
10087663:	75 35                	jne    0x1008769a
10087665:	c7 87 7c 03 00 00 00 	mov    DWORD PTR [edi+0x37c],0x0
1008766c:	00 00 00 
1008766f:	c7 87 80 03 00 00 00 	mov    DWORD PTR [edi+0x380],0x0
10087676:	00 00 00 
10087679:	ff 76 04             	push   DWORD PTR [esi+0x4]
1008767c:	e8 5f af f8 ff       	call   0x100125e0
10087681:	83 c4 04             	add    esp,0x4
10087684:	89 87 84 03 00 00    	mov    DWORD PTR [edi+0x384],eax
1008768a:	8b c8                	mov    ecx,eax
1008768c:	6a 00                	push   0x0
1008768e:	e8 5d 79 05 00       	call   0x100deff0
10087693:	8b cf                	mov    ecx,edi
10087695:	e8 d6 ec ff ff       	call   0x10086370
1008769a:	5f                   	pop    edi
1008769b:	5e                   	pop    esi
1008769c:	5d                   	pop    ebp
1008769d:	c2 10 00             	ret    0x10
