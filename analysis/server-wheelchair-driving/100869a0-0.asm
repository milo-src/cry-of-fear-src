
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100869a0 <.text+0x859a0>:
100869a0:	55                   	push   ebp
100869a1:	8b ec                	mov    ebp,esp
100869a3:	83 e4 f8             	and    esp,0xfffffff8
100869a6:	83 ec 1c             	sub    esp,0x1c
100869a9:	53                   	push   ebx
100869aa:	56                   	push   esi
100869ab:	8b f1                	mov    esi,ecx
100869ad:	57                   	push   edi
100869ae:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100869b1:	83 b8 48 02 00 00 02 	cmp    DWORD PTR [eax+0x248],0x2
100869b8:	0f 84 0c 01 00 00    	je     0x10086aca
100869be:	80 be 68 03 00 00 00 	cmp    BYTE PTR [esi+0x368],0x0
100869c5:	0f 85 ff 00 00 00    	jne    0x10086aca
100869cb:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
100869d1:	85 c0                	test   eax,eax
100869d3:	74 22                	je     0x100869f7
100869d5:	8b 80 2c 25 00 00    	mov    eax,DWORD PTR [eax+0x252c]
100869db:	85 c0                	test   eax,eax
100869dd:	74 18                	je     0x100869f7
100869df:	ff 70 04             	push   DWORD PTR [eax+0x4]
100869e2:	e8 59 1a f9 ff       	call   0x10018440
100869e7:	83 c4 04             	add    esp,0x4
100869ea:	83 b8 f0 01 00 00 00 	cmp    DWORD PTR [eax+0x1f0],0x0
100869f1:	0f 85 d3 00 00 00    	jne    0x10086aca
100869f7:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
100869fa:	f3 0f 10 4f 24       	movss  xmm1,DWORD PTR [edi+0x24]
100869ff:	f3 0f 10 57 20       	movss  xmm2,DWORD PTR [edi+0x20]
10086a04:	f3 0f 10 47 28       	movss  xmm0,DWORD PTR [edi+0x28]
10086a09:	f3 0f 59 d2          	mulss  xmm2,xmm2
10086a0d:	f3 0f 59 c9          	mulss  xmm1,xmm1
10086a11:	f3 0f 59 c0          	mulss  xmm0,xmm0
10086a15:	f3 0f 58 d1          	addss  xmm2,xmm1
10086a19:	0f 57 c9             	xorps  xmm1,xmm1
10086a1c:	f3 0f 58 d0          	addss  xmm2,xmm0
10086a20:	0f 5a c2             	cvtps2pd xmm0,xmm2
10086a23:	66 0f 2e c8          	ucomisd xmm1,xmm0
10086a27:	77 06                	ja     0x10086a2f
10086a29:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10086a2d:	eb 05                	jmp    0x10086a34
10086a2f:	e8 5c 54 0e 00       	call   0x1016be90
10086a34:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10086a38:	0f 2f 87 58 02 00 00 	comiss xmm0,DWORD PTR [edi+0x258]
10086a3f:	76 47                	jbe    0x10086a88
10086a41:	8d 44 24 1c          	lea    eax,[esp+0x1c]
10086a45:	50                   	push   eax
10086a46:	8d 4f 20             	lea    ecx,[edi+0x20]
10086a49:	e8 22 14 f9 ff       	call   0x10017e70
10086a4e:	f3 0f 10 9f 58 02 00 	movss  xmm3,DWORD PTR [edi+0x258]
10086a55:	00 
10086a56:	f3 0f 10 10          	movss  xmm2,DWORD PTR [eax]
10086a5a:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
10086a5f:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10086a64:	f3 0f 59 d3          	mulss  xmm2,xmm3
10086a68:	f3 0f 59 cb          	mulss  xmm1,xmm3
10086a6c:	f3 0f 59 c3          	mulss  xmm0,xmm3
10086a70:	0f 14 d1             	unpcklps xmm2,xmm1
10086a73:	66 0f d6 57 20       	movq   QWORD PTR [edi+0x20],xmm2
10086a78:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
10086a7e:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
10086a82:	89 47 28             	mov    DWORD PTR [edi+0x28],eax
10086a85:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
10086a88:	83 bf 48 02 00 00 01 	cmp    DWORD PTR [edi+0x248],0x1
10086a8f:	74 0f                	je     0x10086aa0
10086a91:	68 38 fe 1a 10       	push   0x101afe38
10086a96:	8b ce                	mov    ecx,esi
10086a98:	e8 73 01 00 00       	call   0x10086c10
10086a9d:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
10086aa0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10086aa5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10086aa9:	0f 5a c0             	cvtps2pd xmm0,xmm0
10086aac:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
10086ab3:	10 
10086ab4:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10086ab8:	f3 0f 11 86 74 03 00 	movss  DWORD PTR [esi+0x374],xmm0
10086abf:	00 
10086ac0:	c7 87 48 02 00 00 01 	mov    DWORD PTR [edi+0x248],0x1
10086ac7:	00 00 00 
10086aca:	5f                   	pop    edi
10086acb:	5e                   	pop    esi
10086acc:	5b                   	pop    ebx
10086acd:	8b e5                	mov    esp,ebp
10086acf:	5d                   	pop    ebp
10086ad0:	c3                   	ret
