
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005c300 <.text+0x5b300>:
1005c300:	55                   	push   ebp
1005c301:	8b ec                	mov    ebp,esp
1005c303:	83 ec 0c             	sub    esp,0xc
1005c306:	8d 45 f4             	lea    eax,[ebp-0xc]
1005c309:	56                   	push   esi
1005c30a:	8b f1                	mov    esi,ecx
1005c30c:	51                   	push   ecx
1005c30d:	c7 04 24 b6 7e b2 3d 	mov    DWORD PTR [esp],0x3db27eb6
1005c314:	50                   	push   eax
1005c315:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005c31b:	e8 80 3b 08 00       	call   0x100dfea0
1005c320:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005c325:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
1005c32c:	00 
1005c32d:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
1005c330:	77 59                	ja     0x1005c38b
1005c332:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1005c339:	75 50                	jne    0x1005c38b
1005c33b:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1005c342:	75 10                	jne    0x1005c354
1005c344:	8b 06                	mov    eax,DWORD PTR [esi]
1005c346:	8b ce                	mov    ecx,esi
1005c348:	6a 00                	push   0x0
1005c34a:	6a 01                	push   0x1
1005c34c:	6a 01                	push   0x1
1005c34e:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005c354:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005c35a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005c35d:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005c363:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005c366:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005c36c:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005c372:	83 c4 04             	add    esp,0x4
1005c375:	50                   	push   eax
1005c376:	e8 15 30 fb ff       	call   0x1000f390
1005c37b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005c380:	83 c4 08             	add    esp,0x8
1005c383:	d8 00                	fadd   DWORD PTR [eax]
1005c385:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
1005c38b:	5e                   	pop    esi
1005c38c:	8b e5                	mov    esp,ebp
1005c38e:	5d                   	pop    ebp
1005c38f:	c3                   	ret
