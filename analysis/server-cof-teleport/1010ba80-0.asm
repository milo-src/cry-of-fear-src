
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010ba80 <.text+0x10aa80>:
1010ba80:	55                   	push   ebp
1010ba81:	8b ec                	mov    ebp,esp
1010ba83:	51                   	push   ecx
1010ba84:	56                   	push   esi
1010ba85:	8b f1                	mov    esi,ecx
1010ba87:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1010ba8a:	f3 0f 10 42 50       	movss  xmm0,DWORD PTR [edx+0x50]
1010ba8f:	0f 2e 05 34 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f34
1010ba96:	9f                   	lahf
1010ba97:	f6 c4 44             	test   ah,0x44
1010ba9a:	7a 24                	jp     0x1010bac0
1010ba9c:	f3 0f 10 42 54       	movss  xmm0,DWORD PTR [edx+0x54]
1010baa1:	0f 2e 05 38 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f38
1010baa8:	9f                   	lahf
1010baa9:	f6 c4 44             	test   ah,0x44
1010baac:	7a 12                	jp     0x1010bac0
1010baae:	f3 0f 10 42 58       	movss  xmm0,DWORD PTR [edx+0x58]
1010bab3:	0f 2e 05 3c 2f 22 10 	ucomiss xmm0,DWORD PTR ds:0x10222f3c
1010baba:	9f                   	lahf
1010babb:	f6 c4 44             	test   ah,0x44
1010babe:	7b 0c                	jnp    0x1010bacc
1010bac0:	52                   	push   edx
1010bac1:	e8 ba 70 ff ff       	call   0x10102b80
1010bac6:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1010bac9:	83 c4 04             	add    esp,0x4
1010bacc:	c7 82 0c 01 00 00 01 	mov    DWORD PTR [edx+0x10c],0x1
1010bad3:	00 00 00 
1010bad6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010bad9:	c7 80 08 01 00 00 00 	mov    DWORD PTR [eax+0x108],0x0
1010bae0:	00 00 00 
1010bae3:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1010bae6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010baeb:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
1010baf1:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1010baf7:	51                   	push   ecx
1010baf8:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
1010bafe:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1010bb04:	68 a8 3e 1a 10       	push   0x101a3ea8
1010bb09:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1010bb0f:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1010bb12:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1010bb17:	83 c4 0c             	add    esp,0xc
1010bb1a:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1010bb21:	9f                   	lahf
1010bb22:	f6 c4 44             	test   ah,0x44
1010bb25:	7a 0d                	jp     0x1010bb34
1010bb27:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1010bb2a:	81 88 18 01 00 00 80 	or     DWORD PTR [eax+0x118],0x80
1010bb31:	00 00 00 
1010bb34:	5e                   	pop    esi
1010bb35:	8b e5                	mov    esp,ebp
1010bb37:	5d                   	pop    ebp
1010bb38:	c3                   	ret
