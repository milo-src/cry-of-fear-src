
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008dfff <.text+0x8cfff>:
1008dfff:	ff 73 30             	push   DWORD PTR [ebx+0x30]
1008e002:	8d 8d 44 f4 ff ff    	lea    ecx,[ebp-0xbbc]
1008e008:	e8 e3 d3 ff ff       	call   0x1008b3f0
1008e00d:	ff b7 b4 00 00 00    	push   DWORD PTR [edi+0xb4]
1008e013:	ff 15 c4 57 54 10    	call   DWORD PTR ds:0x105457c4
1008e019:	8b f0                	mov    esi,eax
1008e01b:	56                   	push   esi
1008e01c:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
1008e022:	50                   	push   eax
1008e023:	89 43 44             	mov    DWORD PTR [ebx+0x44],eax
1008e026:	ff 15 3c 58 54 10    	call   DWORD PTR ds:0x1054583c
1008e02c:	8b 0d 08 d5 4c 10    	mov    ecx,DWORD PTR ds:0x104cd508
1008e032:	83 c4 0c             	add    esp,0xc
1008e035:	0f 57 c9             	xorps  xmm1,xmm1
1008e038:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
1008e03d:	0f 2e c1             	ucomiss xmm0,xmm1
1008e040:	9f                   	lahf
1008e041:	f6 c4 44             	test   ah,0x44
1008e044:	7b 1a                	jnp    0x1008e060
1008e046:	a1 38 d5 4c 10       	mov    eax,ds:0x104cd538
1008e04b:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008e050:	0f 2e c1             	ucomiss xmm0,xmm1
1008e053:	9f                   	lahf
1008e054:	f6 c4 44             	test   ah,0x44
1008e057:	7b 07                	jnp    0x1008e060
1008e059:	8b cb                	mov    ecx,ebx
1008e05b:	e8 20 ac fd ff       	call   0x10068c80
1008e060:	8b 03                	mov    eax,DWORD PTR [ebx]
1008e062:	8b cb                	mov    ecx,ebx
1008e064:	56                   	push   esi
1008e065:	ff 50 24             	call   DWORD PTR [eax+0x24]
1008e068:	a1 08 d5 4c 10       	mov    eax,ds:0x104cd508
1008e06d:	0f 57 c9             	xorps  xmm1,xmm1
1008e070:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008e075:	0f 2e c1             	ucomiss xmm0,xmm1
1008e078:	9f                   	lahf
1008e079:	f6 c4 44             	test   ah,0x44
1008e07c:	7b 1c                	jnp    0x1008e09a
1008e07e:	a1 38 d5 4c 10       	mov    eax,ds:0x104cd538
1008e083:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008e088:	0f 2e c1             	ucomiss xmm0,xmm1
1008e08b:	9f                   	lahf
1008e08c:	f6 c4 44             	test   ah,0x44
1008e08f:	7b 09                	jnp    0x1008e09a
1008e091:	8b cb                	mov    ecx,ebx
1008e093:	e8 38 98 fd ff       	call   0x100678d0
1008e098:	eb 10                	jmp    0x1008e0aa
1008e09a:	8d 85 1c f4 ff ff    	lea    eax,[ebp-0xbe4]
1008e0a0:	50                   	push   eax
1008e0a1:	ff 15 10 58 54 10    	call   DWORD PTR ds:0x10545810
1008e0a7:	83 c4 04             	add    esp,0x4
1008e0aa:	8b 03                	mov    eax,DWORD PTR [ebx]
1008e0ac:	8b cb                	mov    ecx,ebx
1008e0ae:	ff 50 48             	call   DWORD PTR [eax+0x48]
1008e0b1:	8b 03                	mov    eax,DWORD PTR [ebx]
1008e0b3:	8b cb                	mov    ecx,ebx
1008e0b5:	ff 50 1c             	call   DWORD PTR [eax+0x1c]
1008e0b8:	83 3d 74 a4 1b 10 00 	cmp    DWORD PTR ds:0x101ba474,0x0
1008e0bf:	74 2a                	je     0x1008e0eb
1008e0c1:	8b 4b 30             	mov    ecx,DWORD PTR [ebx+0x30]
1008e0c4:	a1 7c a4 1b 10       	mov    eax,ds:0x101ba47c
1008e0c9:	3b 01                	cmp    eax,DWORD PTR [ecx]
1008e0cb:	75 1e                	jne    0x1008e0eb
1008e0cd:	51                   	push   ecx
1008e0ce:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1008e0d5:	8b cb                	mov    ecx,ebx
1008e0d7:	6a 00                	push   0x0
1008e0d9:	6a 00                	push   0x0
1008e0db:	56                   	push   esi
1008e0dc:	c7 05 74 a4 1b 10 00 	mov    DWORD PTR ds:0x101ba474,0x0
1008e0e3:	00 00 00 
1008e0e6:	e8 45 20 00 00       	call   0x10090130
1008e0eb:	8b 7b 30             	mov    edi,DWORD PTR [ebx+0x30]
1008e0ee:	8d b5 44 f4 ff ff    	lea    esi,[ebp-0xbbc]
1008e0f4:	b9 ee 02 00 00       	mov    ecx,0x2ee
1008e0f9:	f3 a5                	rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
1008e0fb:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008e0fe:	f3 0f 10 85 40 f4 ff 	movss  xmm0,DWORD PTR [ebp-0xbc0]
1008e105:	ff 
1008e106:	f3 0f 11 80 54 0b 00 	movss  DWORD PTR [eax+0xb54],xmm0
1008e10d:	00 
1008e10e:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008e111:	f3 0f 11 80 cc 02 00 	movss  DWORD PTR [eax+0x2cc],xmm0
1008e118:	00 
1008e119:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008e11c:	f3 0f 11 80 78 01 00 	movss  DWORD PTR [eax+0x178],xmm0
1008e123:	00 
1008e124:	8b 43 30             	mov    eax,DWORD PTR [ebx+0x30]
1008e127:	f3 0f 11 80 28 0b 00 	movss  DWORD PTR [eax+0xb28],xmm0
1008e12e:	00 
