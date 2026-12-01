
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10094860 <.text+0x93860>:
10094860:	55                   	push   ebp
10094861:	8b ec                	mov    ebp,esp
10094863:	53                   	push   ebx
10094864:	8b 5d 14             	mov    ebx,DWORD PTR [ebp+0x14]
10094867:	56                   	push   esi
10094868:	8b f1                	mov    esi,ecx
1009486a:	57                   	push   edi
1009486b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009486e:	f7 80 a4 01 00 00 00 	test   DWORD PTR [eax+0x1a4],0x400
10094875:	04 00 00 
10094878:	0f 84 d1 00 00 00    	je     0x1009494f
1009487e:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
10094884:	85 c0                	test   eax,eax
10094886:	0f 84 c3 00 00 00    	je     0x1009494f
1009488c:	83 be e0 00 00 00 00 	cmp    DWORD PTR [esi+0xe0],0x0
10094893:	0f 84 b6 00 00 00    	je     0x1009494f
10094899:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1009489c:	83 ec 0c             	sub    esp,0xc
1009489f:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
100948a4:	f3 0f 10 4d 0c       	movss  xmm1,DWORD PTR [ebp+0xc]
100948a9:	f3 0f 10 55 10       	movss  xmm2,DWORD PTR [ebp+0x10]
100948ae:	f3 0f 5c 40 08       	subss  xmm0,DWORD PTR [eax+0x8]
100948b3:	f3 0f 5c 48 0c       	subss  xmm1,DWORD PTR [eax+0xc]
100948b8:	f3 0f 5c 50 10       	subss  xmm2,DWORD PTR [eax+0x10]
100948bd:	f3 0f 10 1d e0 1e 1a 	movss  xmm3,DWORD PTR ds:0x101a1ee0
100948c4:	10 
100948c5:	8b c4                	mov    eax,esp
100948c7:	f3 0f 59 c3          	mulss  xmm0,xmm3
100948cb:	f3 0f 59 cb          	mulss  xmm1,xmm3
100948cf:	f3 0f 59 d3          	mulss  xmm2,xmm3
100948d3:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100948d7:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
100948dc:	f3 0f 11 50 08       	movss  DWORD PTR [eax+0x8],xmm2
100948e1:	ff b6 dc 00 00 00    	push   DWORD PTR [esi+0xdc]
100948e7:	e8 e4 05 03 00       	call   0x100c4ed0
100948ec:	8b 86 e0 00 00 00    	mov    eax,DWORD PTR [esi+0xe0]
100948f2:	8d 7b 14             	lea    edi,[ebx+0x14]
100948f5:	f3 0f 10 07          	movss  xmm0,DWORD PTR [edi]
100948f9:	83 c4 04             	add    esp,0x4
100948fc:	f3 0f 10 4f 04       	movss  xmm1,DWORD PTR [edi+0x4]
10094901:	f3 0f 10 57 08       	movss  xmm2,DWORD PTR [edi+0x8]
10094906:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10094909:	f3 0f 10 1d e0 1e 1a 	movss  xmm3,DWORD PTR ds:0x101a1ee0
10094910:	10 
10094911:	f3 0f 5c 40 08       	subss  xmm0,DWORD PTR [eax+0x8]
10094916:	f3 0f 5c 48 0c       	subss  xmm1,DWORD PTR [eax+0xc]
1009491b:	f3 0f 5c 50 10       	subss  xmm2,DWORD PTR [eax+0x10]
10094920:	8b c4                	mov    eax,esp
10094922:	f3 0f 59 c3          	mulss  xmm0,xmm3
10094926:	f3 0f 59 cb          	mulss  xmm1,xmm3
1009492a:	f3 0f 59 d3          	mulss  xmm2,xmm3
1009492e:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10094932:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
10094937:	f3 0f 11 50 08       	movss  DWORD PTR [eax+0x8],xmm2
1009493c:	ff b6 e0 00 00 00    	push   DWORD PTR [esi+0xe0]
10094942:	e8 89 05 03 00       	call   0x100c4ed0
10094947:	83 c4 10             	add    esp,0x10
1009494a:	e9 8d 00 00 00       	jmp    0x100949dc
1009494f:	83 be dc 00 00 00 00 	cmp    DWORD PTR [esi+0xdc],0x0
10094956:	74 30                	je     0x10094988
10094958:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
1009495d:	83 ec 0c             	sub    esp,0xc
10094960:	8b c4                	mov    eax,esp
10094962:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10094966:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
1009496b:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10094970:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
10094975:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1009497a:	ff b6 dc 00 00 00    	push   DWORD PTR [esi+0xdc]
10094980:	e8 cb fb 02 00       	call   0x100c4550
10094985:	83 c4 10             	add    esp,0x10
10094988:	83 be e0 00 00 00 00 	cmp    DWORD PTR [esi+0xe0],0x0
1009498f:	8d 7b 14             	lea    edi,[ebx+0x14]
10094992:	74 23                	je     0x100949b7
10094994:	8b 07                	mov    eax,DWORD PTR [edi]
10094996:	83 ec 0c             	sub    esp,0xc
10094999:	8b cc                	mov    ecx,esp
1009499b:	89 01                	mov    DWORD PTR [ecx],eax
1009499d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100949a0:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100949a3:	8b 47 08             	mov    eax,DWORD PTR [edi+0x8]
100949a6:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100949a9:	ff b6 e0 00 00 00    	push   DWORD PTR [esi+0xe0]
100949af:	e8 9c fb 02 00       	call   0x100c4550
100949b4:	83 c4 10             	add    esp,0x10
100949b7:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100949ba:	f3 0f 7e 45 08       	movq   xmm0,QWORD PTR [ebp+0x8]
100949bf:	66 0f d6 41 08       	movq   QWORD PTR [ecx+0x8],xmm0
100949c4:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
100949c7:	89 41 10             	mov    DWORD PTR [ecx+0x10],eax
100949ca:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100949cd:	f3 0f 7e 07          	movq   xmm0,QWORD PTR [edi]
100949d1:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
100949d6:	8b 47 08             	mov    eax,DWORD PTR [edi+0x8]
100949d9:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
100949dc:	53                   	push   ebx
100949dd:	8b ce                	mov    ecx,esi
100949df:	e8 fc dc ff ff       	call   0x100926e0
100949e4:	57                   	push   edi
100949e5:	8d 45 08             	lea    eax,[ebp+0x8]
100949e8:	8b ce                	mov    ecx,esi
100949ea:	50                   	push   eax
100949eb:	e8 40 f9 ff ff       	call   0x10094330
100949f0:	5f                   	pop    edi
100949f1:	5e                   	pop    esi
100949f2:	5b                   	pop    ebx
100949f3:	5d                   	pop    ebp
100949f4:	c2 10 00             	ret    0x10
