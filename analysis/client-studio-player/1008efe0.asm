
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008efe0 <.text+0x8dfe0>:
1008efe0:	57                   	push   edi
1008efe1:	6a 00                	push   0x0
1008efe3:	8b f9                	mov    edi,ecx
1008efe5:	ff 15 44 58 54 10    	call   DWORD PTR ds:0x10545844
1008efeb:	8b 47 2c             	mov    eax,DWORD PTR [edi+0x2c]
1008efee:	83 c4 04             	add    esp,0x4
1008eff1:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008eff6:	0f 2e 05 e0 e3 13 10 	ucomiss xmm0,DWORD PTR ds:0x1013e3e0
1008effd:	9f                   	lahf
1008effe:	f6 c4 44             	test   ah,0x44
1008f001:	7a 08                	jp     0x1008f00b
1008f003:	ff 15 20 58 54 10    	call   DWORD PTR ds:0x10545820
1008f009:	eb 4d                	jmp    0x1008f058
1008f00b:	0f 2e 05 e8 ee 13 10 	ucomiss xmm0,DWORD PTR ds:0x1013eee8
1008f012:	9f                   	lahf
1008f013:	f6 c4 44             	test   ah,0x44
1008f016:	7a 08                	jp     0x1008f020
1008f018:	ff 15 18 58 54 10    	call   DWORD PTR ds:0x10545818
1008f01e:	eb 38                	jmp    0x1008f058
1008f020:	8b 47 44             	mov    eax,DWORD PTR [edi+0x44]
1008f023:	56                   	push   esi
1008f024:	33 f6                	xor    esi,esi
1008f026:	39 b0 cc 00 00 00    	cmp    DWORD PTR [eax+0xcc],esi
1008f02c:	7e 29                	jle    0x1008f057
1008f02e:	53                   	push   ebx
1008f02f:	8d 5f 4c             	lea    ebx,[edi+0x4c]
1008f032:	8d 47 48             	lea    eax,[edi+0x48]
1008f035:	53                   	push   ebx
1008f036:	50                   	push   eax
1008f037:	56                   	push   esi
1008f038:	ff 15 00 58 54 10    	call   DWORD PTR ds:0x10545800
1008f03e:	83 c4 0c             	add    esp,0xc
1008f041:	ff 15 14 58 54 10    	call   DWORD PTR ds:0x10545814
1008f047:	8b 47 44             	mov    eax,DWORD PTR [edi+0x44]
1008f04a:	46                   	inc    esi
1008f04b:	3b b0 cc 00 00 00    	cmp    esi,DWORD PTR [eax+0xcc]
1008f051:	8d 47 48             	lea    eax,[edi+0x48]
1008f054:	7c df                	jl     0x1008f035
1008f056:	5b                   	pop    ebx
1008f057:	5e                   	pop    esi
1008f058:	8b 4f 2c             	mov    ecx,DWORD PTR [edi+0x2c]
1008f05b:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
1008f060:	0f 2e 05 00 ef 13 10 	ucomiss xmm0,DWORD PTR ds:0x1013ef00
1008f067:	9f                   	lahf
1008f068:	f6 c4 44             	test   ah,0x44
1008f06b:	7a 24                	jp     0x1008f091
1008f06d:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
1008f072:	6a 05                	push   0x5
1008f074:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1008f077:	ff d0                	call   eax
1008f079:	ff 15 18 58 54 10    	call   DWORD PTR ds:0x10545818
1008f07f:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
1008f084:	6a 00                	push   0x0
1008f086:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1008f089:	ff d0                	call   eax
1008f08b:	8b 4f 2c             	mov    ecx,DWORD PTR [edi+0x2c]
1008f08e:	83 c4 08             	add    esp,0x8
1008f091:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
1008f096:	0f 2e 05 30 f5 13 10 	ucomiss xmm0,DWORD PTR ds:0x1013f530
1008f09d:	5f                   	pop    edi
1008f09e:	9f                   	lahf
1008f09f:	f6 c4 44             	test   ah,0x44
1008f0a2:	7a 06                	jp     0x1008f0aa
1008f0a4:	ff 15 1c 58 54 10    	call   DWORD PTR ds:0x1054581c
1008f0aa:	ff 25 48 58 54 10    	jmp    DWORD PTR ds:0x10545848
