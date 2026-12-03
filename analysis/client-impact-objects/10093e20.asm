
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10093e20 <.text+0x92e20>:
10093e20:	55                   	push   ebp
10093e21:	8b ec                	mov    ebp,esp
10093e23:	83 ec 1c             	sub    esp,0x1c
10093e26:	56                   	push   esi
10093e27:	57                   	push   edi
10093e28:	8d 45 f0             	lea    eax,[ebp-0x10]
10093e2b:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
10093e32:	50                   	push   eax
10093e33:	8b f1                	mov    esi,ecx
10093e35:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
10093e3c:	8d 45 e4             	lea    eax,[ebp-0x1c]
10093e3f:	89 75 fc             	mov    DWORD PTR [ebp-0x4],esi
10093e42:	50                   	push   eax
10093e43:	8d 45 14             	lea    eax,[ebp+0x14]
10093e46:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
10093e4d:	50                   	push   eax
10093e4e:	c7 06 4c 1c 15 10    	mov    DWORD PTR [esi],0x10151c4c
10093e54:	c7 45 e4 00 00 00 00 	mov    DWORD PTR [ebp-0x1c],0x0
10093e5b:	c7 45 e8 00 00 00 00 	mov    DWORD PTR [ebp-0x18],0x0
10093e62:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
10093e69:	e8 62 05 00 00       	call   0x100943d0
10093e6e:	f3 0f 10 45 24       	movss  xmm0,DWORD PTR [ebp+0x24]
10093e73:	8d 7e 18             	lea    edi,[esi+0x18]
10093e76:	f3 0f 11 86 98 00 00 	movss  DWORD PTR [esi+0x98],xmm0
10093e7d:	00 
10093e7e:	83 c4 0c             	add    esp,0xc
10093e81:	f3 0f 10 45 20       	movss  xmm0,DWORD PTR [ebp+0x20]
10093e86:	f3 0f 11 86 9c 00 00 	movss  DWORD PTR [esi+0x9c],xmm0
10093e8d:	00 
10093e8e:	f3 0f 10 45 3c       	movss  xmm0,DWORD PTR [ebp+0x3c]
10093e93:	f3 0f 11 86 a0 00 00 	movss  DWORD PTR [esi+0xa0],xmm0
10093e9a:	00 
10093e9b:	f3 0f 10 45 40       	movss  xmm0,DWORD PTR [ebp+0x40]
10093ea0:	f3 0f 11 86 a4 00 00 	movss  DWORD PTR [esi+0xa4],xmm0
10093ea7:	00 
10093ea8:	f3 0f 10 45 44       	movss  xmm0,DWORD PTR [ebp+0x44]
10093ead:	f3 0f 11 86 a8 00 00 	movss  DWORD PTR [esi+0xa8],xmm0
10093eb4:	00 
10093eb5:	be 05 00 00 00       	mov    esi,0x5
10093eba:	f3 0f 10 45 38       	movss  xmm0,DWORD PTR [ebp+0x38]
10093ebf:	0f 57 05 30 e4 13 10 	xorps  xmm0,XMMWORD PTR ds:0x1013e430
10093ec6:	f3 0f 11 45 24       	movss  DWORD PTR [ebp+0x24],xmm0
10093ecb:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
10093ed0:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
10093ed5:	83 ec 08             	sub    esp,0x8
10093ed8:	f3 0f 11 47 f4       	movss  DWORD PTR [edi-0xc],xmm0
10093edd:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
10093ee2:	f3 0f 11 47 f8       	movss  DWORD PTR [edi-0x8],xmm0
10093ee7:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10093eec:	f3 0f 11 47 fc       	movss  DWORD PTR [edi-0x4],xmm0
10093ef1:	f3 0f 10 45 34       	movss  xmm0,DWORD PTR [ebp+0x34]
10093ef6:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
10093efc:	f3 0f 10 45 30       	movss  xmm0,DWORD PTR [ebp+0x30]
10093f01:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10093f06:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
10093f0c:	f3 0f 10 45 2c       	movss  xmm0,DWORD PTR [ebp+0x2c]
10093f11:	8d 45 14             	lea    eax,[ebp+0x14]
10093f14:	83 c4 08             	add    esp,0x8
10093f17:	d9 5f 0c             	fstp   DWORD PTR [edi+0xc]
10093f1a:	c7 07 00 00 00 00    	mov    DWORD PTR [edi],0x0
10093f20:	c7 47 04 00 00 00 00 	mov    DWORD PTR [edi+0x4],0x0
10093f27:	57                   	push   edi
10093f28:	50                   	push   eax
10093f29:	83 ec 08             	sub    esp,0x8
10093f2c:	c7 47 08 00 00 00 00 	mov    DWORD PTR [edi+0x8],0x0
10093f33:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
10093f39:	f3 0f 10 45 28       	movss  xmm0,DWORD PTR [ebp+0x28]
10093f3e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10093f43:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
10093f49:	83 c4 04             	add    esp,0x4
10093f4c:	d9 1c 24             	fstp   DWORD PTR [esp]
10093f4f:	57                   	push   edi
10093f50:	e8 1b 08 00 00       	call   0x10094770
10093f55:	f3 0f 10 45 38       	movss  xmm0,DWORD PTR [ebp+0x38]
10093f5a:	8d 45 f0             	lea    eax,[ebp-0x10]
10093f5d:	83 c4 10             	add    esp,0x10
10093f60:	57                   	push   edi
10093f61:	50                   	push   eax
10093f62:	83 ec 08             	sub    esp,0x8
10093f65:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
10093f6b:	f3 0f 10 45 24       	movss  xmm0,DWORD PTR [ebp+0x24]
10093f70:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10093f75:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
10093f7b:	83 c4 04             	add    esp,0x4
10093f7e:	d9 1c 24             	fstp   DWORD PTR [esp]
10093f81:	57                   	push   edi
10093f82:	e8 e9 07 00 00       	call   0x10094770
10093f87:	f3 0f 10 45 38       	movss  xmm0,DWORD PTR [ebp+0x38]
10093f8c:	8d 45 e4             	lea    eax,[ebp-0x1c]
10093f8f:	83 c4 10             	add    esp,0x10
10093f92:	57                   	push   edi
10093f93:	50                   	push   eax
10093f94:	83 ec 08             	sub    esp,0x8
10093f97:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
10093f9d:	f3 0f 10 45 24       	movss  xmm0,DWORD PTR [ebp+0x24]
10093fa2:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10093fa7:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
10093fad:	83 c4 04             	add    esp,0x4
10093fb0:	d9 1c 24             	fstp   DWORD PTR [esp]
10093fb3:	57                   	push   edi
10093fb4:	e8 b7 07 00 00       	call   0x10094770
10093fb9:	83 c4 10             	add    esp,0x10
10093fbc:	83 c7 1c             	add    edi,0x1c
10093fbf:	83 ee 01             	sub    esi,0x1
10093fc2:	0f 85 08 ff ff ff    	jne    0x10093ed0
10093fc8:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
10093fcb:	5f                   	pop    edi
10093fcc:	5e                   	pop    esi
10093fcd:	8b e5                	mov    esp,ebp
10093fcf:	5d                   	pop    ebp
10093fd0:	c2 40 00             	ret    0x40
