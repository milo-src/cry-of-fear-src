
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10065fe0 <.text+0x64fe0>:
10065fe0:	56                   	push   esi
10065fe1:	8b f1                	mov    esi,ecx
10065fe3:	83 be e4 01 00 00 05 	cmp    DWORD PTR [esi+0x1e4],0x5
10065fea:	0f 8d f9 00 00 00    	jge    0x100660e9
10065ff0:	80 be 05 01 00 00 00 	cmp    BYTE PTR [esi+0x105],0x0
10065ff7:	0f 85 ec 00 00 00    	jne    0x100660e9
10065ffd:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10066003:	8b 86 dc 01 00 00    	mov    eax,DWORD PTR [esi+0x1dc]
10066009:	83 bc 81 40 25 00 00 	cmp    DWORD PTR [ecx+eax*4+0x2540],0x0
10066010:	00 
10066011:	0f 84 d2 00 00 00    	je     0x100660e9
10066017:	6a 00                	push   0x0
10066019:	68 68 78 1b 10       	push   0x101b7868
1006601e:	e8 1d 42 08 00       	call   0x100ea240
10066023:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066028:	8b ce                	mov    ecx,esi
1006602a:	6a 00                	push   0x0
1006602c:	6a 01                	push   0x1
1006602e:	6a 05                	push   0x5
10066030:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066034:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006603a:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006603d:	f2 0f 58 05 88 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e88
10066044:	10 
10066045:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10066049:	f3 0f 11 80 f4 04 00 	movss  DWORD PTR [eax+0x4f4],xmm0
10066050:	00 
10066051:	8b 06                	mov    eax,DWORD PTR [esi]
10066053:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10066059:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006605e:	f2 0f 10 0d b0 e0 1a 	movsd  xmm1,QWORD PTR ds:0x101ae0b0
10066065:	10 
10066066:	51                   	push   ecx
10066067:	8b ce                	mov    ecx,esi
10066069:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
10066070:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066074:	0f 5a c0             	cvtps2pd xmm0,xmm0
10066077:	f2 0f 58 c1          	addsd  xmm0,xmm1
1006607b:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1006607f:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10066086:	00 
10066087:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006608c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066090:	0f 5a c0             	cvtps2pd xmm0,xmm0
10066093:	f2 0f 58 c1          	addsd  xmm0,xmm1
10066097:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1006609b:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
100660a2:	00 
100660a3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100660a8:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100660ac:	0f 5a c0             	cvtps2pd xmm0,xmm0
100660af:	f2 0f 58 c1          	addsd  xmm0,xmm1
100660b3:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100660b7:	f3 0f 11 86 d4 01 00 	movss  DWORD PTR [esi+0x1d4],xmm0
100660be:	00 
100660bf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100660c4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100660c8:	0f 5a c0             	cvtps2pd xmm0,xmm0
100660cb:	f2 0f 58 c1          	addsd  xmm0,xmm1
100660cf:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100660d3:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
100660da:	00 
100660db:	8b 06                	mov    eax,DWORD PTR [esi]
100660dd:	ff 50 08             	call   DWORD PTR [eax+0x8]
100660e0:	c7 46 78 b0 64 06 10 	mov    DWORD PTR [esi+0x78],0x100664b0
100660e7:	5e                   	pop    esi
100660e8:	c3                   	ret
100660e9:	8b 06                	mov    eax,DWORD PTR [esi]
100660eb:	8b ce                	mov    ecx,esi
100660ed:	6a 00                	push   0x0
100660ef:	6a 01                	push   0x1
100660f1:	6a 06                	push   0x6
100660f3:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100660f9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100660fe:	f2 0f 10 0d 50 9b 1a 	movsd  xmm1,QWORD PTR ds:0x101a9b50
10066105:	10 
10066106:	6a 00                	push   0x0
10066108:	68 54 78 1b 10       	push   0x101b7854
1006610d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066111:	0f 5a c0             	cvtps2pd xmm0,xmm0
10066114:	f2 0f 58 c1          	addsd  xmm0,xmm1
10066118:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1006611c:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10066123:	00 
10066124:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066129:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006612d:	0f 5a c0             	cvtps2pd xmm0,xmm0
10066130:	f2 0f 58 c1          	addsd  xmm0,xmm1
10066134:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10066138:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
1006613f:	00 
10066140:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066145:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066149:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006614c:	f2 0f 58 c1          	addsd  xmm0,xmm1
10066150:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10066154:	f3 0f 11 86 d4 01 00 	movss  DWORD PTR [esi+0x1d4],xmm0
1006615b:	00 
1006615c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10066161:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10066165:	0f 5a c0             	cvtps2pd xmm0,xmm0
10066168:	f2 0f 58 c1          	addsd  xmm0,xmm1
1006616c:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10066170:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10066177:	00 
10066178:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1006617e:	66 c7 86 04 01 00 00 	mov    WORD PTR [esi+0x104],0x0
10066185:	00 00 
10066187:	e8 b4 40 08 00       	call   0x100ea240
1006618c:	5e                   	pop    esi
1006618d:	c3                   	ret
