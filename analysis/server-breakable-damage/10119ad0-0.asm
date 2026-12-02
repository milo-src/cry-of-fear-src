
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10119ad0 <.text+0x118ad0>:
10119ad0:	55                   	push   ebp
10119ad1:	8b ec                	mov    ebp,esp
10119ad3:	56                   	push   esi
10119ad4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10119ad7:	6a 00                	push   0x0
10119ad9:	56                   	push   esi
10119ada:	6a 17                	push   0x17
10119adc:	6a 04                	push   0x4
10119ade:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10119ae4:	6a 6f                	push   0x6f
10119ae6:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10119aec:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
10119af0:	83 c4 10             	add    esp,0x10
10119af3:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10119af8:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10119afe:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
10119b03:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10119b08:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10119b0e:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
10119b13:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10119b18:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10119b1e:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
10119b23:	f3 0f 59 05 e0 1e 1a 	mulss  xmm0,DWORD PTR ds:0x101a1ee0
10119b2a:	10 
10119b2b:	f3 0f 2c c0          	cvttss2si eax,xmm0
10119b2f:	50                   	push   eax
10119b30:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10119b36:	83 c4 08             	add    esp,0x8
10119b39:	5e                   	pop    esi
10119b3a:	5d                   	pop    ebp
10119b3b:	ff 25 04 30 22 10    	jmp    DWORD PTR ds:0x10223004
