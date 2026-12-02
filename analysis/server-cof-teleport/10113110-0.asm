
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10113110 <.text+0x112110>:
10113110:	55                   	push   ebp
10113111:	8b ec                	mov    ebp,esp
10113113:	83 ec 0c             	sub    esp,0xc
10113116:	56                   	push   esi
10113117:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1011311a:	57                   	push   edi
1011311b:	8b f9                	mov    edi,ecx
1011311d:	56                   	push   esi
1011311e:	ff b7 7c 01 00 00    	push   DWORD PTR [edi+0x17c]
10113124:	e8 37 5f 00 00       	call   0x10119060
10113129:	83 c4 08             	add    esp,0x8
1011312c:	85 c0                	test   eax,eax
1011312e:	0f 84 54 01 00 00    	je     0x10113288
10113134:	8b 06                	mov    eax,DWORD PTR [esi]
10113136:	8b ce                	mov    ecx,esi
10113138:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1011313e:	85 c0                	test   eax,eax
10113140:	0f 84 42 01 00 00    	je     0x10113288
10113146:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10113149:	53                   	push   ebx
1011314a:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
10113150:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10113155:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1011315b:	51                   	push   ecx
1011315c:	6a 00                	push   0x0
1011315e:	e8 2d 54 00 00       	call   0x10118590
10113163:	8b d8                	mov    ebx,eax
10113165:	83 c4 08             	add    esp,0x8
10113168:	85 db                	test   ebx,ebx
1011316a:	0f 84 fb 00 00 00    	je     0x1011326b
10113170:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
10113173:	8b 06                	mov    eax,DWORD PTR [esi]
10113175:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
1011317a:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1011317f:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
10113184:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
10113189:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
1011318e:	8b ce                	mov    ecx,esi
10113190:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
10113195:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1011319b:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
101131a0:	85 c0                	test   eax,eax
101131a2:	74 0b                	je     0x101131af
101131a4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101131a7:	f3 0f 5c 80 e4 00 00 	subss  xmm0,DWORD PTR [eax+0xe4]
101131ae:	00 
101131af:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
101131b6:	10 
101131b7:	8d 45 f4             	lea    eax,[ebp-0xc]
101131ba:	50                   	push   eax
101131bb:	56                   	push   esi
101131bc:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
101131c1:	e8 1a 6e 00 00       	call   0x10119fe0
101131c6:	f3 0f 7e 45 f4       	movq   xmm0,QWORD PTR [ebp-0xc]
101131cb:	83 c4 08             	add    esp,0x8
101131ce:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
101131d1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
101131d4:	66 0f d6 86 18 06 00 	movq   QWORD PTR [esi+0x618],xmm0
101131db:	00 
101131dc:	89 86 20 06 00 00    	mov    DWORD PTR [esi+0x620],eax
101131e2:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
101131e5:	f3 0f 7e 40 50       	movq   xmm0,QWORD PTR [eax+0x50]
101131ea:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
101131ef:	8b 40 58             	mov    eax,DWORD PTR [eax+0x58]
101131f2:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
101131f5:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
101131f8:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
101131ff:	10 
10113200:	66 0f d6 41 2c       	movq   QWORD PTR [ecx+0x2c],xmm0
10113205:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1011320a:	89 41 34             	mov    DWORD PTR [ecx+0x34],eax
1011320d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10113210:	f3 0f 7e 41 2c       	movq   xmm0,QWORD PTR [ecx+0x2c]
10113215:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
1011321a:	8b 41 34             	mov    eax,DWORD PTR [ecx+0x34]
1011321d:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10113220:	8b ce                	mov    ecx,esi
10113222:	8b 06                	mov    eax,DWORD PTR [esi]
10113224:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1011322a:	85 c0                	test   eax,eax
1011322c:	74 23                	je     0x10113251
1011322e:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10113231:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10113234:	f3 0f 7e 40 50       	movq   xmm0,QWORD PTR [eax+0x50]
10113239:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
1011323e:	8b 40 58             	mov    eax,DWORD PTR [eax+0x58]
10113241:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
10113244:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10113247:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
1011324e:	00 00 00 
10113251:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10113254:	81 a0 a8 01 00 00 ff 	and    DWORD PTR [eax+0x1a8],0xfffffdff
1011325b:	fd ff ff 
1011325e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10113261:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
10113268:	00 00 00 
1011326b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1011326e:	5b                   	pop    ebx
1011326f:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10113276:	74 10                	je     0x10113288
10113278:	57                   	push   edi
10113279:	c7 47 7c 00 00 00 00 	mov    DWORD PTR [edi+0x7c],0x0
10113280:	e8 7b 66 00 00       	call   0x10119900
10113285:	83 c4 04             	add    esp,0x4
10113288:	5f                   	pop    edi
10113289:	5e                   	pop    esi
1011328a:	8b e5                	mov    esp,ebp
1011328c:	5d                   	pop    ebp
1011328d:	c2 04 00             	ret    0x4
