
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10035f40 <.text+0x34f40>:
10035f40:	55                   	push   ebp
10035f41:	8b ec                	mov    ebp,esp
10035f43:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10035f48:	53                   	push   ebx
10035f49:	8a 5d 08             	mov    bl,BYTE PTR [ebp+0x8]
10035f4c:	56                   	push   esi
10035f4d:	8b f1                	mov    esi,ecx
10035f4f:	84 db                	test   bl,bl
10035f51:	74 0a                	je     0x10035f5d
10035f53:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10035f5a:	00 
10035f5b:	eb 08                	jmp    0x10035f65
10035f5d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10035f64:	00 
10035f65:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10035f68:	0f 87 78 01 00 00    	ja     0x100360e6
10035f6e:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10035f74:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10035f77:	8b 80 a8 01 00 00    	mov    eax,DWORD PTR [eax+0x1a8]
10035f7d:	a9 00 00 04 00       	test   eax,0x40000
10035f82:	0f 85 5e 01 00 00    	jne    0x100360e6
10035f88:	a9 00 02 00 00       	test   eax,0x200
10035f8d:	0f 84 53 01 00 00    	je     0x100360e6
10035f93:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10035f9a:	0f 85 46 01 00 00    	jne    0x100360e6
10035fa0:	83 3d d0 19 21 10 00 	cmp    DWORD PTR ds:0x102119d0,0x0
10035fa7:	0f 85 39 01 00 00    	jne    0x100360e6
10035fad:	6a 02                	push   0x2
10035faf:	6a 00                	push   0x0
10035fb1:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10035fb7:	83 c4 08             	add    esp,0x8
10035fba:	84 db                	test   bl,bl
10035fbc:	74 2b                	je     0x10035fe9
10035fbe:	83 e8 00             	sub    eax,0x0
10035fc1:	74 12                	je     0x10035fd5
10035fc3:	83 e8 01             	sub    eax,0x1
10035fc6:	74 09                	je     0x10035fd1
10035fc8:	83 e8 01             	sub    eax,0x1
10035fcb:	75 4a                	jne    0x10036017
10035fcd:	6a 13                	push   0x13
10035fcf:	eb 06                	jmp    0x10035fd7
10035fd1:	6a 12                	push   0x12
10035fd3:	eb 02                	jmp    0x10035fd7
10035fd5:	6a 08                	push   0x8
10035fd7:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10035fdd:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10035fe2:	e8 29 2f 00 00       	call   0x10038f10
10035fe7:	eb 2e                	jmp    0x10036017
10035fe9:	83 e8 00             	sub    eax,0x0
10035fec:	74 19                	je     0x10036007
10035fee:	83 e8 01             	sub    eax,0x1
10035ff1:	74 0c                	je     0x10035fff
10035ff3:	83 e8 01             	sub    eax,0x1
10035ff6:	75 1f                	jne    0x10036017
10035ff8:	50                   	push   eax
10035ff9:	6a 01                	push   0x1
10035ffb:	6a 13                	push   0x13
10035ffd:	eb 0e                	jmp    0x1003600d
10035fff:	6a 00                	push   0x0
10036001:	6a 01                	push   0x1
10036003:	6a 12                	push   0x12
10036005:	eb 06                	jmp    0x1003600d
10036007:	6a 00                	push   0x0
10036009:	6a 01                	push   0x1
1003600b:	6a 08                	push   0x8
1003600d:	8b 06                	mov    eax,DWORD PTR [esi]
1003600f:	8b ce                	mov    ecx,esi
10036011:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10036017:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003601d:	6a 64                	push   0x64
1003601f:	6a 00                	push   0x0
10036021:	83 ec 08             	sub    esp,0x8
10036024:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10036027:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003602e:	3f 
1003602f:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10036036:	68 60 de 1a 10       	push   0x101ade60
1003603b:	6a 00                	push   0x0
1003603d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10036043:	e8 a8 69 0c 00       	call   0x100fc9f0
10036048:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003604e:	83 c4 18             	add    esp,0x18
10036051:	8b 01                	mov    eax,DWORD PTR [ecx]
10036053:	c7 04 24 0a d7 23 3e 	mov    DWORD PTR [esp],0x3e23d70a
1003605a:	ff 50 08             	call   DWORD PTR [eax+0x8]
1003605d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10036063:	8b ce                	mov    ecx,esi
10036065:	c7 40 78 d0 87 0e 10 	mov    DWORD PTR [eax+0x78],0x100e87d0
1003606c:	84 db                	test   bl,bl
1003606e:	74 3e                	je     0x100360ae
10036070:	ff b6 04 02 00 00    	push   DWORD PTR [esi+0x204]
10036076:	e8 55 bd ff ff       	call   0x10031dd0
1003607b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10036080:	d8 00                	fadd   DWORD PTR [eax]
10036082:	d9 9e cc 01 00 00    	fstp   DWORD PTR [esi+0x1cc]
10036088:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003608d:	5e                   	pop    esi
1003608e:	5b                   	pop    ebx
1003608f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10036093:	0f 5a c0             	cvtps2pd xmm0,xmm0
10036096:	f2 0f 58 05 c0 e0 1a 	addsd  xmm0,QWORD PTR ds:0x101ae0c0
1003609d:	10 
1003609e:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100360a2:	f3 0f 11 05 b0 19 21 	movss  DWORD PTR ds:0x102119b0,xmm0
100360a9:	10 
100360aa:	5d                   	pop    ebp
100360ab:	c2 04 00             	ret    0x4
100360ae:	ff b6 00 02 00 00    	push   DWORD PTR [esi+0x200]
100360b4:	e8 17 bd ff ff       	call   0x10031dd0
100360b9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100360be:	d8 00                	fadd   DWORD PTR [eax]
100360c0:	d9 9e d0 01 00 00    	fstp   DWORD PTR [esi+0x1d0]
100360c6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100360cb:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100360cf:	0f 5a c0             	cvtps2pd xmm0,xmm0
100360d2:	f2 0f 58 05 c0 e0 1a 	addsd  xmm0,QWORD PTR ds:0x101ae0c0
100360d9:	10 
100360da:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100360de:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
100360e5:	00 
100360e6:	5e                   	pop    esi
100360e7:	5b                   	pop    ebx
100360e8:	5d                   	pop    ebp
100360e9:	c2 04 00             	ret    0x4
