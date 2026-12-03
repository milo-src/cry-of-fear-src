
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10094730 <.text+0x93730>:
10094730:	55                   	push   ebp
10094731:	8b ec                	mov    ebp,esp
10094733:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10094736:	f3 0f 10 0d 30 e4 13 	movss  xmm1,DWORD PTR ds:0x1013e430
1009473d:	10 
1009473e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10094742:	0f 57 c1             	xorps  xmm0,xmm1
10094745:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10094749:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
1009474e:	0f 57 c1             	xorps  xmm0,xmm1
10094751:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10094756:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1009475b:	0f 57 c1             	xorps  xmm0,xmm1
1009475e:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10094763:	5d                   	pop    ebp
10094764:	c3                   	ret
