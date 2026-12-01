
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b8e50 <.text+0xb7e50>:
100b8e50:	55                   	push   ebp
100b8e51:	8b ec                	mov    ebp,esp
100b8e53:	83 e4 f8             	and    esp,0xfffffff8
100b8e56:	83 ec 34             	sub    esp,0x34
100b8e59:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b8e5e:	53                   	push   ebx
100b8e5f:	8b d9                	mov    ebx,ecx
100b8e61:	56                   	push   esi
100b8e62:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b8e68:	57                   	push   edi
100b8e69:	8b 53 04             	mov    edx,DWORD PTR [ebx+0x4]
100b8e6c:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
100b8e6f:	03 82 d4 01 00 00    	add    eax,DWORD PTR [edx+0x1d4]
100b8e75:	50                   	push   eax
100b8e76:	57                   	push   edi
100b8e77:	8d 44 24 18          	lea    eax,[esp+0x18]
100b8e7b:	53                   	push   ebx
100b8e7c:	50                   	push   eax
100b8e7d:	e8 be f3 ff ff       	call   0x100b8240
100b8e82:	8b 73 04             	mov    esi,DWORD PTR [ebx+0x4]
100b8e85:	8d 44 24 20          	lea    eax,[esp+0x20]
100b8e89:	50                   	push   eax
100b8e8a:	8d 44 24 48          	lea    eax,[esp+0x48]
100b8e8e:	50                   	push   eax
100b8e8f:	e8 3c 1a 06 00       	call   0x1011a8d0
100b8e94:	f3 0f 10 56 54       	movss  xmm2,DWORD PTR [esi+0x54]
100b8e99:	f3 0f 10 4e 58       	movss  xmm1,DWORD PTR [esi+0x58]
100b8e9e:	f3 0f 10 46 50       	movss  xmm0,DWORD PTR [esi+0x50]
100b8ea3:	f3 0f 58 50 04       	addss  xmm2,DWORD PTR [eax+0x4]
100b8ea8:	f3 0f 58 48 08       	addss  xmm1,DWORD PTR [eax+0x8]
100b8ead:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100b8eb1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b8eb6:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100b8eb9:	f3 0f 11 54 24 38    	movss  DWORD PTR [esp+0x38],xmm2
100b8ebf:	f3 0f 11 4c 24 3c    	movss  DWORD PTR [esp+0x3c],xmm1
100b8ec5:	f3 0f 11 44 24 34    	movss  DWORD PTR [esp+0x34],xmm0
100b8ecb:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b8ed1:	03 81 d8 01 00 00    	add    eax,DWORD PTR [ecx+0x1d8]
100b8ed7:	50                   	push   eax
100b8ed8:	57                   	push   edi
100b8ed9:	8d 44 24 48          	lea    eax,[esp+0x48]
100b8edd:	53                   	push   ebx
100b8ede:	50                   	push   eax
100b8edf:	e8 5c f3 ff ff       	call   0x100b8240
100b8ee4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b8ee9:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100b8eec:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b8ef2:	03 81 ec 01 00 00    	add    eax,DWORD PTR [ecx+0x1ec]
100b8ef8:	50                   	push   eax
100b8ef9:	57                   	push   edi
100b8efa:	e8 e1 f2 ff ff       	call   0x100b81e0
100b8eff:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100b8f02:	83 c4 30             	add    esp,0x30
100b8f05:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
100b8f09:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
100b8f10:	75 53                	jne    0x100b8f65
100b8f12:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
100b8f18:	f3 0f 10 44 24 14    	movss  xmm0,DWORD PTR [esp+0x14]
100b8f1e:	f3 0f 59 c0          	mulss  xmm0,xmm0
100b8f22:	f3 0f 59 c9          	mulss  xmm1,xmm1
100b8f26:	f3 0f 58 c8          	addss  xmm1,xmm0
100b8f2a:	f3 0f 10 44 24 18    	movss  xmm0,DWORD PTR [esp+0x18]
100b8f30:	f3 0f 59 c0          	mulss  xmm0,xmm0
100b8f34:	f3 0f 58 c8          	addss  xmm1,xmm0
100b8f38:	0f 5a c1             	cvtps2pd xmm0,xmm1
100b8f3b:	0f 57 c9             	xorps  xmm1,xmm1
100b8f3e:	66 0f 2e c8          	ucomisd xmm1,xmm0
100b8f42:	77 10                	ja     0x100b8f54
100b8f44:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100b8f48:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100b8f4c:	f3 0f 59 44 24 0c    	mulss  xmm0,DWORD PTR [esp+0xc]
100b8f52:	eb 17                	jmp    0x100b8f6b
100b8f54:	e8 37 2f 0b 00       	call   0x1016be90
100b8f59:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
100b8f5d:	f3 0f 59 44 24 0c    	mulss  xmm0,DWORD PTR [esp+0xc]
100b8f63:	eb 06                	jmp    0x100b8f6b
100b8f65:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
100b8f6b:	8d 44 24 1c          	lea    eax,[esp+0x1c]
100b8f6f:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
100b8f75:	50                   	push   eax
100b8f76:	e8 a5 03 06 00       	call   0x10119320
100b8f7b:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100b8f81:	83 c4 04             	add    esp,0x4
100b8f84:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
100b8f8a:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b8f8d:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
100b8f92:	f3 0f 59 c1          	mulss  xmm0,xmm1
100b8f96:	5f                   	pop    edi
100b8f97:	5e                   	pop    esi
100b8f98:	5b                   	pop    ebx
100b8f99:	f3 0f 58 44 24 1c    	addss  xmm0,DWORD PTR [esp+0x1c]
100b8f9f:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100b8fa3:	f3 0f 10 41 2c       	movss  xmm0,DWORD PTR [ecx+0x2c]
100b8fa8:	f3 0f 59 c1          	mulss  xmm0,xmm1
100b8fac:	f3 0f 58 44 24 20    	addss  xmm0,DWORD PTR [esp+0x20]
100b8fb2:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100b8fb7:	f3 0f 10 41 30       	movss  xmm0,DWORD PTR [ecx+0x30]
100b8fbc:	f3 0f 59 c1          	mulss  xmm0,xmm1
100b8fc0:	f3 0f 58 44 24 24    	addss  xmm0,DWORD PTR [esp+0x24]
100b8fc6:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b8fcb:	8b e5                	mov    esp,ebp
100b8fcd:	5d                   	pop    ebp
100b8fce:	c2 08 00             	ret    0x8
