
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10015ee0 <.text+0x14ee0>:
10015ee0:	55                   	push   ebp
10015ee1:	8b ec                	mov    ebp,esp
10015ee3:	57                   	push   edi
10015ee4:	8b f9                	mov    edi,ecx
10015ee6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10015ee9:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
10015eef:	85 c9                	test   ecx,ecx
10015ef1:	74 5d                	je     0x10015f50
10015ef3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10015ef8:	56                   	push   esi
10015ef9:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10015eff:	03 c1                	add    eax,ecx
10015f01:	50                   	push   eax
10015f02:	6a 00                	push   0x0
10015f04:	e8 87 26 10 00       	call   0x10118590
10015f09:	8b f0                	mov    esi,eax
10015f0b:	83 c4 08             	add    esp,0x8
10015f0e:	85 f6                	test   esi,esi
10015f10:	74 3d                	je     0x10015f4f
10015f12:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
10015f17:	8b 16                	mov    edx,DWORD PTR [esi]
10015f19:	51                   	push   ecx
10015f1a:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10015f1f:	8b ce                	mov    ecx,esi
10015f21:	6a 02                	push   0x2
10015f23:	57                   	push   edi
10015f24:	57                   	push   edi
10015f25:	ff 92 e8 00 00 00    	call   DWORD PTR [edx+0xe8]
10015f2b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10015f30:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10015f33:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10015f39:	03 81 cc 01 00 00    	add    eax,DWORD PTR [ecx+0x1cc]
10015f3f:	50                   	push   eax
10015f40:	56                   	push   esi
10015f41:	e8 4a 26 10 00       	call   0x10118590
10015f46:	8b f0                	mov    esi,eax
10015f48:	83 c4 08             	add    esp,0x8
10015f4b:	85 f6                	test   esi,esi
10015f4d:	75 c3                	jne    0x10015f12
10015f4f:	5e                   	pop    esi
10015f50:	5f                   	pop    edi
10015f51:	5d                   	pop    ebp
10015f52:	c2 04 00             	ret    0x4
