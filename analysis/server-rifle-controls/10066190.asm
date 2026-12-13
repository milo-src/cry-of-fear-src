
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10066190 <.text+0x65190>:
10066190:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066195:	56                   	push   esi
10066196:	8b f1                	mov    esi,ecx
10066198:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1006619c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
100661a3:	00 
100661a4:	0f 2f c1             	comiss xmm0,xmm1
100661a7:	0f 87 aa 00 00 00    	ja     0x10066257
100661ad:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
100661b4:	00 
100661b5:	0f 2f c1             	comiss xmm0,xmm1
100661b8:	0f 87 99 00 00 00    	ja     0x10066257
100661be:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
100661c5:	00 
100661c6:	0f 2f c1             	comiss xmm0,xmm1
100661c9:	0f 87 88 00 00 00    	ja     0x10066257
100661cf:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
100661d6:	75 7f                	jne    0x10066257
100661d8:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
100661df:	75 76                	jne    0x10066257
100661e1:	68 57 02 00 00       	push   0x257
100661e6:	6a 00                	push   0x0
100661e8:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100661ee:	83 c4 08             	add    esp,0x8
100661f1:	83 f8 32             	cmp    eax,0x32
100661f4:	75 61                	jne    0x10066257
100661f6:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
100661fd:	75 58                	jne    0x10066257
100661ff:	80 be 06 01 00 00 00 	cmp    BYTE PTR [esi+0x106],0x0
10066206:	75 4f                	jne    0x10066257
10066208:	6a 02                	push   0x2
1006620a:	6a 00                	push   0x0
1006620c:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10066212:	83 c4 08             	add    esp,0x8
10066215:	83 e8 00             	sub    eax,0x0
10066218:	74 2d                	je     0x10066247
1006621a:	83 e8 01             	sub    eax,0x1
1006621d:	74 16                	je     0x10066235
1006621f:	83 e8 01             	sub    eax,0x1
10066222:	75 33                	jne    0x10066257
10066224:	50                   	push   eax
10066225:	8b 06                	mov    eax,DWORD PTR [esi]
10066227:	8b ce                	mov    ecx,esi
10066229:	6a 01                	push   0x1
1006622b:	6a 10                	push   0x10
1006622d:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10066233:	5e                   	pop    esi
10066234:	c3                   	ret
10066235:	8b 06                	mov    eax,DWORD PTR [esi]
10066237:	8b ce                	mov    ecx,esi
10066239:	6a 00                	push   0x0
1006623b:	6a 01                	push   0x1
1006623d:	6a 0f                	push   0xf
1006623f:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10066245:	5e                   	pop    esi
10066246:	c3                   	ret
10066247:	8b 06                	mov    eax,DWORD PTR [esi]
10066249:	8b ce                	mov    ecx,esi
1006624b:	6a 00                	push   0x0
1006624d:	6a 01                	push   0x1
1006624f:	6a 0e                	push   0xe
10066251:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10066257:	5e                   	pop    esi
10066258:	c3                   	ret
