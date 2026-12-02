
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10083850 <.text+0x82850>:
10083850:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10083855:	56                   	push   esi
10083856:	8b f1                	mov    esi,ecx
10083858:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1008385c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10083863:	00 
10083864:	0f 2f c1             	comiss xmm0,xmm1
10083867:	0f 87 c3 00 00 00    	ja     0x10083930
1008386d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10083874:	00 
10083875:	0f 2f c1             	comiss xmm0,xmm1
10083878:	0f 87 b2 00 00 00    	ja     0x10083930
1008387e:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
10083885:	00 
10083886:	0f 2f c1             	comiss xmm0,xmm1
10083889:	0f 87 a1 00 00 00    	ja     0x10083930
1008388f:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10083896:	0f 85 94 00 00 00    	jne    0x10083930
1008389c:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
100838a3:	0f 85 87 00 00 00    	jne    0x10083930
100838a9:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
100838b0:	75 7e                	jne    0x10083930
100838b2:	68 57 02 00 00       	push   0x257
100838b7:	6a 00                	push   0x0
100838b9:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100838bf:	83 c4 08             	add    esp,0x8
100838c2:	83 f8 32             	cmp    eax,0x32
100838c5:	75 69                	jne    0x10083930
100838c7:	6a 02                	push   0x2
100838c9:	6a 00                	push   0x0
100838cb:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100838d1:	83 c4 08             	add    esp,0x8
100838d4:	83 e8 00             	sub    eax,0x0
100838d7:	74 3e                	je     0x10083917
100838d9:	83 e8 01             	sub    eax,0x1
100838dc:	74 1e                	je     0x100838fc
100838de:	83 e8 01             	sub    eax,0x1
100838e1:	75 4d                	jne    0x10083930
100838e3:	39 86 e4 01 00 00    	cmp    DWORD PTR [esi+0x1e4],eax
100838e9:	74 45                	je     0x10083930
100838eb:	50                   	push   eax
100838ec:	8b 06                	mov    eax,DWORD PTR [esi]
100838ee:	8b ce                	mov    ecx,esi
100838f0:	6a 01                	push   0x1
100838f2:	6a 14                	push   0x14
100838f4:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100838fa:	5e                   	pop    esi
100838fb:	c3                   	ret
100838fc:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
10083903:	74 2b                	je     0x10083930
10083905:	8b 06                	mov    eax,DWORD PTR [esi]
10083907:	8b ce                	mov    ecx,esi
10083909:	6a 00                	push   0x0
1008390b:	6a 01                	push   0x1
1008390d:	6a 13                	push   0x13
1008390f:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10083915:	5e                   	pop    esi
10083916:	c3                   	ret
10083917:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
1008391e:	74 10                	je     0x10083930
10083920:	8b 06                	mov    eax,DWORD PTR [esi]
10083922:	8b ce                	mov    ecx,esi
10083924:	6a 00                	push   0x0
10083926:	6a 01                	push   0x1
10083928:	6a 12                	push   0x12
1008392a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10083930:	5e                   	pop    esi
10083931:	c3                   	ret
