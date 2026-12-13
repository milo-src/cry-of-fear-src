
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003ab10 <.text+0x39b10>:
1003ab10:	55                   	push   ebp
1003ab11:	8b ec                	mov    ebp,esp
1003ab13:	56                   	push   esi
1003ab14:	8b 75 1c             	mov    esi,DWORD PTR [ebp+0x1c]
1003ab17:	57                   	push   edi
1003ab18:	8b f9                	mov    edi,ecx
1003ab1a:	8b 46 34             	mov    eax,DWORD PTR [esi+0x34]
1003ab1d:	83 e8 01             	sub    eax,0x1
1003ab20:	75 1d                	jne    0x1003ab3f
1003ab22:	8d 46 14             	lea    eax,[esi+0x14]
1003ab25:	0f 57 c0             	xorps  xmm0,xmm0
1003ab28:	50                   	push   eax
1003ab29:	f3 0f 11 45 1c       	movss  DWORD PTR [ebp+0x1c],xmm0
1003ab2e:	e8 5d f7 0d 00       	call   0x1011a290
1003ab33:	83 c4 04             	add    esp,0x4
1003ab36:	8b cf                	mov    ecx,edi
1003ab38:	e8 d3 f6 ff ff       	call   0x1003a210
1003ab3d:	eb 0a                	jmp    0x1003ab49
1003ab3f:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
1003ab44:	f3 0f 11 45 1c       	movss  DWORD PTR [ebp+0x1c],xmm0
1003ab49:	ff 75 20             	push   DWORD PTR [ebp+0x20]
1003ab4c:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1003ab51:	56                   	push   esi
1003ab52:	83 ec 0c             	sub    esp,0xc
1003ab55:	8b c4                	mov    eax,esp
1003ab57:	51                   	push   ecx
1003ab58:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1003ab5c:	8b cf                	mov    ecx,edi
1003ab5e:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
1003ab63:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1003ab68:	f3 0f 10 45 18       	movss  xmm0,DWORD PTR [ebp+0x18]
1003ab6d:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1003ab72:	f3 0f 10 45 1c       	movss  xmm0,DWORD PTR [ebp+0x1c]
1003ab77:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1003ab7c:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1003ab7f:	e8 4c 19 05 00       	call   0x1008c4d0
1003ab84:	5f                   	pop    edi
1003ab85:	5e                   	pop    esi
1003ab86:	5d                   	pop    ebp
1003ab87:	c2 1c 00             	ret    0x1c
