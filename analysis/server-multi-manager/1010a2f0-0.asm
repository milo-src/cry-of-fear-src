
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010a2f0 <.text+0x1092f0>:
1010a2f0:	55                   	push   ebp
1010a2f1:	8b ec                	mov    ebp,esp
1010a2f3:	51                   	push   ecx
1010a2f4:	53                   	push   ebx
1010a2f5:	56                   	push   esi
1010a2f6:	57                   	push   edi
1010a2f7:	8b f1                	mov    esi,ecx
1010a2f9:	6a 00                	push   0x0
1010a2fb:	89 75 fc             	mov    DWORD PTR [ebp-0x4],esi
1010a2fe:	e8 4d d9 ff ff       	call   0x10107c50
1010a303:	8b 76 04             	mov    esi,DWORD PTR [esi+0x4]
1010a306:	8b d8                	mov    ebx,eax
1010a308:	b9 ab 00 00 00       	mov    ecx,0xab
1010a30d:	83 c4 04             	add    esp,0x4
1010a310:	8b 7b 04             	mov    edi,DWORD PTR [ebx+0x4]
1010a313:	8b 97 0c 02 00 00    	mov    edx,DWORD PTR [edi+0x20c]
1010a319:	f3 a5                	rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
1010a31b:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1010a31e:	89 91 0c 02 00 00    	mov    DWORD PTR [ecx+0x20c],edx
1010a324:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1010a327:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1010a32a:	81 88 a4 01 00 00 00 	or     DWORD PTR [eax+0x1a4],0x80000000
1010a331:	00 00 80 
1010a334:	8b 81 e0 00 00 00    	mov    eax,DWORD PTR [ecx+0xe0]
1010a33a:	89 83 e0 00 00 00    	mov    DWORD PTR [ebx+0xe0],eax
1010a340:	8b 91 7c 01 00 00    	mov    edx,DWORD PTR [ecx+0x17c]
1010a346:	85 d2                	test   edx,edx
1010a348:	74 09                	je     0x1010a353
1010a34a:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1010a34d:	89 90 d0 01 00 00    	mov    DWORD PTR [eax+0x1d0],edx
1010a353:	8b 81 8c 01 00 00    	mov    eax,DWORD PTR [ecx+0x18c]
1010a359:	89 83 8c 01 00 00    	mov    DWORD PTR [ebx+0x18c],eax
1010a35f:	8b 81 78 01 00 00    	mov    eax,DWORD PTR [ecx+0x178]
1010a365:	89 83 78 01 00 00    	mov    DWORD PTR [ebx+0x178],eax
1010a36b:	8b 81 6c 01 00 00    	mov    eax,DWORD PTR [ecx+0x16c]
1010a371:	89 83 6c 01 00 00    	mov    DWORD PTR [ebx+0x16c],eax
1010a377:	8b 81 70 01 00 00    	mov    eax,DWORD PTR [ecx+0x170]
1010a37d:	89 83 70 01 00 00    	mov    DWORD PTR [ebx+0x170],eax
1010a383:	8b c3                	mov    eax,ebx
1010a385:	0f 10 81 ec 00 00 00 	movups xmm0,XMMWORD PTR [ecx+0xec]
1010a38c:	5f                   	pop    edi
1010a38d:	5e                   	pop    esi
1010a38e:	0f 11 83 ec 00 00 00 	movups XMMWORD PTR [ebx+0xec],xmm0
1010a395:	0f 10 81 fc 00 00 00 	movups xmm0,XMMWORD PTR [ecx+0xfc]
1010a39c:	0f 11 83 fc 00 00 00 	movups XMMWORD PTR [ebx+0xfc],xmm0
1010a3a3:	0f 10 81 0c 01 00 00 	movups xmm0,XMMWORD PTR [ecx+0x10c]
1010a3aa:	0f 11 83 0c 01 00 00 	movups XMMWORD PTR [ebx+0x10c],xmm0
1010a3b1:	0f 10 81 1c 01 00 00 	movups xmm0,XMMWORD PTR [ecx+0x11c]
1010a3b8:	0f 11 83 1c 01 00 00 	movups XMMWORD PTR [ebx+0x11c],xmm0
1010a3bf:	0f 10 81 2c 01 00 00 	movups xmm0,XMMWORD PTR [ecx+0x12c]
1010a3c6:	0f 11 83 2c 01 00 00 	movups XMMWORD PTR [ebx+0x12c],xmm0
1010a3cd:	0f 10 81 3c 01 00 00 	movups xmm0,XMMWORD PTR [ecx+0x13c]
1010a3d4:	0f 11 83 3c 01 00 00 	movups XMMWORD PTR [ebx+0x13c],xmm0
1010a3db:	0f 10 81 4c 01 00 00 	movups xmm0,XMMWORD PTR [ecx+0x14c]
1010a3e2:	0f 11 83 4c 01 00 00 	movups XMMWORD PTR [ebx+0x14c],xmm0
1010a3e9:	0f 10 81 5c 01 00 00 	movups xmm0,XMMWORD PTR [ecx+0x15c]
1010a3f0:	0f 11 83 5c 01 00 00 	movups XMMWORD PTR [ebx+0x15c],xmm0
1010a3f7:	5b                   	pop    ebx
1010a3f8:	8b e5                	mov    esp,ebp
1010a3fa:	5d                   	pop    ebp
1010a3fb:	c3                   	ret
