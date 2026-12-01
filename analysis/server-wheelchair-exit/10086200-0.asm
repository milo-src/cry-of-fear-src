
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10086200 <.text+0x85200>:
10086200:	56                   	push   esi
10086201:	8b f1                	mov    esi,ecx
10086203:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
10086209:	85 c0                	test   eax,eax
1008620b:	0f 84 5c 01 00 00    	je     0x1008636d
10086211:	80 be 68 03 00 00 00 	cmp    BYTE PTR [esi+0x368],0x0
10086218:	0f 85 4f 01 00 00    	jne    0x1008636d
1008621e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10086221:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10086227:	6a 00                	push   0x0
10086229:	ff 35 70 66 22 10    	push   DWORD PTR ds:0x10226670
1008622f:	6a 01                	push   0x1
10086231:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10086237:	6a ff                	push   0xffffffff
10086239:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1008623f:	6a 00                	push   0x0
10086241:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10086247:	83 c4 18             	add    esp,0x18
1008624a:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10086250:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10086253:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1008625a:	10 
1008625b:	68 10 a6 1a 10       	push   0x101aa610
10086260:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
10086265:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1008626a:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1008626d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10086270:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
10086277:	10 
10086278:	66 0f d6 41 5c       	movq   QWORD PTR [ecx+0x5c],xmm0
1008627d:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
10086282:	89 41 64             	mov    DWORD PTR [ecx+0x64],eax
10086285:	8b ce                	mov    ecx,esi
10086287:	e8 84 09 00 00       	call   0x10086c10
1008628c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1008628f:	6a 01                	push   0x1
10086291:	c7 80 14 01 00 00 01 	mov    DWORD PTR [eax+0x114],0x1
10086298:	00 00 00 
1008629b:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
100862a1:	e8 4a 8d 05 00       	call   0x100deff0
100862a6:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
100862ac:	6a 00                	push   0x0
100862ae:	83 a0 00 25 00 00 f7 	and    DWORD PTR [eax+0x2500],0xfffffff7
100862b5:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
100862bb:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100862be:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
100862c1:	f3 0f 7e 42 08       	movq   xmm0,QWORD PTR [edx+0x8]
100862c6:	66 0f d6 41 08       	movq   QWORD PTR [ecx+0x8],xmm0
100862cb:	8b 42 10             	mov    eax,DWORD PTR [edx+0x10]
100862ce:	89 41 10             	mov    DWORD PTR [ecx+0x10],eax
100862d1:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
100862d7:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100862da:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100862df:	f3 0f 58 05 30 16 1b 	addss  xmm0,DWORD PTR ds:0x101b1630
100862e6:	10 
100862e7:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
100862ec:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
100862f2:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100862f5:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
100862f8:	f3 0f 7e 42 50       	movq   xmm0,QWORD PTR [edx+0x50]
100862fd:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
10086302:	8b 42 58             	mov    eax,DWORD PTR [edx+0x58]
10086305:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
10086308:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
1008630e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10086311:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
10086318:	00 00 00 
1008631b:	8b 8e 84 03 00 00    	mov    ecx,DWORD PTR [esi+0x384]
10086321:	81 c1 90 03 00 00    	add    ecx,0x390
10086327:	e8 14 14 f9 ff       	call   0x10017740
1008632c:	8b 06                	mov    eax,DWORD PTR [esi]
1008632e:	51                   	push   ecx
1008632f:	8b ce                	mov    ecx,esi
10086331:	c7 86 84 03 00 00 00 	mov    DWORD PTR [esi+0x384],0x0
10086338:	00 00 00 
1008633b:	c7 86 7c 03 00 00 00 	mov    DWORD PTR [esi+0x37c],0x0
10086342:	00 00 00 
10086345:	c7 86 80 00 00 00 40 	mov    DWORD PTR [esi+0x80],0x10087640
1008634c:	76 08 10 
1008634f:	c7 46 78 70 73 08 10 	mov    DWORD PTR [esi+0x78],0x10087370
10086356:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1008635d:	ff 50 08             	call   DWORD PTR [eax+0x8]
10086360:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10086363:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
1008636a:	00 00 00 
1008636d:	5e                   	pop    esi
1008636e:	c3                   	ret
