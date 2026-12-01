
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10094330 <.text+0x93330>:
10094330:	55                   	push   ebp
10094331:	8b ec                	mov    ebp,esp
10094333:	56                   	push   esi
10094334:	8b f1                	mov    esi,ecx
10094336:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10094339:	8b 88 a4 01 00 00    	mov    ecx,DWORD PTR [eax+0x1a4]
1009433f:	f6 c1 30             	test   cl,0x30
10094342:	74 27                	je     0x1009436b
10094344:	f6 c1 10             	test   cl,0x10
10094347:	74 0e                	je     0x10094357
10094349:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1009434c:	e8 3f 5f 08 00       	call   0x1011a290
10094351:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10094354:	83 c4 04             	add    esp,0x4
10094357:	f6 80 a4 01 00 00 20 	test   BYTE PTR [eax+0x1a4],0x20
1009435e:	74 0b                	je     0x1009436b
10094360:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10094363:	e8 28 5f 08 00       	call   0x1011a290
10094368:	83 c4 04             	add    esp,0x4
1009436b:	5e                   	pop    esi
1009436c:	5d                   	pop    ebp
1009436d:	c2 08 00             	ret    0x8
