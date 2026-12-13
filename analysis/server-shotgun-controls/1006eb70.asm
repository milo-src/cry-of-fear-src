
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006eb70 <.text+0x6db70>:
1006eb70:	55                   	push   ebp
1006eb71:	8b ec                	mov    ebp,esp
1006eb73:	51                   	push   ecx
1006eb74:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006eb79:	56                   	push   esi
1006eb7a:	8b f1                	mov    esi,ecx
1006eb7c:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1006eb80:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1006eb87:	00 
1006eb88:	0f 2f c1             	comiss xmm0,xmm1
1006eb8b:	0f 87 95 00 00 00    	ja     0x1006ec26
1006eb91:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1006eb98:	00 
1006eb99:	0f 2f c1             	comiss xmm0,xmm1
1006eb9c:	0f 87 84 00 00 00    	ja     0x1006ec26
1006eba2:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
1006eba9:	00 
1006ebaa:	0f 2f c1             	comiss xmm0,xmm1
1006ebad:	77 77                	ja     0x1006ec26
1006ebaf:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1006ebb6:	75 6e                	jne    0x1006ec26
1006ebb8:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1006ebbf:	75 65                	jne    0x1006ec26
1006ebc1:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006ebc7:	f6 80 b0 22 00 00 40 	test   BYTE PTR [eax+0x22b0],0x40
1006ebce:	74 56                	je     0x1006ec26
1006ebd0:	68 8c ec 1a 10       	push   0x101aec8c
1006ebd5:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1006ebdb:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1006ebde:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1006ebe3:	83 c4 04             	add    esp,0x4
1006ebe6:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1006ebed:	9f                   	lahf
1006ebee:	f6 c4 44             	test   ah,0x44
1006ebf1:	7a 09                	jp     0x1006ebfc
1006ebf3:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1006ebfa:	75 2a                	jne    0x1006ec26
1006ebfc:	8a 8e 78 01 00 00    	mov    cl,BYTE PTR [esi+0x178]
1006ec02:	84 c9                	test   cl,cl
1006ec04:	0f 94 c0             	sete   al
1006ec07:	84 c9                	test   cl,cl
1006ec09:	88 86 78 01 00 00    	mov    BYTE PTR [esi+0x178],al
1006ec0f:	8b ce                	mov    ecx,esi
1006ec11:	8b 06                	mov    eax,DWORD PTR [esi]
1006ec13:	75 0b                	jne    0x1006ec20
1006ec15:	ff 90 2c 01 00 00    	call   DWORD PTR [eax+0x12c]
1006ec1b:	5e                   	pop    esi
1006ec1c:	8b e5                	mov    esp,ebp
1006ec1e:	5d                   	pop    ebp
1006ec1f:	c3                   	ret
1006ec20:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
1006ec26:	5e                   	pop    esi
1006ec27:	8b e5                	mov    esp,ebp
1006ec29:	5d                   	pop    ebp
1006ec2a:	c3                   	ret
