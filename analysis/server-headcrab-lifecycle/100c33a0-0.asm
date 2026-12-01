
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c33a0 <.text+0xc23a0>:
100c33a0:	53                   	push   ebx
100c33a1:	8b dc                	mov    ebx,esp
100c33a3:	83 ec 08             	sub    esp,0x8
100c33a6:	83 e4 f0             	and    esp,0xfffffff0
100c33a9:	83 c4 04             	add    esp,0x4
100c33ac:	55                   	push   ebp
100c33ad:	8b 6b 04             	mov    ebp,DWORD PTR [ebx+0x4]
100c33b0:	89 6c 24 04          	mov    DWORD PTR [esp+0x4],ebp
100c33b4:	8b ec                	mov    ebp,esp
100c33b6:	83 ec 3c             	sub    esp,0x3c
100c33b9:	56                   	push   esi
100c33ba:	8b f1                	mov    esi,ecx
100c33bc:	8b 06                	mov    eax,DWORD PTR [esi]
100c33be:	ff 50 30             	call   DWORD PTR [eax+0x30]
100c33c1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100c33c4:	68 94 58 1d 10       	push   0x101d5894
100c33c9:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100c33cf:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100c33d5:	8d 45 f4             	lea    eax,[ebp-0xc]
100c33d8:	c7 45 f4 00 00 40 41 	mov    DWORD PTR [ebp-0xc],0x41400000
100c33df:	50                   	push   eax
100c33e0:	8d 45 e8             	lea    eax,[ebp-0x18]
100c33e3:	c7 45 f8 00 00 40 41 	mov    DWORD PTR [ebp-0x8],0x41400000
100c33ea:	50                   	push   eax
100c33eb:	ff 76 04             	push   DWORD PTR [esi+0x4]
100c33ee:	0f 57 c0             	xorps  xmm0,xmm0
100c33f1:	c7 45 fc 00 00 c0 41 	mov    DWORD PTR [ebp-0x4],0x41c00000
100c33f8:	c7 45 e8 00 00 40 c1 	mov    DWORD PTR [ebp-0x18],0xc1400000
100c33ff:	c7 45 ec 00 00 40 c1 	mov    DWORD PTR [ebp-0x14],0xc1400000
100c3406:	0f 29 45 d0          	movaps XMMWORD PTR [ebp-0x30],xmm0
100c340a:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
100c3411:	e8 1a 6c 05 00       	call   0x1011a030
100c3416:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100c3419:	83 c4 14             	add    esp,0x14
100c341c:	0f 28 45 d0          	movaps xmm0,XMMWORD PTR [ebp-0x30]
100c3420:	0f 14 c0             	unpcklps xmm0,xmm0
100c3423:	c7 45 f0 00 00 a0 41 	mov    DWORD PTR [ebp-0x10],0x41a00000
100c342a:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
100c3431:	00 00 00 
100c3434:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100c3437:	c7 80 08 01 00 00 04 	mov    DWORD PTR [eax+0x108],0x4
100c343e:	00 00 00 
100c3441:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100c3444:	c7 86 1c 03 00 00 f7 	mov    DWORD PTR [esi+0x31c],0xf7
100c344b:	00 00 00 
100c344e:	c7 80 18 01 00 00 00 	mov    DWORD PTR [eax+0x118],0x0
100c3455:	00 00 00 
100c3458:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100c345b:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x42480000
100c3462:	00 48 42 
100c3465:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100c3468:	8b 45 f0             	mov    eax,DWORD PTR [ebp-0x10]
100c346b:	66 0f d6 81 78 01 00 	movq   QWORD PTR [ecx+0x178],xmm0
100c3472:	00 
100c3473:	89 81 80 01 00 00    	mov    DWORD PTR [ecx+0x180],eax
100c3479:	8b ce                	mov    ecx,esi
100c347b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100c347e:	c7 80 b0 00 00 00 00 	mov    DWORD PTR [eax+0xb0],0x40a00000
100c3485:	00 a0 40 
100c3488:	8b 06                	mov    eax,DWORD PTR [esi]
100c348a:	c7 86 08 02 00 00 00 	mov    DWORD PTR [esi+0x208],0x3f000000
100c3491:	00 00 3f 
100c3494:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
100c349b:	00 00 00 
100c349e:	ff 90 3c 01 00 00    	call   DWORD PTR [eax+0x13c]
100c34a4:	5e                   	pop    esi
100c34a5:	8b e5                	mov    esp,ebp
100c34a7:	5d                   	pop    ebp
100c34a8:	8b e3                	mov    esp,ebx
100c34aa:	5b                   	pop    ebx
100c34ab:	c3                   	ret
