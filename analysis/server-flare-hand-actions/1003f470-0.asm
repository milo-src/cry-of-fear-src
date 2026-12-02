
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003f470 <.text+0x3e470>:
1003f470:	55                   	push   ebp
1003f471:	8b ec                	mov    ebp,esp
1003f473:	51                   	push   ecx
1003f474:	56                   	push   esi
1003f475:	8b f1                	mov    esi,ecx
1003f477:	e8 a4 b6 0d 00       	call   0x1011ab20
1003f47c:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
1003f483:	00 
1003f484:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1003f487:	0f 2f 45 fc          	comiss xmm0,DWORD PTR [ebp-0x4]
1003f48b:	0f 87 83 00 00 00    	ja     0x1003f514
1003f491:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1003f498:	75 7a                	jne    0x1003f514
1003f49a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003f49f:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1003f4a6:	00 
1003f4a7:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1003f4ab:	0f 2f c1             	comiss xmm0,xmm1
1003f4ae:	77 64                	ja     0x1003f514
1003f4b0:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1003f4b7:	00 
1003f4b8:	0f 2f c1             	comiss xmm0,xmm1
1003f4bb:	77 57                	ja     0x1003f514
1003f4bd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003f4c0:	8b ce                	mov    ecx,esi
1003f4c2:	8b 16                	mov    edx,DWORD PTR [esi]
1003f4c4:	6a 00                	push   0x0
1003f4c6:	6a 01                	push   0x1
1003f4c8:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1003f4cf:	75 04                	jne    0x1003f4d5
1003f4d1:	6a 05                	push   0x5
1003f4d3:	eb 02                	jmp    0x1003f4d7
1003f4d5:	6a 02                	push   0x2
1003f4d7:	ff 92 98 01 00 00    	call   DWORD PTR [edx+0x198]
1003f4dd:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003f4e3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003f4e6:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003f4ec:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003f4ef:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003f4f5:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003f4fb:	83 c4 04             	add    esp,0x4
1003f4fe:	50                   	push   eax
1003f4ff:	e8 8c fe fc ff       	call   0x1000f390
1003f504:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003f509:	83 c4 08             	add    esp,0x8
1003f50c:	d8 00                	fadd   DWORD PTR [eax]
1003f50e:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
1003f514:	5e                   	pop    esi
1003f515:	8b e5                	mov    esp,ebp
1003f517:	5d                   	pop    ebp
1003f518:	c3                   	ret
