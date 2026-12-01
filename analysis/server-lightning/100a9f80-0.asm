
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a9f80 <.text+0xa8f80>:
100a9f80:	55                   	push   ebp
100a9f81:	8b ec                	mov    ebp,esp
100a9f83:	53                   	push   ebx
100a9f84:	56                   	push   esi
100a9f85:	57                   	push   edi
100a9f86:	6a 00                	push   0x0
100a9f88:	6a 00                	push   0x0
100a9f8a:	6a 17                	push   0x17
100a9f8c:	6a 00                	push   0x0
100a9f8e:	8b d9                	mov    ebx,ecx
100a9f90:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a9f96:	6a 00                	push   0x0
100a9f98:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a9f9e:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100a9fa1:	83 c4 10             	add    esp,0x10
100a9fa4:	f3 0f 10 07          	movss  xmm0,DWORD PTR [edi]
100a9fa8:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a9fad:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100a9fb3:	f3 0f 10 47 04       	movss  xmm0,DWORD PTR [edi+0x4]
100a9fb8:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a9fbd:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100a9fc3:	f3 0f 10 47 08       	movss  xmm0,DWORD PTR [edi+0x8]
100a9fc8:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a9fcd:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100a9fd3:	8b 75 0c             	mov    esi,DWORD PTR [ebp+0xc]
100a9fd6:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
100a9fda:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a9fdf:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100a9fe5:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
100a9fea:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a9fef:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100a9ff5:	f3 0f 10 46 08       	movss  xmm0,DWORD PTR [esi+0x8]
100a9ffa:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100a9fff:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100aa005:	ff b3 00 01 00 00    	push   DWORD PTR [ebx+0x100]
100aa00b:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100aa011:	ff b3 08 01 00 00    	push   DWORD PTR [ebx+0x108]
100aa017:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100aa01d:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100aa020:	f3 0f 2c 80 3c 01 00 	cvttss2si eax,DWORD PTR [eax+0x13c]
100aa027:	00 
100aa028:	50                   	push   eax
100aa029:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100aa02f:	f3 0f 10 83 e8 00 00 	movss  xmm0,DWORD PTR [ebx+0xe8]
100aa036:	00 
100aa037:	0f 5a c0             	cvtps2pd xmm0,xmm0
100aa03a:	f2 0f 59 05 f8 46 1a 	mulsd  xmm0,QWORD PTR ds:0x101a46f8
100aa041:	10 
100aa042:	f2 0f 2c c0          	cvttsd2si eax,xmm0
100aa046:	50                   	push   eax
100aa047:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100aa04d:	ff b3 ec 00 00 00    	push   DWORD PTR [ebx+0xec]
100aa053:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100aa059:	ff b3 f0 00 00 00    	push   DWORD PTR [ebx+0xf0]
100aa05f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100aa065:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100aa068:	f3 0f 2c 80 54 01 00 	cvttss2si eax,DWORD PTR [eax+0x154]
100aa06f:	00 
100aa070:	50                   	push   eax
100aa071:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100aa077:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100aa07a:	f3 0f 2c 80 58 01 00 	cvttss2si eax,DWORD PTR [eax+0x158]
100aa081:	00 
100aa082:	50                   	push   eax
100aa083:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100aa089:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100aa08c:	f3 0f 2c 80 5c 01 00 	cvttss2si eax,DWORD PTR [eax+0x15c]
100aa093:	00 
100aa094:	50                   	push   eax
100aa095:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100aa09b:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100aa09e:	f3 0f 2c 80 50 01 00 	cvttss2si eax,DWORD PTR [eax+0x150]
100aa0a5:	00 
100aa0a6:	50                   	push   eax
100aa0a7:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100aa0ad:	ff b3 f8 00 00 00    	push   DWORD PTR [ebx+0xf8]
100aa0b3:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100aa0b9:	83 c4 30             	add    esp,0x30
100aa0bc:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100aa0c2:	56                   	push   esi
100aa0c3:	57                   	push   edi
100aa0c4:	8b cb                	mov    ecx,ebx
100aa0c6:	e8 65 a2 fe ff       	call   0x10094330
100aa0cb:	5f                   	pop    edi
100aa0cc:	5e                   	pop    esi
100aa0cd:	5b                   	pop    ebx
100aa0ce:	5d                   	pop    ebp
100aa0cf:	c2 08 00             	ret    0x8
