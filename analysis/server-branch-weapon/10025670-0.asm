
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10025670 <.text+0x24670>:
10025670:	55                   	push   ebp
10025671:	8b ec                	mov    ebp,esp
10025673:	51                   	push   ecx
10025674:	56                   	push   esi
10025675:	8b f1                	mov    esi,ecx
10025677:	6a 00                	push   0x0
10025679:	6a 01                	push   0x1
1002567b:	6a 02                	push   0x2
1002567d:	8b 06                	mov    eax,DWORD PTR [esi]
1002567f:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10025685:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1002568b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002568e:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10025694:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10025697:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002569d:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100256a3:	83 c4 04             	add    esp,0x4
100256a6:	50                   	push   eax
100256a7:	e8 e4 9c fe ff       	call   0x1000f390
100256ac:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100256b1:	83 c4 08             	add    esp,0x8
100256b4:	d8 00                	fadd   DWORD PTR [eax]
100256b6:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100256bc:	5e                   	pop    esi
100256bd:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
100256c0:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100256c5:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
100256cc:	00 
100256cd:	8b e5                	mov    esp,ebp
100256cf:	5d                   	pop    ebp
100256d0:	c3                   	ret
