
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a43a0 <.text+0xa33a0>:
100a43a0:	55                   	push   ebp
100a43a1:	8b ec                	mov    ebp,esp
100a43a3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100a43a6:	83 ec 0c             	sub    esp,0xc
100a43a9:	56                   	push   esi
100a43aa:	8b f1                	mov    esi,ecx
100a43ac:	85 c0                	test   eax,eax
100a43ae:	0f 84 36 01 00 00    	je     0x100a44ea
100a43b4:	57                   	push   edi
100a43b5:	ff 70 04             	push   DWORD PTR [eax+0x4]
100a43b8:	e8 23 e2 f6 ff       	call   0x100125e0
100a43bd:	8b f8                	mov    edi,eax
100a43bf:	83 c4 04             	add    esp,0x4
100a43c2:	85 ff                	test   edi,edi
100a43c4:	0f 84 1f 01 00 00    	je     0x100a44e9
100a43ca:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a43cd:	83 c1 08             	add    ecx,0x8
100a43d0:	51                   	push   ecx
100a43d1:	56                   	push   esi
100a43d2:	e8 09 5c 07 00       	call   0x10119fe0
100a43d7:	83 c4 08             	add    esp,0x8
100a43da:	8b cf                	mov    ecx,edi
100a43dc:	6a 00                	push   0x0
100a43de:	e8 0d ac 03 00       	call   0x100deff0
100a43e3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a43e6:	81 88 a8 01 00 00 80 	or     DWORD PTR [eax+0x1a8],0x80
100a43ed:	00 00 00 
100a43f0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a43f3:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a43f6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a43fc:	8d 41 50             	lea    eax,[ecx+0x50]
100a43ff:	50                   	push   eax
100a4400:	8d 41 08             	lea    eax,[ecx+0x8]
100a4403:	50                   	push   eax
100a4404:	68 68 1c 1b 10       	push   0x101b1c68
100a4409:	e8 42 35 f7 ff       	call   0x10017950
100a440e:	83 c4 10             	add    esp,0x10
100a4411:	89 87 ac 05 00 00    	mov    DWORD PTR [edi+0x5ac],eax
100a4417:	85 c0                	test   eax,eax
100a4419:	0f 84 ca 00 00 00    	je     0x100a44e9
100a441f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a4422:	f3 0f 10 49 0c       	movss  xmm1,DWORD PTR [ecx+0xc]
100a4427:	f3 0f 10 51 10       	movss  xmm2,DWORD PTR [ecx+0x10]
100a442c:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
100a4431:	8d 4d f4             	lea    ecx,[ebp-0xc]
100a4434:	51                   	push   ecx
100a4435:	50                   	push   eax
100a4436:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
100a443b:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
100a4440:	f3 0f 11 55 fc       	movss  DWORD PTR [ebp-0x4],xmm2
100a4445:	e8 96 5b 07 00       	call   0x10119fe0
100a444a:	8b 87 ac 05 00 00    	mov    eax,DWORD PTR [edi+0x5ac]
100a4450:	68 3c 7c 1c 10       	push   0x101c7c3c
100a4455:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a4458:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a445e:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100a4464:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a4467:	83 c4 10             	add    esp,0x10
100a446a:	ba 54 7c 1c 10       	mov    edx,0x101c7c54
100a446f:	b9 68 7c 1c 10       	mov    ecx,0x101c7c68
100a4474:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
100a447b:	0f 44 ca             	cmove  ecx,edx
100a447e:	51                   	push   ecx
100a447f:	8b 8f ac 05 00 00    	mov    ecx,DWORD PTR [edi+0x5ac]
100a4485:	e8 36 dc 01 00       	call   0x100c20c0
100a448a:	ff b7 ac 05 00 00    	push   DWORD PTR [edi+0x5ac]
100a4490:	8d 8f 88 03 00 00    	lea    ecx,[edi+0x388]
100a4496:	e8 a5 32 f7 ff       	call   0x10017740
100a449b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a449e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a44a4:	6a 00                	push   0x0
100a44a6:	ff 35 4c 66 22 10    	push   DWORD PTR ds:0x1022664c
100a44ac:	6a 01                	push   0x1
100a44ae:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a44b4:	83 c4 10             	add    esp,0x10
100a44b7:	8d 8f 88 03 00 00    	lea    ecx,[edi+0x388]
100a44bd:	e8 de 32 f7 ff       	call   0x100177a0
100a44c2:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a44c5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a44cb:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100a44d1:	50                   	push   eax
100a44d2:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100a44d8:	6a 00                	push   0x0
100a44da:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a44e0:	83 c4 0c             	add    esp,0xc
100a44e3:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a44e9:	5f                   	pop    edi
100a44ea:	5e                   	pop    esi
100a44eb:	8b e5                	mov    esp,ebp
100a44ed:	5d                   	pop    ebp
100a44ee:	c2 10 00             	ret    0x10
