
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10086190 <.text+0x85190>:
10086190:	55                   	push   ebp
10086191:	8b ec                	mov    ebp,esp
10086193:	a1 98 33 54 10       	mov    eax,ds:0x10543398
10086198:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008619d:	0f 2e 05 ec cc 13 10 	ucomiss xmm0,DWORD PTR ds:0x1013ccec
100861a4:	9f                   	lahf
100861a5:	f6 c4 44             	test   ah,0x44
100861a8:	0f 8b f8 00 00 00    	jnp    0x100862a6
100861ae:	81 3d 4c 50 54 10 a0 	cmp    DWORD PTR ds:0x1054504c,0xfa0
100861b5:	0f 00 00 
100861b8:	7c 10                	jl     0x100861ca
100861ba:	68 e0 0f 15 10       	push   0x10150fe0
100861bf:	ff 15 a8 26 1b 10    	call   DWORD PTR ds:0x101b26a8
100861c5:	83 c4 04             	add    esp,0x4
100861c8:	5d                   	pop    ebp
100861c9:	c3                   	ret
100861ca:	a1 48 02 19 10       	mov    eax,ds:0x10190248
100861cf:	56                   	push   esi
100861d0:	3b 05 40 02 19 10    	cmp    eax,DWORD PTR ds:0x10190240
100861d6:	0f 84 bb 00 00 00    	je     0x10086297
100861dc:	8b 0d 3c 02 19 10    	mov    ecx,DWORD PTR ds:0x1019023c
100861e2:	6b d0 34             	imul   edx,eax,0x34
100861e5:	8b 01                	mov    eax,DWORD PTR [ecx]
100861e7:	8b 34 0a             	mov    esi,DWORD PTR [edx+ecx*1]
100861ea:	89 04 0a             	mov    DWORD PTR [edx+ecx*1],eax
100861ed:	a1 3c 02 19 10       	mov    eax,ds:0x1019023c
100861f2:	8b 0d 48 02 19 10    	mov    ecx,DWORD PTR ds:0x10190248
100861f8:	89 08                	mov    DWORD PTR [eax],ecx
100861fa:	8b 0d 3c 02 19 10    	mov    ecx,DWORD PTR ds:0x1019023c
10086200:	89 35 48 02 19 10    	mov    DWORD PTR ds:0x10190248,esi
10086206:	6b 01 34             	imul   eax,DWORD PTR [ecx],0x34
10086209:	8d 71 04             	lea    esi,[ecx+0x4]
1008620c:	03 f0                	add    esi,eax
1008620e:	0f 84 83 00 00 00    	je     0x10086297
10086214:	c7 46 14 00 00 80 3f 	mov    DWORD PTR [esi+0x14],0x3f800000
1008621b:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
10086220:	f3 0f 11 46 08       	movss  DWORD PTR [esi+0x8],xmm0
10086225:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
1008622a:	f3 0f 11 46 0c       	movss  DWORD PTR [esi+0xc],xmm0
1008622f:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10086234:	f3 0f 11 46 10       	movss  DWORD PTR [esi+0x10],xmm0
10086239:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1008623e:	0f 5a c0             	cvtps2pd xmm0,xmm0
10086241:	f2 0f 58 05 00 c7 13 	addsd  xmm0,QWORD PTR ds:0x1013c700
10086248:	10 
10086249:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008624d:	f3 0f 11 46 10       	movss  DWORD PTR [esi+0x10],xmm0
10086252:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
10086258:	83 ec 08             	sub    esp,0x8
1008625b:	d9 1e                	fstp   DWORD PTR [esi]
1008625d:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10086264:	3f 
10086265:	c7 04 24 33 33 33 3f 	mov    DWORD PTR [esp],0x3f333333
1008626c:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
10086272:	f3 0f 2c 45 14       	cvttss2si eax,DWORD PTR [ebp+0x14]
10086277:	83 c4 08             	add    esp,0x8
1008627a:	c7 46 18 02 00 00 00 	mov    DWORD PTR [esi+0x18],0x2
10086281:	c7 46 1c 00 00 00 00 	mov    DWORD PTR [esi+0x1c],0x0
10086288:	d9 5e 04             	fstp   DWORD PTR [esi+0x4]
1008628b:	89 46 20             	mov    DWORD PTR [esi+0x20],eax
1008628e:	ff 05 4c 50 54 10    	inc    DWORD PTR ds:0x1054504c
10086294:	5e                   	pop    esi
10086295:	5d                   	pop    ebp
10086296:	c3                   	ret
10086297:	68 00 10 15 10       	push   0x10151000
1008629c:	ff 15 a8 26 1b 10    	call   DWORD PTR ds:0x101b26a8
100862a2:	83 c4 04             	add    esp,0x4
100862a5:	5e                   	pop    esi
100862a6:	5d                   	pop    ebp
100862a7:	c3                   	ret
