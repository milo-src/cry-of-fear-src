
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f6950 <.text+0xf5950>:
100f6950:	55                   	push   ebp
100f6951:	8b ec                	mov    ebp,esp
100f6953:	8b d1                	mov    edx,ecx
100f6955:	80 ba a4 1e 00 00 00 	cmp    BYTE PTR [edx+0x1ea4],0x0
100f695c:	0f 85 a7 00 00 00    	jne    0x100f6a09
100f6962:	8b 42 04             	mov    eax,DWORD PTR [edx+0x4]
100f6965:	f3 0f 10 80 70 01 00 	movss  xmm0,DWORD PTR [eax+0x170]
100f696c:	00 
100f696d:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
100f6974:	9f                   	lahf
100f6975:	f6 c4 44             	test   ah,0x44
100f6978:	0f 8b 8b 00 00 00    	jnp    0x100f6a09
100f697e:	8b 4d 1c             	mov    ecx,DWORD PTR [ebp+0x1c]
100f6981:	8b 41 34             	mov    eax,DWORD PTR [ecx+0x34]
100f6984:	89 82 1c 02 00 00    	mov    DWORD PTR [edx+0x21c],eax
100f698a:	8b 41 34             	mov    eax,DWORD PTR [ecx+0x34]
100f698d:	48                   	dec    eax
100f698e:	83 f8 08             	cmp    eax,0x8
100f6991:	77 5c                	ja     0x100f69ef
100f6993:	ff 24 85 10 6a 0f 10 	jmp    DWORD PTR [eax*4+0x100f6a10]
100f699a:	f3 0f 10 05 98 68 22 	movss  xmm0,DWORD PTR ds:0x10226898
100f69a1:	10 
100f69a2:	f3 0f 59 45 0c       	mulss  xmm0,DWORD PTR [ebp+0xc]
100f69a7:	eb 4b                	jmp    0x100f69f4
100f69a9:	f3 0f 10 05 9c 68 22 	movss  xmm0,DWORD PTR ds:0x1022689c
100f69b0:	10 
100f69b1:	f3 0f 59 45 0c       	mulss  xmm0,DWORD PTR [ebp+0xc]
100f69b6:	eb 3c                	jmp    0x100f69f4
100f69b8:	f3 0f 10 05 a0 68 22 	movss  xmm0,DWORD PTR ds:0x102268a0
100f69bf:	10 
100f69c0:	f3 0f 59 45 0c       	mulss  xmm0,DWORD PTR [ebp+0xc]
100f69c5:	eb 2d                	jmp    0x100f69f4
100f69c7:	f3 0f 10 05 a8 68 22 	movss  xmm0,DWORD PTR ds:0x102268a8
100f69ce:	10 
100f69cf:	f3 0f 59 45 0c       	mulss  xmm0,DWORD PTR [ebp+0xc]
100f69d4:	eb 1e                	jmp    0x100f69f4
100f69d6:	f3 0f 10 05 a4 68 22 	movss  xmm0,DWORD PTR ds:0x102268a4
100f69dd:	10 
100f69de:	f3 0f 59 45 0c       	mulss  xmm0,DWORD PTR [ebp+0xc]
100f69e3:	eb 0f                	jmp    0x100f69f4
100f69e5:	f3 0f 10 05 98 68 22 	movss  xmm0,DWORD PTR ds:0x10226898
100f69ec:	10 
100f69ed:	eb 05                	jmp    0x100f69f4
100f69ef:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
100f69f4:	ff 75 20             	push   DWORD PTR [ebp+0x20]
100f69f7:	51                   	push   ecx
100f69f8:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100f69fd:	52                   	push   edx
100f69fe:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100f6a01:	e8 3a 4c 02 00       	call   0x1011b640
100f6a06:	83 c4 10             	add    esp,0x10
100f6a09:	5d                   	pop    ebp
100f6a0a:	c2 1c 00             	ret    0x1c
