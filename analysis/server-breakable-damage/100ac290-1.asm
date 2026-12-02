
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ac3bb <.text+0xab3bb>:
100ac3bb:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
100ac3be:	85 c0                	test   eax,eax
100ac3c0:	74 3d                	je     0x100ac3ff
100ac3c2:	f3 0f 10 45 e0       	movss  xmm0,DWORD PTR [ebp-0x20]
100ac3c7:	48                   	dec    eax
100ac3c8:	56                   	push   esi
100ac3c9:	6a 00                	push   0x0
100ac3cb:	83 ec 08             	sub    esp,0x8
100ac3ce:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100ac3d5:	3f 
100ac3d6:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ac3db:	50                   	push   eax
100ac3dc:	6a 00                	push   0x0
100ac3de:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100ac3e4:	83 c4 08             	add    esp,0x8
100ac3e7:	8b 44 85 e4          	mov    eax,DWORD PTR [ebp+eax*4-0x1c]
100ac3eb:	50                   	push   eax
100ac3ec:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100ac3ef:	6a 02                	push   0x2
100ac3f1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ac3f7:	e8 f4 05 05 00       	call   0x100fc9f0
100ac3fc:	83 c4 1c             	add    esp,0x1c
100ac3ff:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100ac402:	5f                   	pop    edi
100ac403:	5e                   	pop    esi
100ac404:	33 cd                	xor    ecx,ebp
100ac406:	5b                   	pop    ebx
100ac407:	e8 a7 17 09 00       	call   0x1013dbb3
100ac40c:	8b e5                	mov    esp,ebp
100ac40e:	5d                   	pop    ebp
100ac40f:	c3                   	ret
