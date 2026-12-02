
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100129d0 <.text+0x119d0>:
100129d0:	55                   	push   ebp
100129d1:	8b ec                	mov    ebp,esp
100129d3:	83 ec 1c             	sub    esp,0x1c
100129d6:	56                   	push   esi
100129d7:	83 ec 08             	sub    esp,0x8
100129da:	8b f1                	mov    esi,ecx
100129dc:	c7 44 24 04 cd cc 8c 	mov    DWORD PTR [esp+0x4],0x3f8ccccd
100129e3:	3f 
100129e4:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
100129eb:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100129f1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100129f4:	8d 4d e4             	lea    ecx,[ebp-0x1c]
100129f7:	83 c4 08             	add    esp,0x8
100129fa:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
100129fd:	f3 0f 10 80 78 01 00 	movss  xmm0,DWORD PTR [eax+0x178]
10012a04:	00 
10012a05:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
10012a0a:	f3 0f 10 80 7c 01 00 	movss  xmm0,DWORD PTR [eax+0x17c]
10012a11:	00 
10012a12:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
10012a17:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
10012a1e:	00 
10012a1f:	8b 06                	mov    eax,DWORD PTR [esi]
10012a21:	51                   	push   ecx
10012a22:	8b ce                	mov    ecx,esi
10012a24:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
10012a29:	ff 90 fc 00 00 00    	call   DWORD PTR [eax+0xfc]
10012a2f:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10012a34:	8b c8                	mov    ecx,eax
10012a36:	f3 0f 10 4d f8       	movss  xmm1,DWORD PTR [ebp-0x8]
10012a3b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10012a3e:	f3 0f 59 c8          	mulss  xmm1,xmm0
10012a42:	5e                   	pop    esi
10012a43:	f3 0f 58 09          	addss  xmm1,DWORD PTR [ecx]
10012a47:	f3 0f 11 08          	movss  DWORD PTR [eax],xmm1
10012a4b:	f3 0f 10 4d f4       	movss  xmm1,DWORD PTR [ebp-0xc]
10012a50:	f3 0f 59 c8          	mulss  xmm1,xmm0
10012a54:	f3 0f 58 49 04       	addss  xmm1,DWORD PTR [ecx+0x4]
10012a59:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
10012a5e:	f3 0f 10 4d f0       	movss  xmm1,DWORD PTR [ebp-0x10]
10012a63:	f3 0f 59 c8          	mulss  xmm1,xmm0
10012a67:	f3 0f 58 49 08       	addss  xmm1,DWORD PTR [ecx+0x8]
10012a6c:	f3 0f 11 48 08       	movss  DWORD PTR [eax+0x8],xmm1
10012a71:	8b e5                	mov    esp,ebp
10012a73:	5d                   	pop    ebp
10012a74:	c2 08 00             	ret    0x8
