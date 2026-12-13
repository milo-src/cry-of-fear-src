
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10065b80 <.text+0x64b80>:
10065b80:	56                   	push   esi
10065b81:	8b f1                	mov    esi,ecx
10065b83:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
10065b8a:	74 4b                	je     0x10065bd7
10065b8c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10065b92:	6a 01                	push   0x1
10065b94:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10065b97:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
10065b9e:	00 00 00 
10065ba1:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10065ba7:	8b 01                	mov    eax,DWORD PTR [ecx]
10065ba9:	ff 71 04             	push   DWORD PTR [ecx+0x4]
10065bac:	ff 50 6c             	call   DWORD PTR [eax+0x6c]
10065baf:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10065bb5:	6a 01                	push   0x1
10065bb7:	51                   	push   ecx
10065bb8:	83 ec 0c             	sub    esp,0xc
10065bbb:	8b 01                	mov    eax,DWORD PTR [ecx]
10065bbd:	54                   	push   esp
10065bbe:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
10065bc4:	6a 01                	push   0x1
10065bc6:	6a 00                	push   0x0
10065bc8:	68 ac de 1a 10       	push   0x101adeac
10065bcd:	e8 6e 0e 0b 00       	call   0x10116a40
10065bd2:	83 c4 20             	add    esp,0x20
10065bd5:	5e                   	pop    esi
10065bd6:	c3                   	ret
10065bd7:	8b 06                	mov    eax,DWORD PTR [esi]
10065bd9:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
10065bdf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10065be4:	8b ce                	mov    ecx,esi
10065be6:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10065bea:	8b 06                	mov    eax,DWORD PTR [esi]
10065bec:	0f 5a c0             	cvtps2pd xmm0,xmm0
10065bef:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
10065bf6:	10 
10065bf7:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10065bfb:	f3 0f 11 86 b0 01 00 	movss  DWORD PTR [esi+0x1b0],xmm0
10065c02:	00 
10065c03:	5e                   	pop    esi
10065c04:	ff a0 7c 01 00 00    	jmp    DWORD PTR [eax+0x17c]
