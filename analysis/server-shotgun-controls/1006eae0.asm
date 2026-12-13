
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006eae0 <.text+0x6dae0>:
1006eae0:	56                   	push   esi
1006eae1:	8b f1                	mov    esi,ecx
1006eae3:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
1006eaea:	74 4b                	je     0x1006eb37
1006eaec:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006eaf2:	6a 01                	push   0x1
1006eaf4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006eaf7:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
1006eafe:	00 00 00 
1006eb01:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1006eb07:	8b 01                	mov    eax,DWORD PTR [ecx]
1006eb09:	ff 71 04             	push   DWORD PTR [ecx+0x4]
1006eb0c:	ff 50 6c             	call   DWORD PTR [eax+0x6c]
1006eb0f:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1006eb15:	6a 01                	push   0x1
1006eb17:	51                   	push   ecx
1006eb18:	83 ec 0c             	sub    esp,0xc
1006eb1b:	8b 01                	mov    eax,DWORD PTR [ecx]
1006eb1d:	54                   	push   esp
1006eb1e:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
1006eb24:	6a 01                	push   0x1
1006eb26:	6a 00                	push   0x0
1006eb28:	68 0c 92 1b 10       	push   0x101b920c
1006eb2d:	e8 0e 7f 0a 00       	call   0x10116a40
1006eb32:	83 c4 20             	add    esp,0x20
1006eb35:	5e                   	pop    esi
1006eb36:	c3                   	ret
1006eb37:	8b 06                	mov    eax,DWORD PTR [esi]
1006eb39:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
1006eb3f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006eb44:	8b ce                	mov    ecx,esi
1006eb46:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1006eb4a:	8b 06                	mov    eax,DWORD PTR [esi]
1006eb4c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006eb4f:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
1006eb56:	10 
1006eb57:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1006eb5b:	f3 0f 11 86 b0 01 00 	movss  DWORD PTR [esi+0x1b0],xmm0
1006eb62:	00 
1006eb63:	5e                   	pop    esi
1006eb64:	ff a0 7c 01 00 00    	jmp    DWORD PTR [eax+0x17c]
