
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10086860 <.text+0x85860>:
10086860:	55                   	push   ebp
10086861:	8b ec                	mov    ebp,esp
10086863:	83 e4 f8             	and    esp,0xfffffff8
10086866:	83 ec 1c             	sub    esp,0x1c
10086869:	53                   	push   ebx
1008686a:	56                   	push   esi
1008686b:	8b f1                	mov    esi,ecx
1008686d:	57                   	push   edi
1008686e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086871:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
10086878:	0f 84 0c 01 00 00    	je     0x1008698a
1008687e:	80 be 68 03 00 00 00 	cmp    BYTE PTR [esi+0x368],0x0
10086885:	0f 85 ff 00 00 00    	jne    0x1008698a
1008688b:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
10086891:	85 c0                	test   eax,eax
10086893:	74 22                	je     0x100868b7
10086895:	8b 80 2c 25 00 00    	mov    eax,DWORD PTR [eax+0x252c]
1008689b:	85 c0                	test   eax,eax
1008689d:	74 18                	je     0x100868b7
1008689f:	ff 70 04             	push   DWORD PTR [eax+0x4]
100868a2:	e8 99 1b f9 ff       	call   0x10018440
100868a7:	83 c4 04             	add    esp,0x4
100868aa:	83 b8 f0 01 00 00 00 	cmp    DWORD PTR [eax+0x1f0],0x0
100868b1:	0f 85 d3 00 00 00    	jne    0x1008698a
100868b7:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
100868ba:	f3 0f 10 4f 24       	movss  xmm1,DWORD PTR [edi+0x24]
100868bf:	f3 0f 10 57 20       	movss  xmm2,DWORD PTR [edi+0x20]
100868c4:	f3 0f 10 47 28       	movss  xmm0,DWORD PTR [edi+0x28]
100868c9:	f3 0f 59 d2          	mulss  xmm2,xmm2
100868cd:	f3 0f 59 c9          	mulss  xmm1,xmm1
100868d1:	f3 0f 59 c0          	mulss  xmm0,xmm0
100868d5:	f3 0f 58 d1          	addss  xmm2,xmm1
100868d9:	0f 57 c9             	xorps  xmm1,xmm1
100868dc:	f3 0f 58 d0          	addss  xmm2,xmm0
100868e0:	0f 5a c2             	cvtps2pd xmm0,xmm2
100868e3:	66 0f 2e c8          	ucomisd xmm1,xmm0
100868e7:	77 06                	ja     0x100868ef
100868e9:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100868ed:	eb 05                	jmp    0x100868f4
100868ef:	e8 9c 55 0e 00       	call   0x1016be90
100868f4:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100868f8:	0f 2f 87 58 02 00 00 	comiss xmm0,DWORD PTR [edi+0x258]
100868ff:	76 47                	jbe    0x10086948
10086901:	8d 44 24 1c          	lea    eax,[esp+0x1c]
10086905:	50                   	push   eax
10086906:	8d 4f 20             	lea    ecx,[edi+0x20]
10086909:	e8 62 15 f9 ff       	call   0x10017e70
1008690e:	f3 0f 10 9f 58 02 00 	movss  xmm3,DWORD PTR [edi+0x258]
10086915:	00 
10086916:	f3 0f 10 10          	movss  xmm2,DWORD PTR [eax]
1008691a:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
1008691f:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10086924:	f3 0f 59 d3          	mulss  xmm2,xmm3
10086928:	f3 0f 59 cb          	mulss  xmm1,xmm3
1008692c:	f3 0f 59 c3          	mulss  xmm0,xmm3
10086930:	0f 14 d1             	unpcklps xmm2,xmm1
10086933:	66 0f d6 57 20       	movq   QWORD PTR [edi+0x20],xmm2
10086938:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
1008693e:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
10086942:	89 47 28             	mov    DWORD PTR [edi+0x28],eax
10086945:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
10086948:	83 bf 48 02 00 00 02 	cmp    DWORD PTR [edi+0x248],0x2
1008694f:	74 0f                	je     0x10086960
10086951:	68 d0 e8 1b 10       	push   0x101be8d0
10086956:	8b ce                	mov    ecx,esi
10086958:	e8 b3 02 00 00       	call   0x10086c10
1008695d:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
10086960:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10086965:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10086969:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008696c:	f2 0f 58 05 10 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e10
10086973:	10 
10086974:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10086978:	f3 0f 11 86 74 03 00 	movss  DWORD PTR [esi+0x374],xmm0
1008697f:	00 
10086980:	c7 87 48 02 00 00 02 	mov    DWORD PTR [edi+0x248],0x2
10086987:	00 00 00 
1008698a:	5f                   	pop    edi
1008698b:	5e                   	pop    esi
1008698c:	5b                   	pop    ebx
1008698d:	8b e5                	mov    esp,ebp
1008698f:	5d                   	pop    ebp
10086990:	c3                   	ret
