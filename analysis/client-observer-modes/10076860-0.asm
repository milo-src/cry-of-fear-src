
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10076860 <.text+0x75860>:
10076860:	55                   	push   ebp
10076861:	8b ec                	mov    ebp,esp
10076863:	83 ec 2c             	sub    esp,0x2c
10076866:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1007686b:	33 c5                	xor    eax,ebp
1007686d:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10076870:	53                   	push   ebx
10076871:	8b d9                	mov    ebx,ecx
10076873:	ff 15 68 27 1b 10    	call   DWORD PTR ds:0x101b2768
10076879:	85 c0                	test   eax,eax
1007687b:	75 31                	jne    0x100768ae
1007687d:	0f b6 45 08          	movzx  eax,BYTE PTR [ebp+0x8]
10076881:	50                   	push   eax
10076882:	8d 45 dc             	lea    eax,[ebp-0x24]
10076885:	68 ac f5 14 10       	push   0x1014f5ac
1007688a:	50                   	push   eax
1007688b:	e8 70 60 f9 ff       	call   0x1000c900
10076890:	8d 45 dc             	lea    eax,[ebp-0x24]
10076893:	50                   	push   eax
10076894:	ff 15 54 26 1b 10    	call   DWORD PTR ds:0x101b2654
1007689a:	83 c4 10             	add    esp,0x10
1007689d:	5b                   	pop    ebx
1007689e:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100768a1:	33 cd                	xor    ecx,ebp
100768a3:	e8 18 da 03 00       	call   0x100b42c0
100768a8:	8b e5                	mov    esp,ebp
100768aa:	5d                   	pop    ebp
100768ab:	c2 04 00             	ret    0x4
100768ae:	a1 bc 93 55 10       	mov    eax,ds:0x105593bc
100768b3:	b9 01 00 00 00       	mov    ecx,0x1
100768b8:	85 c0                	test   eax,eax
100768ba:	c7 05 bc 93 55 10 00 	mov    DWORD PTR ds:0x105593bc,0x0
100768c1:	00 00 00 
100768c4:	56                   	push   esi
100768c5:	0f 45 c8             	cmovne ecx,eax
100768c8:	0f b6 45 08          	movzx  eax,BYTE PTR [ebp+0x8]
100768cc:	83 f0 01             	xor    eax,0x1
100768cf:	89 4d d4             	mov    DWORD PTR [ebp-0x2c],ecx
100768d2:	8b f1                	mov    esi,ecx
100768d4:	8b 0d 00 26 1b 10    	mov    ecx,DWORD PTR ds:0x101b2600
100768da:	57                   	push   edi
100768db:	8d 04 45 ff ff ff ff 	lea    eax,[eax*2-0x1]
100768e2:	89 45 d8             	mov    DWORD PTR [ebp-0x28],eax
100768e5:	e8 96 26 03 00       	call   0x100a8f80
100768ea:	b8 40 00 00 00       	mov    eax,0x40
100768ef:	90                   	nop
100768f0:	03 75 d8             	add    esi,DWORD PTR [ebp-0x28]
100768f3:	83 fe 40             	cmp    esi,0x40
100768f6:	7e 07                	jle    0x100768ff
100768f8:	be 01 00 00 00       	mov    esi,0x1
100768fd:	eb 06                	jmp    0x10076905
100768ff:	83 fe 01             	cmp    esi,0x1
10076902:	0f 4c f0             	cmovl  esi,eax
10076905:	56                   	push   esi
10076906:	ff 15 dc 26 1b 10    	call   DWORD PTR ds:0x101b26dc
1007690c:	83 c4 04             	add    esp,0x4
1007690f:	8b f8                	mov    edi,eax
10076911:	8b cb                	mov    ecx,ebx
10076913:	57                   	push   edi
10076914:	e8 27 05 00 00       	call   0x10076e40
10076919:	84 c0                	test   al,al
1007691b:	75 12                	jne    0x1007692f
1007691d:	b8 40 00 00 00       	mov    eax,0x40
10076922:	3b 75 d4             	cmp    esi,DWORD PTR [ebp-0x2c]
10076925:	75 c9                	jne    0x100768f0
10076927:	8b 35 bc 93 55 10    	mov    esi,DWORD PTR ds:0x105593bc
1007692d:	eb 06                	jmp    0x10076935
1007692f:	89 35 bc 93 55 10    	mov    DWORD PTR ds:0x105593bc,esi
10076935:	85 f6                	test   esi,esi
10076937:	75 68                	jne    0x100769a1
10076939:	68 bc f5 14 10       	push   0x1014f5bc
1007693e:	ff 15 ac 26 1b 10    	call   DWORD PTR ds:0x101b26ac
10076944:	f3 0f 10 83 18 0f 00 	movss  xmm0,DWORD PTR [ebx+0xf18]
1007694b:	00 
1007694c:	83 c4 04             	add    esp,0x4
1007694f:	f3 0f 11 05 40 95 55 	movss  DWORD PTR ds:0x10559540,xmm0
10076956:	10 
10076957:	f3 0f 10 83 1c 0f 00 	movss  xmm0,DWORD PTR [ebx+0xf1c]
1007695e:	00 
1007695f:	f3 0f 11 05 44 95 55 	movss  DWORD PTR ds:0x10559544,xmm0
10076966:	10 
10076967:	f3 0f 10 83 20 0f 00 	movss  xmm0,DWORD PTR [ebx+0xf20]
1007696e:	00 
1007696f:	f3 0f 11 05 48 95 55 	movss  DWORD PTR ds:0x10559548,xmm0
10076976:	10 
10076977:	f3 0f 10 83 24 0f 00 	movss  xmm0,DWORD PTR [ebx+0xf24]
1007697e:	00 
1007697f:	f3 0f 11 05 4c 95 55 	movss  DWORD PTR ds:0x1055954c,xmm0
10076986:	10 
10076987:	f3 0f 10 83 28 0f 00 	movss  xmm0,DWORD PTR [ebx+0xf28]
1007698e:	00 
1007698f:	f3 0f 11 05 50 95 55 	movss  DWORD PTR ds:0x10559550,xmm0
10076996:	10 
10076997:	f3 0f 10 83 2c 0f 00 	movss  xmm0,DWORD PTR [ebx+0xf2c]
1007699e:	00 
1007699f:	eb 58                	jmp    0x100769f9
100769a1:	f3 0f 10 87 48 0b 00 	movss  xmm0,DWORD PTR [edi+0xb48]
100769a8:	00 
100769a9:	f3 0f 11 05 40 95 55 	movss  DWORD PTR ds:0x10559540,xmm0
100769b0:	10 
100769b1:	f3 0f 10 87 4c 0b 00 	movss  xmm0,DWORD PTR [edi+0xb4c]
100769b8:	00 
100769b9:	f3 0f 11 05 44 95 55 	movss  DWORD PTR ds:0x10559544,xmm0
100769c0:	10 
100769c1:	f3 0f 10 87 50 0b 00 	movss  xmm0,DWORD PTR [edi+0xb50]
100769c8:	00 
100769c9:	f3 0f 11 05 48 95 55 	movss  DWORD PTR ds:0x10559548,xmm0
100769d0:	10 
100769d1:	f3 0f 10 87 54 0b 00 	movss  xmm0,DWORD PTR [edi+0xb54]
100769d8:	00 
100769d9:	f3 0f 11 05 4c 95 55 	movss  DWORD PTR ds:0x1055954c,xmm0
100769e0:	10 
100769e1:	f3 0f 10 87 58 0b 00 	movss  xmm0,DWORD PTR [edi+0xb58]
100769e8:	00 
100769e9:	f3 0f 11 05 50 95 55 	movss  DWORD PTR ds:0x10559550,xmm0
100769f0:	10 
100769f1:	f3 0f 10 87 5c 0b 00 	movss  xmm0,DWORD PTR [edi+0xb5c]
100769f8:	00 
100769f9:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100769fc:	5f                   	pop    edi
100769fd:	5e                   	pop    esi
100769fe:	33 cd                	xor    ecx,ebp
10076a00:	f3 0f 11 05 54 95 55 	movss  DWORD PTR ds:0x10559554,xmm0
10076a07:	10 
10076a08:	c7 05 d4 b5 55 10 01 	mov    DWORD PTR ds:0x1055b5d4,0x1
10076a0f:	00 00 00 
10076a12:	5b                   	pop    ebx
10076a13:	e8 a8 d8 03 00       	call   0x100b42c0
10076a18:	8b e5                	mov    esp,ebp
10076a1a:	5d                   	pop    ebp
10076a1b:	c2 04 00             	ret    0x4
