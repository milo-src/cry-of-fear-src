
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10052aa0 <.text+0x51aa0>:
10052aa0:	55                   	push   ebp
10052aa1:	8b ec                	mov    ebp,esp
10052aa3:	56                   	push   esi
10052aa4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10052aa7:	57                   	push   edi
10052aa8:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
10052aab:	57                   	push   edi
10052aac:	ff 15 dc 26 1b 10    	call   DWORD PTR ds:0x101b26dc
10052ab2:	83 c4 04             	add    esp,0x4
10052ab5:	85 c0                	test   eax,eax
10052ab7:	74 57                	je     0x10052b10
10052ab9:	8b 80 64 03 00 00    	mov    eax,DWORD PTR [eax+0x364]
10052abf:	85 c0                	test   eax,eax
10052ac1:	74 4d                	je     0x10052b10
10052ac3:	50                   	push   eax
10052ac4:	ff 15 dc 26 1b 10    	call   DWORD PTR ds:0x101b26dc
10052aca:	83 c4 04             	add    esp,0x4
10052acd:	85 c0                	test   eax,eax
10052acf:	74 3f                	je     0x10052b10
10052ad1:	c7 05 74 a4 1b 10 01 	mov    DWORD PTR ds:0x101ba474,0x1
10052ad8:	00 00 00 
10052adb:	8b 46 38             	mov    eax,DWORD PTR [esi+0x38]
10052ade:	a3 78 a4 1b 10       	mov    ds:0x101ba478,eax
10052ae3:	f3 0f 10 4e 18       	movss  xmm1,DWORD PTR [esi+0x18]
10052ae8:	f3 0f 10 56 1c       	movss  xmm2,DWORD PTR [esi+0x1c]
10052aed:	f3 0f 10 46 14       	movss  xmm0,DWORD PTR [esi+0x14]
10052af2:	f3 0f 11 05 80 a4 1b 	movss  DWORD PTR ds:0x101ba480,xmm0
10052af9:	10 
10052afa:	f3 0f 11 0d 84 a4 1b 	movss  DWORD PTR ds:0x101ba484,xmm1
10052b01:	10 
10052b02:	f3 0f 11 15 88 a4 1b 	movss  DWORD PTR ds:0x101ba488,xmm2
10052b09:	10 
10052b0a:	89 3d 7c a4 1b 10    	mov    DWORD PTR ds:0x101ba47c,edi
10052b10:	5f                   	pop    edi
10052b11:	5e                   	pop    esi
10052b12:	5d                   	pop    ebp
10052b13:	c3                   	ret
