
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10094a00 <.text+0x93a00>:
10094a00:	55                   	push   ebp
10094a01:	8b ec                	mov    ebp,esp
10094a03:	83 ec 0c             	sub    esp,0xc
10094a06:	8d 45 f4             	lea    eax,[ebp-0xc]
10094a09:	56                   	push   esi
10094a0a:	8b f1                	mov    esi,ecx
10094a0c:	ff 76 04             	push   DWORD PTR [esi+0x4]
10094a0f:	50                   	push   eax
10094a10:	e8 0b da f7 ff       	call   0x10012420
10094a15:	6a 00                	push   0x0
10094a17:	50                   	push   eax
10094a18:	6a 17                	push   0x17
10094a1a:	6a 05                	push   0x5
10094a1c:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10094a22:	6a 69                	push   0x69
10094a24:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10094a2a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10094a2d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10094a33:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10094a39:	98                   	cwde
10094a3a:	50                   	push   eax
10094a3b:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10094a41:	0f bf 86 e4 00 00 00 	movsx  eax,WORD PTR [esi+0xe4]
10094a48:	50                   	push   eax
10094a49:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10094a4f:	ff b6 dc 00 00 00    	push   DWORD PTR [esi+0xdc]
10094a55:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10094a5b:	83 c4 2c             	add    esp,0x2c
10094a5e:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10094a64:	8b 8e e0 00 00 00    	mov    ecx,DWORD PTR [esi+0xe0]
10094a6a:	8b 06                	mov    eax,DWORD PTR [esi]
10094a6c:	51                   	push   ecx
10094a6d:	83 f9 13             	cmp    ecx,0x13
10094a70:	7e 11                	jle    0x10094a83
10094a72:	8b ce                	mov    ecx,esi
10094a74:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
10094a7b:	ff 50 08             	call   DWORD PTR [eax+0x8]
10094a7e:	5e                   	pop    esi
10094a7f:	8b e5                	mov    esp,ebp
10094a81:	5d                   	pop    ebp
10094a82:	c3                   	ret
10094a83:	f2 0f 10 05 90 8e 1b 	movsd  xmm0,QWORD PTR ds:0x101b8e90
10094a8a:	10 
10094a8b:	66 0f 6e c9          	movd   xmm1,ecx
10094a8f:	8b ce                	mov    ecx,esi
10094a91:	f3 0f e6 c9          	cvtdq2pd xmm1,xmm1
10094a95:	f2 0f 59 0d f8 1d 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1df8
10094a9c:	10 
10094a9d:	f2 0f 5c c1          	subsd  xmm0,xmm1
10094aa1:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10094aa5:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10094aaa:	ff 50 08             	call   DWORD PTR [eax+0x8]
10094aad:	5e                   	pop    esi
10094aae:	8b e5                	mov    esp,ebp
10094ab0:	5d                   	pop    ebp
10094ab1:	c3                   	ret
