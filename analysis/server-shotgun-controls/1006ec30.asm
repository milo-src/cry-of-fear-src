
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006ec30 <.text+0x6dc30>:
1006ec30:	55                   	push   ebp
1006ec31:	8b ec                	mov    ebp,esp
1006ec33:	83 ec 0c             	sub    esp,0xc
1006ec36:	8d 45 f4             	lea    eax,[ebp-0xc]
1006ec39:	56                   	push   esi
1006ec3a:	8b f1                	mov    esi,ecx
1006ec3c:	51                   	push   ecx
1006ec3d:	c7 04 24 b6 7e b2 3d 	mov    DWORD PTR [esp],0x3db27eb6
1006ec44:	50                   	push   eax
1006ec45:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1006ec4b:	e8 50 12 07 00       	call   0x100dfea0
1006ec50:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006ec55:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
1006ec5c:	00 
1006ec5d:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1006ec61:	0f 2f c1             	comiss xmm0,xmm1
1006ec64:	0f 87 80 00 00 00    	ja     0x1006ecea
1006ec6a:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1006ec71:	00 
1006ec72:	0f 2f c1             	comiss xmm0,xmm1
1006ec75:	77 73                	ja     0x1006ecea
1006ec77:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1006ec7e:	00 
1006ec7f:	0f 2f c1             	comiss xmm0,xmm1
1006ec82:	77 66                	ja     0x1006ecea
1006ec84:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1006ec8b:	75 5d                	jne    0x1006ecea
1006ec8d:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1006ec94:	75 54                	jne    0x1006ecea
1006ec96:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1006ec9d:	8b ce                	mov    ecx,esi
1006ec9f:	8b 06                	mov    eax,DWORD PTR [esi]
1006eca1:	6a 00                	push   0x0
1006eca3:	6a 01                	push   0x1
1006eca5:	74 04                	je     0x1006ecab
1006eca7:	6a 0f                	push   0xf
1006eca9:	eb 02                	jmp    0x1006ecad
1006ecab:	6a 00                	push   0x0
1006ecad:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006ecb3:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006ecb9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006ecbc:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1006ecc2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006ecc5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006eccb:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1006ecd1:	83 c4 04             	add    esp,0x4
1006ecd4:	50                   	push   eax
1006ecd5:	e8 b6 06 fa ff       	call   0x1000f390
1006ecda:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006ecdf:	83 c4 08             	add    esp,0x8
1006ece2:	d8 00                	fadd   DWORD PTR [eax]
1006ece4:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
1006ecea:	5e                   	pop    esi
1006eceb:	8b e5                	mov    esp,ebp
1006eced:	5d                   	pop    ebp
1006ecee:	c3                   	ret
