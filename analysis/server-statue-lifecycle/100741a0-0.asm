
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100741a0 <.text+0x731a0>:
100741a0:	55                   	push   ebp
100741a1:	8b ec                	mov    ebp,esp
100741a3:	56                   	push   esi
100741a4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100741a7:	ba dc a8 1b 10       	mov    edx,0x101ba8dc
100741ac:	57                   	push   edi
100741ad:	8b f9                	mov    edi,ecx
100741af:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100741b2:	8a 08                	mov    cl,BYTE PTR [eax]
100741b4:	3a 0a                	cmp    cl,BYTE PTR [edx]
100741b6:	75 1a                	jne    0x100741d2
100741b8:	84 c9                	test   cl,cl
100741ba:	74 12                	je     0x100741ce
100741bc:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
100741bf:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
100741c2:	75 0e                	jne    0x100741d2
100741c4:	83 c0 02             	add    eax,0x2
100741c7:	83 c2 02             	add    edx,0x2
100741ca:	84 c9                	test   cl,cl
100741cc:	75 e4                	jne    0x100741b2
100741ce:	33 c0                	xor    eax,eax
100741d0:	eb 05                	jmp    0x100741d7
100741d2:	1b c0                	sbb    eax,eax
100741d4:	83 c8 01             	or     eax,0x1
100741d7:	85 c0                	test   eax,eax
100741d9:	75 1e                	jne    0x100741f9
100741db:	ff 76 08             	push   DWORD PTR [esi+0x8]
100741de:	e8 7b 73 0f 00       	call   0x1016b55e
100741e3:	83 c4 04             	add    esp,0x4
100741e6:	89 87 00 01 00 00    	mov    DWORD PTR [edi+0x100],eax
100741ec:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100741f3:	5f                   	pop    edi
100741f4:	5e                   	pop    esi
100741f5:	5d                   	pop    ebp
100741f6:	c2 04 00             	ret    0x4
100741f9:	56                   	push   esi
100741fa:	8b cf                	mov    ecx,edi
100741fc:	e8 9f 99 f9 ff       	call   0x1000dba0
10074201:	5f                   	pop    edi
10074202:	5e                   	pop    esi
10074203:	5d                   	pop    ebp
10074204:	c2 04 00             	ret    0x4
