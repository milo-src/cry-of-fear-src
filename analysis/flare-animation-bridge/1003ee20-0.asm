
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003ee20 <.text+0x3de20>:
1003ee20:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ee25:	ba b8 8a 1a 10       	mov    edx,0x101a8ab8
1003ee2a:	56                   	push   esi
1003ee2b:	8b f1                	mov    esi,ecx
1003ee2d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
1003ee33:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003ee36:	89 10                	mov    DWORD PTR [eax],edx
1003ee38:	8b 06                	mov    eax,DWORD PTR [esi]
1003ee3a:	ff 50 30             	call   DWORD PTR [eax+0x30]
1003ee3d:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
1003ee43:	c7 86 68 01 00 00 0d 	mov    DWORD PTR [esi+0x168],0xd
1003ee4a:	00 00 00 
1003ee4d:	85 c9                	test   ecx,ecx
1003ee4f:	74 10                	je     0x1003ee61
1003ee51:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003ee56:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003ee5c:	03 c1                	add    eax,ecx
1003ee5e:	50                   	push   eax
1003ee5f:	eb 05                	jmp    0x1003ee66
1003ee61:	68 cc f0 1a 10       	push   0x101af0cc
1003ee66:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003ee69:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003ee6f:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1003ee75:	83 c4 08             	add    esp,0x8
1003ee78:	8b ce                	mov    ecx,esi
1003ee7a:	e8 d1 e2 0d 00       	call   0x1011d150
1003ee7f:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1003ee82:	0f 57 c0             	xorps  xmm0,xmm0
1003ee85:	c7 86 58 01 00 00 0a 	mov    DWORD PTR [esi+0x158],0xa
1003ee8c:	00 00 00 
1003ee8f:	c7 86 5c 01 00 00 0d 	mov    DWORD PTR [esi+0x15c],0xd
1003ee96:	00 00 00 
1003ee99:	f3 0f 10 8a 68 01 00 	movss  xmm1,DWORD PTR [edx+0x168]
1003eea0:	00 
1003eea1:	0f 2f c8             	comiss xmm1,xmm0
1003eea4:	f3 0f 2c c1          	cvttss2si eax,xmm1
1003eea8:	77 05                	ja     0x1003eeaf
1003eeaa:	b8 01 00 00 00       	mov    eax,0x1
1003eeaf:	89 86 f4 01 00 00    	mov    DWORD PTR [esi+0x1f4],eax
1003eeb5:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
1003eebc:	75 1a                	jne    0x1003eed8
1003eebe:	66 90                	xchg   ax,ax
1003eec0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003eec5:	b9 f0 f0 1a 10       	mov    ecx,0x101af0f0
1003eeca:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1003eed0:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
1003eed6:	74 e8                	je     0x1003eec0
1003eed8:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
1003eede:	85 c0                	test   eax,eax
1003eee0:	74 06                	je     0x1003eee8
1003eee2:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
1003eee8:	8b 82 48 02 00 00    	mov    eax,DWORD PTR [edx+0x248]
1003eeee:	83 f8 01             	cmp    eax,0x1
1003eef1:	0f 85 d2 01 00 00    	jne    0x1003f0c9
1003eef7:	8b 06                	mov    eax,DWORD PTR [esi]
1003eef9:	51                   	push   ecx
1003eefa:	8b ce                	mov    ecx,esi
1003eefc:	c7 46 78 40 da 03 10 	mov    DWORD PTR [esi+0x78],0x1003da40
1003ef03:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1003ef0a:	ff 50 08             	call   DWORD PTR [eax+0x8]
1003ef0d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003ef10:	6a 00                	push   0x0
1003ef12:	6a 00                	push   0x0
1003ef14:	c7 80 60 01 00 00 a5 	mov    DWORD PTR [eax+0x160],0xa5
1003ef1b:	00 00 00 
1003ef1e:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1003ef24:	6a 02                	push   0x2
1003ef26:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003ef2c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003ef2f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003ef35:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1003ef3b:	50                   	push   eax
1003ef3c:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003ef42:	68 98 af 1a 10       	push   0x101aaf98
1003ef47:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003ef4d:	6a 00                	push   0x0
1003ef4f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003ef55:	68 cc f0 1a 10       	push   0x101af0cc
1003ef5a:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003ef60:	6a 00                	push   0x0
1003ef62:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003ef68:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003ef6e:	6a 00                	push   0x0
1003ef70:	6a 00                	push   0x0
1003ef72:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1003ef78:	6a 02                	push   0x2
1003ef7a:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003ef80:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003ef83:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003ef89:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1003ef8f:	50                   	push   eax
1003ef90:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003ef96:	83 c4 40             	add    esp,0x40
1003ef99:	68 ac af 1a 10       	push   0x101aafac
1003ef9e:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003efa4:	6a 00                	push   0x0
1003efa6:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003efac:	68 cc f0 1a 10       	push   0x101af0cc
1003efb1:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003efb7:	6a 00                	push   0x0
1003efb9:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003efbf:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003efc5:	6a 00                	push   0x0
1003efc7:	6a 00                	push   0x0
1003efc9:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1003efcf:	6a 02                	push   0x2
1003efd1:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003efd7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003efda:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003efe0:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1003efe6:	50                   	push   eax
1003efe7:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003efed:	68 c4 af 1a 10       	push   0x101aafc4
1003eff2:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003eff8:	6a 00                	push   0x0
1003effa:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003f000:	68 cc f0 1a 10       	push   0x101af0cc
1003f005:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003f00b:	6a 00                	push   0x0
1003f00d:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003f013:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003f019:	6a 00                	push   0x0
1003f01b:	6a 00                	push   0x0
1003f01d:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1003f023:	6a 02                	push   0x2
1003f025:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003f02b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003f02e:	83 c4 48             	add    esp,0x48
1003f031:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003f037:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1003f03d:	50                   	push   eax
1003f03e:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003f044:	68 dc af 1a 10       	push   0x101aafdc
1003f049:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003f04f:	6a 00                	push   0x0
1003f051:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003f057:	68 cc f0 1a 10       	push   0x101af0cc
1003f05c:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003f062:	6a 00                	push   0x0
1003f064:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003f06a:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003f070:	6a 00                	push   0x0
1003f072:	6a 00                	push   0x0
1003f074:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1003f07a:	6a 02                	push   0x2
1003f07c:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003f082:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003f085:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003f08b:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1003f091:	50                   	push   eax
1003f092:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003f098:	68 08 e0 1a 10       	push   0x101ae008
1003f09d:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003f0a3:	6a 00                	push   0x0
1003f0a5:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003f0ab:	68 cc f0 1a 10       	push   0x101af0cc
1003f0b0:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003f0b6:	6a 00                	push   0x0
1003f0b8:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003f0be:	83 c4 40             	add    esp,0x40
1003f0c1:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003f0c7:	eb 24                	jmp    0x1003f0ed
1003f0c9:	85 c0                	test   eax,eax
1003f0cb:	75 0d                	jne    0x1003f0da
1003f0cd:	c7 82 60 01 00 00 63 	mov    DWORD PTR [edx+0x160],0x63
1003f0d4:	00 00 00 
1003f0d7:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1003f0da:	83 ba 48 02 00 00 02 	cmp    DWORD PTR [edx+0x248],0x2
1003f0e1:	75 0a                	jne    0x1003f0ed
1003f0e3:	c7 82 60 01 00 00 00 	mov    DWORD PTR [edx+0x160],0x0
1003f0ea:	00 00 00 
1003f0ed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003f0f2:	b9 cc f0 1a 10       	mov    ecx,0x101af0cc
1003f0f7:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1003f0fd:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
1003f103:	5e                   	pop    esi
1003f104:	c3                   	ret
