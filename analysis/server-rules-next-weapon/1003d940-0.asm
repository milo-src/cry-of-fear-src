
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003d940 <.text+0x3c940>:
1003d940:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003d945:	56                   	push   esi
1003d946:	8b f1                	mov    esi,ecx
1003d948:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1003d94c:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1003d953:	00 
1003d954:	0f 2f c1             	comiss xmm0,xmm1
1003d957:	0f 87 e1 00 00 00    	ja     0x1003da3e
1003d95d:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1003d964:	00 
1003d965:	0f 2f c1             	comiss xmm0,xmm1
1003d968:	0f 87 d0 00 00 00    	ja     0x1003da3e
1003d96e:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
1003d975:	00 
1003d976:	0f 2f c1             	comiss xmm0,xmm1
1003d979:	0f 87 bf 00 00 00    	ja     0x1003da3e
1003d97f:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1003d986:	0f 85 b2 00 00 00    	jne    0x1003da3e
1003d98c:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1003d993:	0f 85 a5 00 00 00    	jne    0x1003da3e
1003d999:	68 57 02 00 00       	push   0x257
1003d99e:	6a 00                	push   0x0
1003d9a0:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003d9a6:	83 c4 08             	add    esp,0x8
1003d9a9:	83 f8 32             	cmp    eax,0x32
1003d9ac:	0f 85 8c 00 00 00    	jne    0x1003da3e
1003d9b2:	6a 02                	push   0x2
1003d9b4:	6a 00                	push   0x0
1003d9b6:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003d9bc:	83 c4 08             	add    esp,0x8
1003d9bf:	83 e8 00             	sub    eax,0x0
1003d9c2:	74 56                	je     0x1003da1a
1003d9c4:	83 e8 01             	sub    eax,0x1
1003d9c7:	74 2b                	je     0x1003d9f4
1003d9c9:	83 e8 01             	sub    eax,0x1
1003d9cc:	75 70                	jne    0x1003da3e
1003d9ce:	8b 06                	mov    eax,DWORD PTR [esi]
1003d9d0:	8b ce                	mov    ecx,esi
1003d9d2:	6a 00                	push   0x0
1003d9d4:	6a 01                	push   0x1
1003d9d6:	8b 90 98 01 00 00    	mov    edx,DWORD PTR [eax+0x198]
1003d9dc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003d9df:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1003d9e6:	75 06                	jne    0x1003d9ee
1003d9e8:	6a 1a                	push   0x1a
1003d9ea:	ff d2                	call   edx
1003d9ec:	5e                   	pop    esi
1003d9ed:	c3                   	ret
1003d9ee:	6a 15                	push   0x15
1003d9f0:	ff d2                	call   edx
1003d9f2:	5e                   	pop    esi
1003d9f3:	c3                   	ret
1003d9f4:	8b 06                	mov    eax,DWORD PTR [esi]
1003d9f6:	8b ce                	mov    ecx,esi
1003d9f8:	6a 00                	push   0x0
1003d9fa:	6a 01                	push   0x1
1003d9fc:	8b 90 98 01 00 00    	mov    edx,DWORD PTR [eax+0x198]
1003da02:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003da05:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1003da0c:	75 06                	jne    0x1003da14
1003da0e:	6a 19                	push   0x19
1003da10:	ff d2                	call   edx
1003da12:	5e                   	pop    esi
1003da13:	c3                   	ret
1003da14:	6a 14                	push   0x14
1003da16:	ff d2                	call   edx
1003da18:	5e                   	pop    esi
1003da19:	c3                   	ret
1003da1a:	8b 06                	mov    eax,DWORD PTR [esi]
1003da1c:	8b ce                	mov    ecx,esi
1003da1e:	6a 00                	push   0x0
1003da20:	6a 01                	push   0x1
1003da22:	8b 90 98 01 00 00    	mov    edx,DWORD PTR [eax+0x198]
1003da28:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003da2b:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
1003da32:	75 06                	jne    0x1003da3a
1003da34:	6a 18                	push   0x18
1003da36:	ff d2                	call   edx
1003da38:	5e                   	pop    esi
1003da39:	c3                   	ret
1003da3a:	6a 13                	push   0x13
1003da3c:	ff d2                	call   edx
1003da3e:	5e                   	pop    esi
1003da3f:	c3                   	ret
