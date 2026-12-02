
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10065ef0 <.text+0x64ef0>:
10065ef0:	55                   	push   ebp
10065ef1:	8b ec                	mov    ebp,esp
10065ef3:	83 ec 44             	sub    esp,0x44
10065ef6:	83 3d b4 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bb4,0x0
10065efd:	53                   	push   ebx
10065efe:	56                   	push   esi
10065eff:	8b d9                	mov    ebx,ecx
10065f01:	57                   	push   edi
10065f02:	89 5d f8             	mov    DWORD PTR [ebp-0x8],ebx
10065f05:	0f 85 2f 19 00 00    	jne    0x1006783a
10065f0b:	c6 45 ff 00          	mov    BYTE PTR [ebp-0x1],0x0
10065f0f:	ff 15 98 26 1b 10    	call   DWORD PTR ds:0x101b2698
10065f15:	0f b6 4d ff          	movzx  ecx,BYTE PTR [ebp-0x1]
10065f19:	ba 01 00 00 00       	mov    edx,0x1
10065f1e:	3b c2                	cmp    eax,edx
10065f20:	0f 4f ca             	cmovg  ecx,edx
10065f23:	89 4d d8             	mov    DWORD PTR [ebp-0x28],ecx
10065f26:	ff 15 d8 26 1b 10    	call   DWORD PTR ds:0x101b26d8
10065f2c:	8b 53 30             	mov    edx,DWORD PTR [ebx+0x30]
10065f2f:	33 c9                	xor    ecx,ecx
10065f31:	3b d0                	cmp    edx,eax
10065f33:	0f 94 c1             	sete   cl
10065f36:	75 27                	jne    0x10065f5f
10065f38:	83 3d bc 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bbc,0x0
10065f3f:	0f 85 f5 18 00 00    	jne    0x1006783a
10065f45:	83 3d c0 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bc0,0x0
10065f4c:	0f 85 e8 18 00 00    	jne    0x1006783a
10065f52:	83 3d d8 36 54 10 00 	cmp    DWORD PTR ds:0x105436d8,0x0
10065f59:	0f 85 db 18 00 00    	jne    0x1006783a
10065f5f:	85 c9                	test   ecx,ecx
10065f61:	74 1f                	je     0x10065f82
10065f63:	83 3d 6c 50 54 10 03 	cmp    DWORD PTR ds:0x1054506c,0x3
10065f6a:	7c 16                	jl     0x10065f82
10065f6c:	a1 78 d5 18 10       	mov    eax,ds:0x1018d578
10065f71:	85 c0                	test   eax,eax
10065f73:	74 0d                	je     0x10065f82
10065f75:	83 b8 9c 00 00 00 11 	cmp    DWORD PTR [eax+0x9c],0x11
10065f7c:	0f 85 b8 18 00 00    	jne    0x1006783a
10065f82:	83 ba 04 03 00 00 5c 	cmp    DWORD PTR [edx+0x304],0x5c
10065f89:	0f 85 5c 02 00 00    	jne    0x100661eb
10065f8f:	e8 7c c7 00 00       	call   0x10072710
10065f94:	84 c0                	test   al,al
10065f96:	0f 85 4f 02 00 00    	jne    0x100661eb
10065f9c:	83 3d c0 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bc0,0x0
10065fa3:	0f 85 42 02 00 00    	jne    0x100661eb
10065fa9:	ff 15 30 27 1b 10    	call   DWORD PTR ds:0x101b2730
10065faf:	8b 0d e4 33 54 10    	mov    ecx,DWORD PTR ds:0x105433e4
10065fb5:	0f 57 c9             	xorps  xmm1,xmm1
10065fb8:	8b f0                	mov    esi,eax
10065fba:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
10065fbf:	0f 2e c1             	ucomiss xmm0,xmm1
10065fc2:	9f                   	lahf
10065fc3:	f6 c4 44             	test   ah,0x44
10065fc6:	0f 8a 8a 00 00 00    	jp     0x10066056
10065fcc:	85 f6                	test   esi,esi
10065fce:	0f 84 17 02 00 00    	je     0x100661eb
10065fd4:	68 14 dc 14 10       	push   0x1014dc14
10065fd9:	56                   	push   esi
10065fda:	e8 11 dd 06 00       	call   0x100d3cf0
10065fdf:	83 c4 08             	add    esp,0x8
10065fe2:	85 c0                	test   eax,eax
10065fe4:	75 70                	jne    0x10066056
10065fe6:	68 24 dc 14 10       	push   0x1014dc24
10065feb:	56                   	push   esi
10065fec:	e8 ff dc 06 00       	call   0x100d3cf0
10065ff1:	83 c4 08             	add    esp,0x8
10065ff4:	85 c0                	test   eax,eax
10065ff6:	75 5e                	jne    0x10066056
10065ff8:	68 2c dc 14 10       	push   0x1014dc2c
10065ffd:	56                   	push   esi
10065ffe:	e8 ed dc 06 00       	call   0x100d3cf0
10066003:	83 c4 08             	add    esp,0x8
10066006:	85 c0                	test   eax,eax
10066008:	75 4c                	jne    0x10066056
1006600a:	68 34 dc 14 10       	push   0x1014dc34
1006600f:	56                   	push   esi
10066010:	e8 db dc 06 00       	call   0x100d3cf0
10066015:	83 c4 08             	add    esp,0x8
10066018:	85 c0                	test   eax,eax
1006601a:	75 3a                	jne    0x10066056
1006601c:	68 3c dc 14 10       	push   0x1014dc3c
10066021:	56                   	push   esi
10066022:	e8 c9 dc 06 00       	call   0x100d3cf0
10066027:	83 c4 08             	add    esp,0x8
1006602a:	85 c0                	test   eax,eax
1006602c:	75 28                	jne    0x10066056
1006602e:	68 44 dc 14 10       	push   0x1014dc44
10066033:	56                   	push   esi
10066034:	e8 b7 dc 06 00       	call   0x100d3cf0
10066039:	83 c4 08             	add    esp,0x8
1006603c:	85 c0                	test   eax,eax
1006603e:	75 16                	jne    0x10066056
10066040:	68 4c dc 14 10       	push   0x1014dc4c
10066045:	56                   	push   esi
10066046:	e8 a5 dc 06 00       	call   0x100d3cf0
1006604b:	83 c4 08             	add    esp,0x8
1006604e:	85 c0                	test   eax,eax
10066050:	0f 84 95 01 00 00    	je     0x100661eb
10066056:	ff 15 d4 26 1b 10    	call   DWORD PTR ds:0x101b26d4
1006605c:	8b d0                	mov    edx,eax
1006605e:	85 d2                	test   edx,edx
10066060:	0f 84 85 01 00 00    	je     0x100661eb
10066066:	83 3d bc 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bbc,0x0
1006606d:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
10066070:	74 34                	je     0x100660a6
10066072:	f3 0f 10 05 d0 58 54 	movss  xmm0,DWORD PTR ds:0x105458d0
10066079:	10 
1006607a:	f3 0f 5c 80 48 0b 00 	subss  xmm0,DWORD PTR [eax+0xb48]
10066081:	00 
10066082:	f3 0f 11 45 bc       	movss  DWORD PTR [ebp-0x44],xmm0
10066087:	f3 0f 10 05 d4 58 54 	movss  xmm0,DWORD PTR ds:0x105458d4
1006608e:	10 
1006608f:	f3 0f 5c 80 4c 0b 00 	subss  xmm0,DWORD PTR [eax+0xb4c]
10066096:	00 
10066097:	f3 0f 11 45 c0       	movss  DWORD PTR [ebp-0x40],xmm0
1006609c:	f3 0f 10 05 d8 58 54 	movss  xmm0,DWORD PTR ds:0x105458d8
100660a3:	10 
100660a4:	eb 70                	jmp    0x10066116
100660a6:	8b 0d d8 36 54 10    	mov    ecx,DWORD PTR ds:0x105436d8
100660ac:	85 c9                	test   ecx,ecx
100660ae:	74 34                	je     0x100660e4
100660b0:	f3 0f 10 81 48 0b 00 	movss  xmm0,DWORD PTR [ecx+0xb48]
100660b7:	00 
100660b8:	f3 0f 5c 80 48 0b 00 	subss  xmm0,DWORD PTR [eax+0xb48]
100660bf:	00 
100660c0:	f3 0f 11 45 bc       	movss  DWORD PTR [ebp-0x44],xmm0
100660c5:	f3 0f 10 81 4c 0b 00 	movss  xmm0,DWORD PTR [ecx+0xb4c]
100660cc:	00 
100660cd:	f3 0f 5c 80 4c 0b 00 	subss  xmm0,DWORD PTR [eax+0xb4c]
100660d4:	00 
100660d5:	f3 0f 11 45 c0       	movss  DWORD PTR [ebp-0x40],xmm0
100660da:	f3 0f 10 81 50 0b 00 	movss  xmm0,DWORD PTR [ecx+0xb50]
100660e1:	00 
100660e2:	eb 32                	jmp    0x10066116
100660e4:	f3 0f 10 82 48 0b 00 	movss  xmm0,DWORD PTR [edx+0xb48]
100660eb:	00 
100660ec:	f3 0f 5c 80 48 0b 00 	subss  xmm0,DWORD PTR [eax+0xb48]
100660f3:	00 
100660f4:	f3 0f 11 45 bc       	movss  DWORD PTR [ebp-0x44],xmm0
100660f9:	f3 0f 10 82 4c 0b 00 	movss  xmm0,DWORD PTR [edx+0xb4c]
10066100:	00 
10066101:	f3 0f 5c 80 4c 0b 00 	subss  xmm0,DWORD PTR [eax+0xb4c]
10066108:	00 
10066109:	f3 0f 11 45 c0       	movss  DWORD PTR [ebp-0x40],xmm0
1006610e:	f3 0f 10 82 50 0b 00 	movss  xmm0,DWORD PTR [edx+0xb50]
10066115:	00 
10066116:	f3 0f 5c 80 50 0b 00 	subss  xmm0,DWORD PTR [eax+0xb50]
1006611d:	00 
1006611e:	f3 0f 11 45 c4       	movss  DWORD PTR [ebp-0x3c],xmm0
10066123:	85 f6                	test   esi,esi
10066125:	0f 84 9f 00 00 00    	je     0x100661ca
1006612b:	68 14 dc 14 10       	push   0x1014dc14
10066130:	56                   	push   esi
10066131:	e8 ba db 06 00       	call   0x100d3cf0
10066136:	83 c4 08             	add    esp,0x8
10066139:	85 c0                	test   eax,eax
1006613b:	75 6c                	jne    0x100661a9
1006613d:	68 24 dc 14 10       	push   0x1014dc24
10066142:	56                   	push   esi
10066143:	e8 a8 db 06 00       	call   0x100d3cf0
10066148:	83 c4 08             	add    esp,0x8
1006614b:	85 c0                	test   eax,eax
1006614d:	75 5a                	jne    0x100661a9
1006614f:	68 2c dc 14 10       	push   0x1014dc2c
10066154:	56                   	push   esi
10066155:	e8 96 db 06 00       	call   0x100d3cf0
1006615a:	83 c4 08             	add    esp,0x8
1006615d:	85 c0                	test   eax,eax
1006615f:	75 48                	jne    0x100661a9
10066161:	68 34 dc 14 10       	push   0x1014dc34
10066166:	56                   	push   esi
10066167:	e8 84 db 06 00       	call   0x100d3cf0
1006616c:	83 c4 08             	add    esp,0x8
1006616f:	85 c0                	test   eax,eax
10066171:	75 36                	jne    0x100661a9
10066173:	68 3c dc 14 10       	push   0x1014dc3c
10066178:	56                   	push   esi
10066179:	e8 72 db 06 00       	call   0x100d3cf0
1006617e:	83 c4 08             	add    esp,0x8
10066181:	85 c0                	test   eax,eax
10066183:	75 24                	jne    0x100661a9
10066185:	68 44 dc 14 10       	push   0x1014dc44
1006618a:	56                   	push   esi
1006618b:	e8 60 db 06 00       	call   0x100d3cf0
10066190:	83 c4 08             	add    esp,0x8
10066193:	85 c0                	test   eax,eax
10066195:	75 12                	jne    0x100661a9
10066197:	68 4c dc 14 10       	push   0x1014dc4c
1006619c:	56                   	push   esi
1006619d:	e8 4e db 06 00       	call   0x100d3cf0
100661a2:	83 c4 08             	add    esp,0x8
100661a5:	85 c0                	test   eax,eax
100661a7:	74 21                	je     0x100661ca
100661a9:	8d 45 bc             	lea    eax,[ebp-0x44]
100661ac:	50                   	push   eax
100661ad:	e8 5e e3 02 00       	call   0x10094510
100661b2:	d9 5d cc             	fstp   DWORD PTR [ebp-0x34]
100661b5:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [ebp-0x34]
100661ba:	83 c4 04             	add    esp,0x4
100661bd:	0f 2f 05 98 de 14 10 	comiss xmm0,DWORD PTR ds:0x1014de98
100661c4:	0f 87 70 16 00 00    	ja     0x1006783a
100661ca:	8d 45 bc             	lea    eax,[ebp-0x44]
100661cd:	50                   	push   eax
100661ce:	e8 3d e3 02 00       	call   0x10094510
100661d3:	d9 5d cc             	fstp   DWORD PTR [ebp-0x34]
100661d6:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [ebp-0x34]
100661db:	83 c4 04             	add    esp,0x4
100661de:	0f 2f 05 9c de 14 10 	comiss xmm0,DWORD PTR ds:0x1014de9c
100661e5:	0f 87 4f 16 00 00    	ja     0x1006783a
