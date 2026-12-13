
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10052ac0 <.text+0x51ac0>:
10052ac0:	55                   	push   ebp
10052ac1:	8b ec                	mov    ebp,esp
10052ac3:	83 ec 0c             	sub    esp,0xc
10052ac6:	56                   	push   esi
10052ac7:	6a 00                	push   0x0
10052ac9:	68 ff 00 00 00       	push   0xff
10052ace:	83 ec 08             	sub    esp,0x8
10052ad1:	c7 45 f4 00 00 00 43 	mov    DWORD PTR [ebp-0xc],0x43000000
10052ad8:	8b f1                	mov    esi,ecx
10052ada:	c7 45 f8 00 00 00 43 	mov    DWORD PTR [ebp-0x8],0x43000000
10052ae1:	8d 45 f4             	lea    eax,[ebp-0xc]
10052ae4:	c7 45 fc 00 00 00 43 	mov    DWORD PTR [ebp-0x4],0x43000000
10052aeb:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10052af2:	00 
10052af3:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
10052afa:	50                   	push   eax
10052afb:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10052b01:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
10052b08:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
10052b0f:	00 00 00 
10052b12:	c7 86 40 01 00 00 00 	mov    DWORD PTR [esi+0x140],0x0
10052b19:	00 00 00 
10052b1c:	e8 df 70 0c 00       	call   0x10119c00
10052b21:	8b 06                	mov    eax,DWORD PTR [esi]
10052b23:	83 c4 18             	add    esp,0x18
10052b26:	80 be 00 02 00 00 00 	cmp    BYTE PTR [esi+0x200],0x0
10052b2d:	8b ce                	mov    ecx,esi
10052b2f:	6a 00                	push   0x0
10052b31:	6a 01                	push   0x1
10052b33:	74 04                	je     0x10052b39
10052b35:	6a 07                	push   0x7
10052b37:	eb 02                	jmp    0x10052b3b
10052b39:	6a 00                	push   0x0
10052b3b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10052b41:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10052b47:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
10052b4a:	f3 0f 10 82 60 02 00 	movss  xmm0,DWORD PTR [edx+0x260]
10052b51:	00 
10052b52:	0f 2e 05 e0 1e 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1ee0
10052b59:	9f                   	lahf
10052b5a:	f6 c4 44             	test   ah,0x44
10052b5d:	7a 10                	jp     0x10052b6f
10052b5f:	c7 82 60 02 00 00 00 	mov    DWORD PTR [edx+0x260],0x0
10052b66:	00 00 00 
10052b69:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10052b6f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10052b74:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10052b78:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10052b7f:	10 
10052b80:	f3 0f 11 81 08 03 00 	movss  DWORD PTR [ecx+0x308],xmm0
10052b87:	00 
10052b88:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10052b8d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10052b91:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10052b98:	10 
10052b99:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10052ba0:	00 
10052ba1:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10052ba8:	00 
10052ba9:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10052bb0:	00 
10052bb1:	5e                   	pop    esi
10052bb2:	8b e5                	mov    esp,ebp
10052bb4:	5d                   	pop    ebp
10052bb5:	c3                   	ret
