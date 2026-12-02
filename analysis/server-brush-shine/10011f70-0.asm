
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10011f70 <.text+0x10f70>:
10011f70:	56                   	push   esi
10011f71:	6a 00                	push   0x0
10011f73:	6a 00                	push   0x0
10011f75:	ff 35 c0 64 22 10    	push   DWORD PTR ds:0x102264c0
10011f7b:	8b f1                	mov    esi,ecx
10011f7d:	6a 00                	push   0x0
10011f7f:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10011f85:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10011f88:	f3 0f 2c 80 48 01 00 	cvttss2si eax,DWORD PTR [eax+0x148]
10011f8f:	00 
10011f90:	50                   	push   eax
10011f91:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10011f97:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10011f9a:	f3 0f 2c 80 50 01 00 	cvttss2si eax,DWORD PTR [eax+0x150]
10011fa1:	00 
10011fa2:	50                   	push   eax
10011fa3:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10011fa9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10011fac:	83 c4 14             	add    esp,0x14
10011faf:	f3 0f 10 80 c4 00 00 	movss  xmm0,DWORD PTR [eax+0xc4]
10011fb6:	00 
10011fb7:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
10011fbe:	10 
10011fbf:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10011fc4:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10011fca:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10011fcd:	f3 0f 10 80 d0 00 00 	movss  xmm0,DWORD PTR [eax+0xd0]
10011fd4:	00 
10011fd5:	f3 0f 5c 05 80 13 1a 	subss  xmm0,DWORD PTR ds:0x101a1380
10011fdc:	10 
10011fdd:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10011fe2:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10011fe8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10011feb:	f3 0f 10 80 c8 00 00 	movss  xmm0,DWORD PTR [eax+0xc8]
10011ff2:	00 
10011ff3:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
10011ffa:	10 
10011ffb:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10012000:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10012006:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10012009:	f3 0f 10 80 d4 00 00 	movss  xmm0,DWORD PTR [eax+0xd4]
10012010:	00 
10012011:	f3 0f 5c 05 80 13 1a 	subss  xmm0,DWORD PTR ds:0x101a1380
10012018:	10 
10012019:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1001201e:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10012024:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10012027:	f3 0f 10 80 cc 00 00 	movss  xmm0,DWORD PTR [eax+0xcc]
1001202e:	00 
1001202f:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
10012036:	10 
10012037:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1001203c:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10012042:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10012047:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1001204a:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10012050:	03 81 d8 01 00 00    	add    eax,DWORD PTR [ecx+0x1d8]
10012056:	50                   	push   eax
10012057:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1001205d:	83 c4 08             	add    esp,0x8
10012060:	5e                   	pop    esi
10012061:	ff 25 04 30 22 10    	jmp    DWORD PTR ds:0x10223004
