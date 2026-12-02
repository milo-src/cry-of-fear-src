
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10119c50 <.text+0x118c50>:
10119c50:	55                   	push   ebp
10119c51:	8b ec                	mov    ebp,esp
10119c53:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10119c58:	8d 45 f0             	lea    eax,[ebp-0x10]
10119c5b:	83 ec 10             	sub    esp,0x10
10119c5e:	56                   	push   esi
10119c5f:	ff 75 18             	push   DWORD PTR [ebp+0x18]
10119c62:	ff 75 14             	push   DWORD PTR [ebp+0x14]
10119c65:	83 ec 08             	sub    esp,0x8
10119c68:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
10119c6e:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
10119c73:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10119c78:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10119c7b:	50                   	push   eax
10119c7c:	e8 3f 00 00 00       	call   0x10119cc0
10119c81:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10119c86:	be 01 00 00 00       	mov    esi,0x1
10119c8b:	83 c4 18             	add    esp,0x18
10119c8e:	39 b0 90 00 00 00    	cmp    DWORD PTR [eax+0x90],esi
10119c94:	7c 21                	jl     0x10119cb7
10119c96:	56                   	push   esi
10119c97:	e8 e4 f9 ff ff       	call   0x10119680
10119c9c:	50                   	push   eax
10119c9d:	8d 45 f0             	lea    eax,[ebp-0x10]
10119ca0:	50                   	push   eax
10119ca1:	e8 9a 00 00 00       	call   0x10119d40
10119ca6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10119cab:	46                   	inc    esi
10119cac:	83 c4 0c             	add    esp,0xc
10119caf:	3b b0 90 00 00 00    	cmp    esi,DWORD PTR [eax+0x90]
10119cb5:	7e df                	jle    0x10119c96
10119cb7:	5e                   	pop    esi
10119cb8:	8b e5                	mov    esp,ebp
10119cba:	5d                   	pop    ebp
10119cbb:	c3                   	ret
