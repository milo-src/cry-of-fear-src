
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003d600 <.text+0x3c600>:
1003d600:	55                   	push   ebp
1003d601:	8b ec                	mov    ebp,esp
1003d603:	56                   	push   esi
1003d604:	8b 75 1c             	mov    esi,DWORD PTR [ebp+0x1c]
1003d607:	57                   	push   edi
1003d608:	8b f9                	mov    edi,ecx
1003d60a:	8b 46 34             	mov    eax,DWORD PTR [esi+0x34]
1003d60d:	83 e8 01             	sub    eax,0x1
1003d610:	74 07                	je     0x1003d619
1003d612:	83 e8 07             	sub    eax,0x7
1003d615:	74 15                	je     0x1003d62c
1003d617:	eb 2e                	jmp    0x1003d647
1003d619:	8d 46 14             	lea    eax,[esi+0x14]
1003d61c:	50                   	push   eax
1003d61d:	e8 6e cc 0d 00       	call   0x1011a290
1003d622:	83 c4 04             	add    esp,0x4
1003d625:	8b cf                	mov    ecx,edi
1003d627:	e8 34 f8 ff ff       	call   0x1003ce60
1003d62c:	8d 46 14             	lea    eax,[esi+0x14]
1003d62f:	0f 57 c0             	xorps  xmm0,xmm0
1003d632:	50                   	push   eax
1003d633:	f3 0f 11 45 0c       	movss  DWORD PTR [ebp+0xc],xmm0
1003d638:	e8 53 cc 0d 00       	call   0x1011a290
1003d63d:	83 c4 04             	add    esp,0x4
1003d640:	8b cf                	mov    ecx,edi
1003d642:	e8 19 f8 ff ff       	call   0x1003ce60
1003d647:	ff 75 20             	push   DWORD PTR [ebp+0x20]
1003d64a:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1003d64f:	56                   	push   esi
1003d650:	83 ec 0c             	sub    esp,0xc
1003d653:	8b c4                	mov    eax,esp
1003d655:	51                   	push   ecx
1003d656:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1003d65a:	8b cf                	mov    ecx,edi
1003d65c:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
1003d661:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1003d666:	f3 0f 10 45 18       	movss  xmm0,DWORD PTR [ebp+0x18]
1003d66b:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1003d670:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
1003d675:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1003d67a:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1003d67d:	e8 4e ee 04 00       	call   0x1008c4d0
1003d682:	5f                   	pop    edi
1003d683:	5e                   	pop    esi
1003d684:	5d                   	pop    ebp
1003d685:	c2 1c 00             	ret    0x1c
