
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003ff10 <.text+0x3ef10>:
1003ff10:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ff15:	ba 94 f4 1a 10       	mov    edx,0x101af494
1003ff1a:	56                   	push   esi
1003ff1b:	8b f1                	mov    esi,ecx
1003ff1d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
1003ff23:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003ff26:	89 10                	mov    DWORD PTR [eax],edx
1003ff28:	8b 06                	mov    eax,DWORD PTR [esi]
1003ff2a:	ff 50 30             	call   DWORD PTR [eax+0x30]
1003ff2d:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
1003ff33:	85 c9                	test   ecx,ecx
1003ff35:	74 10                	je     0x1003ff47
1003ff37:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ff3c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003ff42:	03 c1                	add    eax,ecx
1003ff44:	50                   	push   eax
1003ff45:	eb 05                	jmp    0x1003ff4c
1003ff47:	68 a8 f4 1a 10       	push   0x101af4a8
1003ff4c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003ff4f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003ff55:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1003ff5b:	83 c4 08             	add    esp,0x8
1003ff5e:	c7 86 68 01 00 00 01 	mov    DWORD PTR [esi+0x168],0x1
1003ff65:	00 00 00 
1003ff68:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
1003ff6f:	c7 86 58 01 00 00 05 	mov    DWORD PTR [esi+0x158],0x5
1003ff76:	00 00 00 
1003ff79:	c7 86 5c 01 00 00 9a 	mov    DWORD PTR [esi+0x15c],0x29a
1003ff80:	02 00 00 
1003ff83:	75 23                	jne    0x1003ffa8
1003ff85:	66 66 66 0f 1f 84 00 	data16 data16 nop WORD PTR [eax+eax*1+0x0]
1003ff8c:	00 00 00 00 
1003ff90:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ff95:	b9 d4 f4 1a 10       	mov    ecx,0x101af4d4
1003ff9a:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1003ffa0:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
1003ffa6:	74 e8                	je     0x1003ff90
1003ffa8:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
1003ffae:	85 c0                	test   eax,eax
1003ffb0:	74 06                	je     0x1003ffb8
1003ffb2:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
1003ffb8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003ffbb:	b9 a8 f4 1a 10       	mov    ecx,0x101af4a8
1003ffc0:	c7 80 60 01 00 00 63 	mov    DWORD PTR [eax+0x160],0x63
1003ffc7:	00 00 00 
1003ffca:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ffcf:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1003ffd5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003ffd8:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
1003ffde:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
1003ffe5:	00 
1003ffe6:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
1003ffed:	f3 0f 2c c0          	cvttss2si eax,xmm0
1003fff1:	77 05                	ja     0x1003fff8
1003fff3:	b8 64 00 00 00       	mov    eax,0x64
1003fff8:	89 86 f4 01 00 00    	mov    DWORD PTR [esi+0x1f4],eax
1003fffe:	8b ce                	mov    ecx,esi
10040000:	5e                   	pop    esi
10040001:	e9 4a d1 0d 00       	jmp    0x1011d150
