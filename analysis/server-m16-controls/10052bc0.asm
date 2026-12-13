
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10052bc0 <.text+0x51bc0>:
10052bc0:	56                   	push   esi
10052bc1:	8b f1                	mov    esi,ecx
10052bc3:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
10052bca:	74 4b                	je     0x10052c17
10052bcc:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10052bd2:	6a 01                	push   0x1
10052bd4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10052bd7:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
10052bde:	00 00 00 
10052be1:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10052be7:	8b 01                	mov    eax,DWORD PTR [ecx]
10052be9:	ff 71 04             	push   DWORD PTR [ecx+0x4]
10052bec:	ff 50 6c             	call   DWORD PTR [eax+0x6c]
10052bef:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10052bf5:	6a 01                	push   0x1
10052bf7:	51                   	push   ecx
10052bf8:	83 ec 0c             	sub    esp,0xc
10052bfb:	8b 01                	mov    eax,DWORD PTR [ecx]
10052bfd:	54                   	push   esp
10052bfe:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
10052c04:	6a 01                	push   0x1
10052c06:	6a 00                	push   0x0
10052c08:	68 3c 24 1b 10       	push   0x101b243c
10052c0d:	e8 2e 3e 0c 00       	call   0x10116a40
10052c12:	83 c4 20             	add    esp,0x20
10052c15:	5e                   	pop    esi
10052c16:	c3                   	ret
10052c17:	8b 06                	mov    eax,DWORD PTR [esi]
10052c19:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
10052c1f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10052c24:	8b ce                	mov    ecx,esi
10052c26:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10052c2a:	8b 06                	mov    eax,DWORD PTR [esi]
10052c2c:	0f 5a c0             	cvtps2pd xmm0,xmm0
10052c2f:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
10052c36:	10 
10052c37:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10052c3b:	f3 0f 11 86 b0 01 00 	movss  DWORD PTR [esi+0x1b0],xmm0
10052c42:	00 
10052c43:	5e                   	pop    esi
10052c44:	ff a0 7c 01 00 00    	jmp    DWORD PTR [eax+0x17c]
