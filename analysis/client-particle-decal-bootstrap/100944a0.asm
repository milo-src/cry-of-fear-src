
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100944a0 <.text+0x934a0>:
100944a0:	55                   	push   ebp
100944a1:	8b ec                	mov    ebp,esp
100944a3:	83 ec 18             	sub    esp,0x18
100944a6:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
100944ab:	8d 45 e8             	lea    eax,[ebp-0x18]
100944ae:	50                   	push   eax
100944af:	ff 75 14             	push   DWORD PTR [ebp+0x14]
100944b2:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
100944b7:	8d 45 f4             	lea    eax,[ebp-0xc]
100944ba:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
100944bf:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
100944c4:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
100944c9:	50                   	push   eax
100944ca:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100944cf:	e8 bc d2 ff ff       	call   0x10091790
100944d4:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
100944d9:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
100944de:	f3 0f 11 44 24 08    	movss  DWORD PTR [esp+0x8],xmm0
100944e4:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [ebp-0x14]
100944e9:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100944ef:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
100944f4:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
100944f7:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100944fc:	ff d0                	call   eax
100944fe:	83 c4 0c             	add    esp,0xc
10094501:	8b e5                	mov    esp,ebp
10094503:	5d                   	pop    ebp
10094504:	c3                   	ret
