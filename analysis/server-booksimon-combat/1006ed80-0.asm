
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006ed80 <.text+0x6dd80>:
1006ed80:	55                   	push   ebp
1006ed81:	8b ec                	mov    ebp,esp
1006ed83:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1006ed86:	56                   	push   esi
1006ed87:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
1006ed8e:	00 
1006ed8f:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1006ed96:	9f                   	lahf
1006ed97:	f6 c4 44             	test   ah,0x44
1006ed9a:	7a 09                	jp     0x1006eda5
1006ed9c:	83 b9 84 03 00 00 03 	cmp    DWORD PTR [ecx+0x384],0x3
1006eda3:	75 51                	jne    0x1006edf6
1006eda5:	f3 0f 10 05 04 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f04
1006edac:	10 
1006edad:	0f 2f 45 0c          	comiss xmm0,DWORD PTR [ebp+0xc]
1006edb1:	72 43                	jb     0x1006edf6
1006edb3:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
1006edb8:	0f 5a c0             	cvtps2pd xmm0,xmm0
1006edbb:	66 0f 2f 05 58 1e 1a 	comisd xmm0,QWORD PTR ds:0x101a1e58
1006edc2:	10 
1006edc3:	72 31                	jb     0x1006edf6
1006edc5:	8d b1 84 01 00 00    	lea    esi,[ecx+0x184]
1006edcb:	8b ce                	mov    ecx,esi
1006edcd:	e8 ae 89 fa ff       	call   0x10017780
1006edd2:	85 c0                	test   eax,eax
1006edd4:	74 20                	je     0x1006edf6
1006edd6:	8b ce                	mov    ecx,esi
1006edd8:	e8 c3 89 fa ff       	call   0x100177a0
1006eddd:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006ede0:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x200
1006ede7:	02 00 00 
1006edea:	74 0a                	je     0x1006edf6
1006edec:	b8 01 00 00 00       	mov    eax,0x1
1006edf1:	5e                   	pop    esi
1006edf2:	5d                   	pop    ebp
1006edf3:	c2 08 00             	ret    0x8
1006edf6:	33 c0                	xor    eax,eax
1006edf8:	5e                   	pop    esi
1006edf9:	5d                   	pop    ebp
1006edfa:	c2 08 00             	ret    0x8
