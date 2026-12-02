
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b6280 <.text+0xb5280>:
100b6280:	55                   	push   ebp
100b6281:	8b ec                	mov    ebp,esp
100b6283:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b6286:	48                   	dec    eax
100b6287:	56                   	push   esi
100b6288:	8b f1                	mov    esi,ecx
100b628a:	83 f8 03             	cmp    eax,0x3
100b628d:	0f 87 fb 00 00 00    	ja     0x100b638e
100b6293:	ff 24 85 c8 63 0b 10 	jmp    DWORD PTR [eax*4+0x100b63c8]
100b629a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b629d:	83 80 48 02 00 00 28 	add    DWORD PTR [eax+0x248],0x28
100b62a4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b62a7:	81 b8 48 02 00 00 68 	cmp    DWORD PTR [eax+0x248],0x168
100b62ae:	01 00 00 
100b62b1:	7c 0d                	jl     0x100b62c0
100b62b3:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
100b62ba:	00 00 00 
100b62bd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b62c0:	66 0f 6e 80 48 02 00 	movd   xmm0,DWORD PTR [eax+0x248]
100b62c7:	00 
100b62c8:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100b62cb:	51                   	push   ecx
100b62cc:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100b62d1:	6a 00                	push   0x0
100b62d3:	e9 af 00 00 00       	jmp    0x100b6387
100b62d8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b62db:	83 80 4c 02 00 00 28 	add    DWORD PTR [eax+0x24c],0x28
100b62e2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b62e5:	81 b8 4c 02 00 00 68 	cmp    DWORD PTR [eax+0x24c],0x168
100b62ec:	01 00 00 
100b62ef:	7c 0d                	jl     0x100b62fe
100b62f1:	c7 80 4c 02 00 00 00 	mov    DWORD PTR [eax+0x24c],0x0
100b62f8:	00 00 00 
100b62fb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b62fe:	66 0f 6e 80 4c 02 00 	movd   xmm0,DWORD PTR [eax+0x24c]
100b6305:	00 
100b6306:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100b6309:	51                   	push   ecx
100b630a:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100b630f:	6a 01                	push   0x1
100b6311:	eb 74                	jmp    0x100b6387
100b6313:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b6316:	83 80 50 02 00 00 28 	add    DWORD PTR [eax+0x250],0x28
100b631d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b6320:	81 b8 50 02 00 00 68 	cmp    DWORD PTR [eax+0x250],0x168
100b6327:	01 00 00 
100b632a:	7c 0d                	jl     0x100b6339
100b632c:	c7 80 50 02 00 00 00 	mov    DWORD PTR [eax+0x250],0x0
100b6333:	00 00 00 
100b6336:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b6339:	66 0f 6e 80 50 02 00 	movd   xmm0,DWORD PTR [eax+0x250]
100b6340:	00 
100b6341:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100b6344:	51                   	push   ecx
100b6345:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100b634a:	6a 02                	push   0x2
100b634c:	eb 39                	jmp    0x100b6387
100b634e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b6351:	83 80 54 02 00 00 28 	add    DWORD PTR [eax+0x254],0x28
100b6358:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b635b:	81 b8 54 02 00 00 68 	cmp    DWORD PTR [eax+0x254],0x168
100b6362:	01 00 00 
100b6365:	7c 0d                	jl     0x100b6374
100b6367:	c7 80 54 02 00 00 00 	mov    DWORD PTR [eax+0x254],0x0
100b636e:	00 00 00 
100b6371:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b6374:	66 0f 6e 80 54 02 00 	movd   xmm0,DWORD PTR [eax+0x254]
100b637b:	00 
100b637c:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100b637f:	51                   	push   ecx
100b6380:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100b6385:	6a 03                	push   0x3
100b6387:	e8 e4 87 f5 ff       	call   0x1000eb70
100b638c:	dd d8                	fstp   st(0)
100b638e:	8b ce                	mov    ecx,esi
100b6390:	e8 cb fb ff ff       	call   0x100b5f60
100b6395:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b6398:	6a 64                	push   0x64
100b639a:	6a 00                	push   0x0
100b639c:	83 ec 08             	sub    esp,0x8
100b639f:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100b63a6:	3f 
100b63a7:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100b63ae:	68 f4 20 1d 10       	push   0x101d20f4
100b63b3:	6a 04                	push   0x4
100b63b5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100b63bb:	e8 30 66 04 00       	call   0x100fc9f0
100b63c0:	83 c4 1c             	add    esp,0x1c
100b63c3:	5e                   	pop    esi
100b63c4:	5d                   	pop    ebp
100b63c5:	c2 04 00             	ret    0x4
