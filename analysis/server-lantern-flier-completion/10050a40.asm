
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10050a40 <.text+0x4fa40>:
10050a40:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10050a45:	56                   	push   esi
10050a46:	8b f1                	mov    esi,ecx
10050a48:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10050a4c:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
10050a53:	00 
10050a54:	0f 2f c1             	comiss xmm0,xmm1
10050a57:	77 5b                	ja     0x10050ab4
10050a59:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10050a60:	00 
10050a61:	0f 2f c1             	comiss xmm0,xmm1
10050a64:	77 4e                	ja     0x10050ab4
10050a66:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10050a6d:	75 45                	jne    0x10050ab4
10050a6f:	8b 06                	mov    eax,DWORD PTR [esi]
10050a71:	6a 00                	push   0x0
10050a73:	6a 01                	push   0x1
10050a75:	6a 02                	push   0x2
10050a77:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10050a7d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10050a83:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10050a86:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10050a8c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10050a8f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10050a95:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10050a9b:	83 c4 04             	add    esp,0x4
10050a9e:	50                   	push   eax
10050a9f:	e8 ec e8 fb ff       	call   0x1000f390
10050aa4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10050aa9:	83 c4 08             	add    esp,0x8
10050aac:	d8 00                	fadd   DWORD PTR [eax]
10050aae:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
10050ab4:	5e                   	pop    esi
10050ab5:	c3                   	ret
