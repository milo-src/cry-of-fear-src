
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10043dd0 <.text+0x42dd0>:
10043dd0:	55                   	push   ebp
10043dd1:	8b ec                	mov    ebp,esp
10043dd3:	83 e4 f8             	and    esp,0xfffffff8
10043dd6:	83 ec 18             	sub    esp,0x18
10043dd9:	56                   	push   esi
10043dda:	8b f1                	mov    esi,ecx
10043ddc:	57                   	push   edi
10043ddd:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
10043de3:	83 f9 02             	cmp    ecx,0x2
10043de6:	75 15                	jne    0x10043dfd
10043de8:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
10043def:	75 0c                	jne    0x10043dfd
10043df1:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10043df8:	00 00 00 
10043dfb:	33 c9                	xor    ecx,ecx
10043dfd:	80 be a4 01 00 00 00 	cmp    BYTE PTR [esi+0x1a4],0x0
10043e04:	0f 84 81 00 00 00    	je     0x10043e8b
10043e0a:	8b 96 60 01 00 00    	mov    edx,DWORD PTR [esi+0x160]
10043e10:	80 ba e8 1e 00 00 00 	cmp    BYTE PTR [edx+0x1ee8],0x0
10043e17:	75 72                	jne    0x10043e8b
10043e19:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10043e1e:	f3 0f 10 82 e4 1e 00 	movss  xmm0,DWORD PTR [edx+0x1ee4]
10043e25:	00 
10043e26:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10043e2a:	0f 2f c1             	comiss xmm0,xmm1
10043e2d:	77 5c                	ja     0x10043e8b
10043e2f:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10043e36:	00 
10043e37:	0f 2f c1             	comiss xmm0,xmm1
10043e3a:	77 4f                	ja     0x10043e8b
10043e3c:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10043e43:	00 
10043e44:	0f 2f c1             	comiss xmm0,xmm1
10043e47:	77 42                	ja     0x10043e8b
10043e49:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
10043e50:	00 
10043e51:	0f 2f c1             	comiss xmm0,xmm1
10043e54:	77 35                	ja     0x10043e8b
10043e56:	85 c9                	test   ecx,ecx
10043e58:	75 31                	jne    0x10043e8b
10043e5a:	39 8e 40 01 00 00    	cmp    DWORD PTR [esi+0x140],ecx
10043e60:	75 29                	jne    0x10043e8b
10043e62:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
10043e69:	8b ce                	mov    ecx,esi
10043e6b:	8b 06                	mov    eax,DWORD PTR [esi]
10043e6d:	74 0f                	je     0x10043e7e
10043e6f:	c6 86 78 01 00 00 00 	mov    BYTE PTR [esi+0x178],0x0
10043e76:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
10043e7c:	eb 0d                	jmp    0x10043e8b
10043e7e:	c6 86 a4 01 00 00 00 	mov    BYTE PTR [esi+0x1a4],0x0
10043e85:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
10043e8b:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10043e92:	0f 85 8f 00 00 00    	jne    0x10043f27
10043e98:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10043e9f:	0f 85 82 00 00 00    	jne    0x10043f27
10043ea5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10043eaa:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10043eae:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
10043eb5:	76 70                	jbe    0x10043f27
10043eb7:	0f 2f 86 d0 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d0]
10043ebe:	76 67                	jbe    0x10043f27
10043ec0:	0f 2f 86 d4 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d4]
10043ec7:	76 5e                	jbe    0x10043f27
10043ec9:	68 8c ec 1a 10       	push   0x101aec8c
10043ece:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
10043ed4:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
10043ed8:	f3 0f 10 44 24 14    	movss  xmm0,DWORD PTR [esp+0x14]
10043ede:	83 c4 04             	add    esp,0x4
10043ee1:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
10043ee8:	9f                   	lahf
10043ee9:	f6 c4 44             	test   ah,0x44
10043eec:	7a 39                	jp     0x10043f27
10043eee:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
10043ef5:	74 30                	je     0x10043f27
10043ef7:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10043efd:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10043f00:	8b 80 84 01 00 00    	mov    eax,DWORD PTR [eax+0x184]
10043f06:	0b 81 b4 22 00 00    	or     eax,DWORD PTR [ecx+0x22b4]
10043f0c:	0b 81 b0 22 00 00    	or     eax,DWORD PTR [ecx+0x22b0]
10043f12:	a8 40                	test   al,0x40
10043f14:	75 11                	jne    0x10043f27
10043f16:	8b 06                	mov    eax,DWORD PTR [esi]
10043f18:	8b ce                	mov    ecx,esi
10043f1a:	c6 86 78 01 00 00 00 	mov    BYTE PTR [esi+0x178],0x0
10043f21:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
10043f27:	83 be 40 01 00 00 02 	cmp    DWORD PTR [esi+0x140],0x2
10043f2e:	0f 85 23 01 00 00    	jne    0x10044057
10043f34:	6a 00                	push   0x0
10043f36:	68 80 00 00 00       	push   0x80
10043f3b:	83 ec 08             	sub    esp,0x8
10043f3e:	c7 44 24 24 00 00 00 	mov    DWORD PTR [esp+0x24],0x0
10043f45:	00 
10043f46:	8d 44 24 24          	lea    eax,[esp+0x24]
10043f4a:	c7 44 24 28 00 00 00 	mov    DWORD PTR [esp+0x28],0x0
10043f51:	00 
10043f52:	c7 44 24 2c 00 00 00 	mov    DWORD PTR [esp+0x2c],0x0
10043f59:	00 
10043f5a:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
10043f61:	3f 
10043f62:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
10043f69:	50                   	push   eax
10043f6a:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10043f70:	e8 8b 5c 0d 00       	call   0x10119c00
10043f75:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10043f7b:	83 c4 18             	add    esp,0x18
10043f7e:	f7 80 b0 22 00 00 01 	test   DWORD PTR [eax+0x22b0],0x801
10043f85:	08 00 00 
10043f88:	0f 84 b1 00 00 00    	je     0x1004403f
10043f8e:	ff 86 48 01 00 00    	inc    DWORD PTR [esi+0x148]
10043f94:	83 ec 08             	sub    esp,0x8
10043f97:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x40000000
10043f9e:	40 
10043f9f:	c7 04 24 9a 99 19 3e 	mov    DWORD PTR [esp],0x3e19999a
10043fa6:	6a 09                	push   0x9
10043fa8:	6a 05                	push   0x5
10043faa:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10043fb0:	83 c4 04             	add    esp,0x4
10043fb3:	66 0f 6e c0          	movd   xmm0,eax
10043fb7:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10043fba:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10043fbf:	6a 09                	push   0x9
10043fc1:	6a 05                	push   0x5
10043fc3:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10043fc9:	83 c4 04             	add    esp,0x4
10043fcc:	66 0f 6e c0          	movd   xmm0,eax
10043fd0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10043fd6:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10043fd9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10043fdc:	83 c0 08             	add    eax,0x8
10043fdf:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10043fe4:	50                   	push   eax
10043fe5:	e8 f6 5d 0d 00       	call   0x10119de0
10043fea:	6a 02                	push   0x2
10043fec:	6a 00                	push   0x0
10043fee:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10043ff4:	83 c4 1c             	add    esp,0x1c
10043ff7:	83 f8 02             	cmp    eax,0x2
10043ffa:	75 43                	jne    0x1004403f
10043ffc:	6a 0f                	push   0xf
10043ffe:	6a 00                	push   0x0
10044000:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10044006:	83 c4 08             	add    esp,0x8
10044009:	83 c0 5a             	add    eax,0x5a
1004400c:	50                   	push   eax
1004400d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10044013:	6a 00                	push   0x0
10044015:	83 ec 08             	sub    esp,0x8
10044018:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1004401b:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10044022:	3f 
10044023:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1004402a:	68 30 8b 1a 10       	push   0x101a8b30
1004402f:	6a 00                	push   0x0
10044031:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10044037:	e8 b4 89 0b 00       	call   0x100fc9f0
1004403c:	83 c4 1c             	add    esp,0x1c
1004403f:	8b 86 48 01 00 00    	mov    eax,DWORD PTR [esi+0x148]
10044045:	3b 86 44 01 00 00    	cmp    eax,DWORD PTR [esi+0x144]
1004404b:	7c 0a                	jl     0x10044057
1004404d:	8b 06                	mov    eax,DWORD PTR [esi]
1004404f:	8b ce                	mov    ecx,esi
10044051:	ff 90 7c 01 00 00    	call   DWORD PTR [eax+0x17c]
10044057:	83 be 40 01 00 00 01 	cmp    DWORD PTR [esi+0x140],0x1
1004405e:	0f 85 d2 00 00 00    	jne    0x10044136
10044064:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
1004406a:	85 c9                	test   ecx,ecx
1004406c:	0f 84 9a 00 00 00    	je     0x1004410c
10044072:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044077:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1004407b:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10044082:	0f 86 84 00 00 00    	jbe    0x1004410c
10044088:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
1004408f:	8b ce                	mov    ecx,esi
10044091:	0f 5a c0             	cvtps2pd xmm0,xmm0
10044094:	6a 00                	push   0x0
10044096:	6a 01                	push   0x1
10044098:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
1004409f:	10 
100440a0:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100440a4:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100440ab:	00 
100440ac:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100440b1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100440b5:	0f 5a c0             	cvtps2pd xmm0,xmm0
100440b8:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
100440bf:	10 
100440c0:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100440c4:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
100440cb:	00 
100440cc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100440d1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100440d5:	8b 06                	mov    eax,DWORD PTR [esi]
100440d7:	0f 5a c0             	cvtps2pd xmm0,xmm0
100440da:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
100440e1:	00 00 00 
100440e4:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
100440ea:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
100440f1:	10 
100440f2:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100440f6:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
100440fd:	00 
100440fe:	74 06                	je     0x10044106
10044100:	6a 20                	push   0x20
10044102:	ff d0                	call   eax
10044104:	eb 30                	jmp    0x10044136
10044106:	6a 21                	push   0x21
10044108:	ff d0                	call   eax
1004410a:	eb 2a                	jmp    0x10044136
1004410c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044111:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10044115:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1004411c:	76 18                	jbe    0x10044136
1004411e:	85 c9                	test   ecx,ecx
10044120:	75 14                	jne    0x10044136
10044122:	8b 06                	mov    eax,DWORD PTR [esi]
10044124:	8b ce                	mov    ecx,esi
10044126:	c7 86 40 01 00 00 02 	mov    DWORD PTR [esi+0x140],0x2
1004412d:	00 00 00 
10044130:	ff 90 78 01 00 00    	call   DWORD PTR [eax+0x178]
10044136:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1004413c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004413f:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
10044144:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
10044149:	f3 0f 59 c0          	mulss  xmm0,xmm0
1004414d:	f3 0f 59 c9          	mulss  xmm1,xmm1
10044151:	f3 0f 58 c1          	addss  xmm0,xmm1
10044155:	0f 57 c9             	xorps  xmm1,xmm1
10044158:	0f 5a c0             	cvtps2pd xmm0,xmm0
1004415b:	66 0f 2e c8          	ucomisd xmm1,xmm0
1004415f:	77 06                	ja     0x10044167
10044161:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10044165:	eb 05                	jmp    0x1004416c
10044167:	e8 24 7d 12 00       	call   0x1016be90
1004416c:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
10044173:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10044177:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
1004417d:	0f 85 3c 04 00 00    	jne    0x100445bf
10044183:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1004418a:	0f 85 2f 04 00 00    	jne    0x100445bf
10044190:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
10044197:	0f 84 22 04 00 00    	je     0x100445bf
1004419d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100441a2:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100441a6:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
100441ad:	0f 86 0c 04 00 00    	jbe    0x100445bf
100441b3:	8b cf                	mov    ecx,edi
100441b5:	e8 e6 1b 0b 00       	call   0x100f5da0
100441ba:	85 c0                	test   eax,eax
100441bc:	0f 84 c7 00 00 00    	je     0x10044289
100441c2:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
100441c9:	0f 85 ba 00 00 00    	jne    0x10044289
100441cf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100441d4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100441d8:	0f 2f 86 d4 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d4]
100441df:	0f 86 a4 00 00 00    	jbe    0x10044289
100441e5:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
100441ec:	0f 85 26 01 00 00    	jne    0x10044318
100441f2:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
100441f9:	8b ce                	mov    ecx,esi
100441fb:	8b 06                	mov    eax,DWORD PTR [esi]
100441fd:	6a 00                	push   0x0
100441ff:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
10044206:	00 00 00 
10044209:	6a 01                	push   0x1
1004420b:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
10044211:	74 04                	je     0x10044217
10044213:	6a 22                	push   0x22
10044215:	eb 02                	jmp    0x10044219
10044217:	6a 23                	push   0x23
10044219:	ff d0                	call   eax
1004421b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10044221:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10044224:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1004422a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004422d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10044233:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10044239:	83 c4 04             	add    esp,0x4
1004423c:	50                   	push   eax
1004423d:	e8 4e b1 fc ff       	call   0x1000f390
10044242:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044247:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
1004424b:	f3 0f 10 54 24 14    	movss  xmm2,DWORD PTR [esp+0x14]
10044251:	0f 5a ca             	cvtps2pd xmm1,xmm2
10044254:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10044258:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
1004425f:	10 
10044260:	0f 5a c0             	cvtps2pd xmm0,xmm0
10044263:	f2 0f 58 c8          	addsd  xmm1,xmm0
10044267:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1004426b:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10044272:	00 
10044273:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044278:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
1004427c:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
10044283:	00 
10044284:	e9 8c 00 00 00       	jmp    0x10044315
10044289:	83 be 28 01 00 00 05 	cmp    DWORD PTR [esi+0x128],0x5
10044290:	0f 85 82 00 00 00    	jne    0x10044318
10044296:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
1004429d:	8b ce                	mov    ecx,esi
1004429f:	8b 06                	mov    eax,DWORD PTR [esi]
100442a1:	6a 00                	push   0x0
100442a3:	6a 01                	push   0x1
100442a5:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
100442ab:	74 04                	je     0x100442b1
100442ad:	6a 20                	push   0x20
100442af:	eb 02                	jmp    0x100442b3
100442b1:	6a 21                	push   0x21
100442b3:	ff d0                	call   eax
100442b5:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100442bb:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100442be:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100442c4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100442c7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100442cd:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100442d3:	83 c4 04             	add    esp,0x4
100442d6:	50                   	push   eax
100442d7:	e8 b4 b0 fc ff       	call   0x1000f390
100442dc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100442e1:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
100442e5:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
100442eb:	0f 28 c1             	movaps xmm0,xmm1
100442ee:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100442f2:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100442f9:	00 
100442fa:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100442ff:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
10044303:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1004430a:	00 00 00 
1004430d:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
10044314:	00 
10044315:	83 c4 08             	add    esp,0x8
10044318:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
1004431e:	0f 57 c0             	xorps  xmm0,xmm0
10044321:	0f 2f c8             	comiss xmm1,xmm0
10044324:	0f 86 cf 00 00 00    	jbe    0x100443f9
1004432a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10044330:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10044333:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1004433a:	00 04 00 
1004433d:	0f 84 b6 00 00 00    	je     0x100443f9
10044343:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10044349:	83 f8 05             	cmp    eax,0x5
1004434c:	0f 84 a7 00 00 00    	je     0x100443f9
10044352:	83 f8 01             	cmp    eax,0x1
10044355:	0f 84 9e 00 00 00    	je     0x100443f9
1004435b:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
10044362:	8b ce                	mov    ecx,esi
10044364:	8b 06                	mov    eax,DWORD PTR [esi]
10044366:	6a 00                	push   0x0
10044368:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
1004436f:	00 00 00 
10044372:	6a 01                	push   0x1
10044374:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
1004437a:	74 04                	je     0x10044380
1004437c:	6a 22                	push   0x22
1004437e:	eb 02                	jmp    0x10044382
10044380:	6a 23                	push   0x23
10044382:	ff d0                	call   eax
10044384:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1004438a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1004438d:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10044393:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10044396:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1004439c:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100443a2:	83 c4 04             	add    esp,0x4
100443a5:	50                   	push   eax
100443a6:	e8 e5 af fc ff       	call   0x1000f390
100443ab:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100443b0:	83 c4 08             	add    esp,0x8
100443b3:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
100443b7:	f3 0f 10 54 24 0c    	movss  xmm2,DWORD PTR [esp+0xc]
100443bd:	0f 5a ca             	cvtps2pd xmm1,xmm2
100443c0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100443c4:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
100443cb:	10 
100443cc:	0f 5a c0             	cvtps2pd xmm0,xmm0
100443cf:	f2 0f 58 c8          	addsd  xmm1,xmm0
100443d3:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
100443d7:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
100443dd:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100443e4:	00 
100443e5:	0f 57 c0             	xorps  xmm0,xmm0
100443e8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100443ed:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
100443f1:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
100443f8:	00 
100443f9:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100443ff:	8b f9                	mov    edi,ecx
10044401:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
10044404:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
1004440b:	00 04 00 
1004440e:	0f 84 de 00 00 00    	je     0x100444f2
10044414:	0f 2f c8             	comiss xmm1,xmm0
10044417:	0f 86 d5 00 00 00    	jbe    0x100444f2
1004441d:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10044423:	83 f8 05             	cmp    eax,0x5
10044426:	0f 84 c6 00 00 00    	je     0x100444f2
1004442c:	83 f8 01             	cmp    eax,0x1
1004442f:	0f 85 bd 00 00 00    	jne    0x100444f2
10044435:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004443a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1004443e:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10044445:	0f 86 a7 00 00 00    	jbe    0x100444f2
1004444b:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
10044450:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
10044455:	f3 0f 59 c0          	mulss  xmm0,xmm0
10044459:	f3 0f 59 c9          	mulss  xmm1,xmm1
1004445d:	f3 0f 58 c1          	addss  xmm0,xmm1
10044461:	0f 57 c9             	xorps  xmm1,xmm1
10044464:	0f 5a c0             	cvtps2pd xmm0,xmm0
10044467:	66 0f 2e c8          	ucomisd xmm1,xmm0
1004446b:	77 06                	ja     0x10044473
1004446d:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10044471:	eb 05                	jmp    0x10044478
10044473:	e8 18 7a 12 00       	call   0x1016be90
10044478:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1004447c:	0f 57 c9             	xorps  xmm1,xmm1
1004447f:	0f 2e c1             	ucomiss xmm0,xmm1
10044482:	9f                   	lahf
10044483:	f6 c4 44             	test   ah,0x44
10044486:	7b 6d                	jnp    0x100444f5
10044488:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
1004448f:	8b ce                	mov    ecx,esi
10044491:	8b 06                	mov    eax,DWORD PTR [esi]
10044493:	6a 00                	push   0x0
10044495:	6a 01                	push   0x1
10044497:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
1004449d:	74 04                	je     0x100444a3
1004449f:	6a 1e                	push   0x1e
100444a1:	eb 02                	jmp    0x100444a5
100444a3:	6a 1f                	push   0x1f
100444a5:	ff d0                	call   eax
100444a7:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100444ad:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100444b0:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
100444b6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100444b9:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100444bf:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100444c5:	83 c4 04             	add    esp,0x4
100444c8:	50                   	push   eax
100444c9:	e8 c2 ae fc ff       	call   0x1000f390
100444ce:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100444d3:	83 c4 08             	add    esp,0x8
100444d6:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
100444dc:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
100444e0:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
100444e6:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100444ea:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
100444f1:	00 
100444f2:	0f 57 c9             	xorps  xmm1,xmm1
100444f5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100444f8:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
100444ff:	00 04 00 
10044502:	74 0b                	je     0x1004450f
10044504:	0f 2f 4c 24 10       	comiss xmm1,DWORD PTR [esp+0x10]
10044509:	0f 82 b0 00 00 00    	jb     0x100445bf
1004450f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044514:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10044518:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1004451f:	0f 86 9a 00 00 00    	jbe    0x100445bf
10044525:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1004452b:	83 f8 05             	cmp    eax,0x5
1004452e:	0f 84 8b 00 00 00    	je     0x100445bf
10044534:	83 f8 01             	cmp    eax,0x1
10044537:	0f 85 82 00 00 00    	jne    0x100445bf
1004453d:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
10044544:	8b ce                	mov    ecx,esi
10044546:	8b 06                	mov    eax,DWORD PTR [esi]
10044548:	6a 00                	push   0x0
1004454a:	6a 01                	push   0x1
1004454c:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
10044552:	74 04                	je     0x10044558
10044554:	6a 20                	push   0x20
10044556:	eb 02                	jmp    0x1004455a
10044558:	6a 21                	push   0x21
1004455a:	ff d0                	call   eax
1004455c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10044562:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10044565:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1004456b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004456e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10044574:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1004457a:	83 c4 04             	add    esp,0x4
1004457d:	50                   	push   eax
1004457e:	e8 0d ae fc ff       	call   0x1000f390
10044583:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10044588:	83 c4 08             	add    esp,0x8
1004458b:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
1004458f:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
10044595:	0f 28 c1             	movaps xmm0,xmm1
10044598:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1004459c:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100445a3:	00 
100445a4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100445a9:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
100445ad:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
100445b4:	00 00 00 
100445b7:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
100445be:	00 
100445bf:	8b ce                	mov    ecx,esi
100445c1:	e8 9a 8f 0d 00       	call   0x1011d560
100445c6:	5f                   	pop    edi
100445c7:	5e                   	pop    esi
100445c8:	8b e5                	mov    esp,ebp
100445ca:	5d                   	pop    ebp
100445cb:	c3                   	ret
