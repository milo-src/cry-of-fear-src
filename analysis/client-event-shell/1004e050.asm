
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1004e050 <.text+0x4d050>:
1004e050:	55                   	push   ebp
1004e051:	8b ec                	mov    ebp,esp
1004e053:	83 ec 10             	sub    esp,0x10
1004e056:	53                   	push   ebx
1004e057:	56                   	push   esi
1004e058:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1004e05b:	57                   	push   edi
1004e05c:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
1004e063:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
1004e06a:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
1004e06d:	57                   	push   edi
1004e06e:	c7 45 f8 00 00 e0 41 	mov    DWORD PTR [ebp-0x8],0x41e00000
1004e075:	e8 f6 02 00 00       	call   0x1004e370
1004e07a:	83 c4 04             	add    esp,0x4
1004e07d:	85 c0                	test   eax,eax
1004e07f:	74 2d                	je     0x1004e0ae
1004e081:	57                   	push   edi
1004e082:	e8 89 02 00 00       	call   0x1004e310
1004e087:	83 c4 04             	add    esp,0x4
1004e08a:	85 c0                	test   eax,eax
1004e08c:	74 13                	je     0x1004e0a1
1004e08e:	8d 45 f0             	lea    eax,[ebp-0x10]
1004e091:	50                   	push   eax
1004e092:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1004e097:	8b 40 18             	mov    eax,DWORD PTR [eax+0x18]
1004e09a:	ff d0                	call   eax
1004e09c:	83 c4 04             	add    esp,0x4
1004e09f:	eb 0d                	jmp    0x1004e0ae
1004e0a1:	83 7e 2c 01          	cmp    DWORD PTR [esi+0x2c],0x1
1004e0a5:	75 07                	jne    0x1004e0ae
1004e0a7:	c7 45 f8 00 00 40 41 	mov    DWORD PTR [ebp-0x8],0x41400000
1004e0ae:	83 ec 08             	sub    esp,0x8
1004e0b1:	c7 44 24 04 00 00 f0 	mov    DWORD PTR [esp+0x4],0x42f00000
1004e0b8:	42 
1004e0b9:	c7 04 24 00 00 a0 42 	mov    DWORD PTR [esp],0x42a00000
1004e0c0:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
1004e0c6:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
1004e0c9:	c7 44 24 04 00 00 f0 	mov    DWORD PTR [esp+0x4],0x41f00000
1004e0d0:	41 
1004e0d1:	c7 04 24 00 00 20 41 	mov    DWORD PTR [esp],0x41200000
1004e0d8:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
1004e0de:	8b 45 20             	mov    eax,DWORD PTR [ebp+0x20]
1004e0e1:	83 c4 08             	add    esp,0x8
1004e0e4:	8b 5d 24             	mov    ebx,DWORD PTR [ebp+0x24]
1004e0e7:	f3 0f 10 7d 08       	movss  xmm7,DWORD PTR [ebp+0x8]
1004e0ec:	8b 75 10             	mov    esi,DWORD PTR [ebp+0x10]
1004e0ef:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1004e0f3:	f3 0f 10 03          	movss  xmm0,DWORD PTR [ebx]
1004e0f7:	8b 7d 1c             	mov    edi,DWORD PTR [ebp+0x1c]
1004e0fa:	f3 0f 59 cf          	mulss  xmm1,xmm7
1004e0fe:	8b 55 14             	mov    edx,DWORD PTR [ebp+0x14]
1004e101:	f3 0f 10 25 24 28 14 	movss  xmm4,DWORD PTR ds:0x10142824
1004e108:	10 
1004e109:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
1004e10c:	f3 0f 58 0e          	addss  xmm1,DWORD PTR [esi]
1004e110:	f3 0f 10 6d 2c       	movss  xmm5,DWORD PTR [ebp+0x2c]
1004e115:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1004e118:	f3 0f 10 75 fc       	movss  xmm6,DWORD PTR [ebp-0x4]
1004e11d:	f3 0f 59 c6          	mulss  xmm0,xmm6
1004e121:	8b 75 20             	mov    esi,DWORD PTR [ebp+0x20]
1004e124:	f3 0f 10 5d 28       	movss  xmm3,DWORD PTR [ebp+0x28]
1004e129:	f3 0f 10 55 30       	movss  xmm2,DWORD PTR [ebp+0x30]
1004e12e:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e132:	f3 0f 10 07          	movss  xmm0,DWORD PTR [edi]
1004e136:	f3 0f 59 c4          	mulss  xmm0,xmm4
1004e13a:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e13e:	f3 0f 11 0a          	movss  DWORD PTR [edx],xmm1
1004e142:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
1004e146:	f3 0f 58 45 f0       	addss  xmm0,DWORD PTR [ebp-0x10]
1004e14b:	f3 0f 10 0b          	movss  xmm1,DWORD PTR [ebx]
1004e14f:	f3 0f 59 cd          	mulss  xmm1,xmm5
1004e153:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e157:	f3 0f 10 07          	movss  xmm0,DWORD PTR [edi]
1004e15b:	f3 0f 59 c3          	mulss  xmm0,xmm3
1004e15f:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e163:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1004e167:	8b 45 18             	mov    eax,DWORD PTR [ebp+0x18]
1004e16a:	f3 0f 59 c2          	mulss  xmm0,xmm2
1004e16e:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e172:	f3 0f 11 08          	movss  DWORD PTR [eax],xmm1
1004e176:	f3 0f 10 4e 04       	movss  xmm1,DWORD PTR [esi+0x4]
1004e17b:	8b 75 10             	mov    esi,DWORD PTR [ebp+0x10]
1004e17e:	f3 0f 10 43 04       	movss  xmm0,DWORD PTR [ebx+0x4]
1004e183:	f3 0f 59 cf          	mulss  xmm1,xmm7
1004e187:	f3 0f 59 c6          	mulss  xmm0,xmm6
1004e18b:	f3 0f 58 4e 04       	addss  xmm1,DWORD PTR [esi+0x4]
1004e190:	8b 75 20             	mov    esi,DWORD PTR [ebp+0x20]
1004e193:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e197:	f3 0f 10 47 04       	movss  xmm0,DWORD PTR [edi+0x4]
1004e19c:	f3 0f 59 c4          	mulss  xmm0,xmm4
1004e1a0:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e1a4:	f3 0f 11 4a 04       	movss  DWORD PTR [edx+0x4],xmm1
1004e1a9:	f3 0f 10 49 04       	movss  xmm1,DWORD PTR [ecx+0x4]
1004e1ae:	f3 0f 58 4d f4       	addss  xmm1,DWORD PTR [ebp-0xc]
1004e1b3:	f3 0f 10 43 04       	movss  xmm0,DWORD PTR [ebx+0x4]
1004e1b8:	f3 0f 59 c5          	mulss  xmm0,xmm5
1004e1bc:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e1c0:	f3 0f 10 47 04       	movss  xmm0,DWORD PTR [edi+0x4]
1004e1c5:	f3 0f 59 c3          	mulss  xmm0,xmm3
1004e1c9:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e1cd:	f3 0f 10 46 04       	movss  xmm0,DWORD PTR [esi+0x4]
1004e1d2:	f3 0f 59 c2          	mulss  xmm0,xmm2
1004e1d6:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e1da:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
1004e1df:	f3 0f 10 4e 08       	movss  xmm1,DWORD PTR [esi+0x8]
1004e1e4:	8b 75 10             	mov    esi,DWORD PTR [ebp+0x10]
1004e1e7:	f3 0f 10 43 08       	movss  xmm0,DWORD PTR [ebx+0x8]
1004e1ec:	f3 0f 59 cf          	mulss  xmm1,xmm7
1004e1f0:	f3 0f 59 c6          	mulss  xmm0,xmm6
1004e1f4:	f3 0f 58 4e 08       	addss  xmm1,DWORD PTR [esi+0x8]
1004e1f9:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e1fd:	f3 0f 10 47 08       	movss  xmm0,DWORD PTR [edi+0x8]
1004e202:	f3 0f 59 c4          	mulss  xmm0,xmm4
1004e206:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e20a:	f3 0f 11 4a 08       	movss  DWORD PTR [edx+0x8],xmm1
1004e20f:	f3 0f 10 49 08       	movss  xmm1,DWORD PTR [ecx+0x8]
1004e214:	f3 0f 10 43 08       	movss  xmm0,DWORD PTR [ebx+0x8]
1004e219:	f3 0f 58 4d f8       	addss  xmm1,DWORD PTR [ebp-0x8]
1004e21e:	8b 4d 20             	mov    ecx,DWORD PTR [ebp+0x20]
1004e221:	f3 0f 59 c5          	mulss  xmm0,xmm5
1004e225:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e229:	f3 0f 10 47 08       	movss  xmm0,DWORD PTR [edi+0x8]
1004e22e:	f3 0f 59 c3          	mulss  xmm0,xmm3
1004e232:	5f                   	pop    edi
1004e233:	5e                   	pop    esi
1004e234:	5b                   	pop    ebx
1004e235:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e239:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
1004e23e:	f3 0f 59 c2          	mulss  xmm0,xmm2
1004e242:	f3 0f 58 c8          	addss  xmm1,xmm0
1004e246:	f3 0f 11 48 08       	movss  DWORD PTR [eax+0x8],xmm1
1004e24b:	8b e5                	mov    esp,ebp
1004e24d:	5d                   	pop    ebp
1004e24e:	c3                   	ret
