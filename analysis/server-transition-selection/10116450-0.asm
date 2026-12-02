
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10116450 <.text+0x115450>:
10116450:	55                   	push   ebp
10116451:	8b ec                	mov    ebp,esp
10116453:	57                   	push   edi
10116454:	8b f9                	mov    edi,ecx
10116456:	8b 0f                	mov    ecx,DWORD PTR [edi]
10116458:	85 c9                	test   ecx,ecx
1011645a:	74 29                	je     0x10116485
1011645c:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1011645f:	85 c0                	test   eax,eax
10116461:	78 22                	js     0x10116485
10116463:	3b 41 20             	cmp    eax,DWORD PTR [ecx+0x20]
10116466:	7f 1d                	jg     0x10116485
10116468:	8b 51 28             	mov    edx,DWORD PTR [ecx+0x28]
1011646b:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
1011646e:	56                   	push   esi
1011646f:	8d 34 40             	lea    esi,[eax+eax*2]
10116472:	09 4c f2 10          	or     DWORD PTR [edx+esi*8+0x10],ecx
10116476:	8b 0f                	mov    ecx,DWORD PTR [edi]
10116478:	8b 41 28             	mov    eax,DWORD PTR [ecx+0x28]
1011647b:	8b 44 f0 10          	mov    eax,DWORD PTR [eax+esi*8+0x10]
1011647f:	5e                   	pop    esi
10116480:	5f                   	pop    edi
10116481:	5d                   	pop    ebp
10116482:	c2 08 00             	ret    0x8
10116485:	33 c0                	xor    eax,eax
10116487:	5f                   	pop    edi
10116488:	5d                   	pop    ebp
10116489:	c2 08 00             	ret    0x8
