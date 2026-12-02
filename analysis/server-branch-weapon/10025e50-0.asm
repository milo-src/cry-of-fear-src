
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10025e50 <.text+0x24e50>:
10025e50:	55                   	push   ebp
10025e51:	8b ec                	mov    ebp,esp
10025e53:	51                   	push   ecx
10025e54:	56                   	push   esi
10025e55:	8b f1                	mov    esi,ecx
10025e57:	e8 c4 4c 0f 00       	call   0x1011ab20
10025e5c:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
10025e63:	00 
10025e64:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10025e67:	0f 2f 45 fc          	comiss xmm0,DWORD PTR [ebp-0x4]
10025e6b:	77 6a                	ja     0x10025ed7
10025e6d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025e72:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10025e79:	00 
10025e7a:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10025e7e:	0f 2f c1             	comiss xmm0,xmm1
10025e81:	77 54                	ja     0x10025ed7
10025e83:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10025e8a:	00 
10025e8b:	0f 2f c1             	comiss xmm0,xmm1
10025e8e:	77 47                	ja     0x10025ed7
10025e90:	8b 06                	mov    eax,DWORD PTR [esi]
10025e92:	8b ce                	mov    ecx,esi
10025e94:	6a 00                	push   0x0
10025e96:	6a 01                	push   0x1
10025e98:	6a 00                	push   0x0
10025e9a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10025ea0:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10025ea6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10025ea9:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10025eaf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10025eb2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10025eb8:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10025ebe:	83 c4 04             	add    esp,0x4
10025ec1:	50                   	push   eax
10025ec2:	e8 c9 94 fe ff       	call   0x1000f390
10025ec7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025ecc:	83 c4 08             	add    esp,0x8
10025ecf:	d8 00                	fadd   DWORD PTR [eax]
10025ed1:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
10025ed7:	5e                   	pop    esi
10025ed8:	8b e5                	mov    esp,ebp
10025eda:	5d                   	pop    ebp
10025edb:	c3                   	ret
