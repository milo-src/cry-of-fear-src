
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a6980 <.text+0xa5980>:
100a6980:	55                   	push   ebp
100a6981:	8b ec                	mov    ebp,esp
100a6983:	83 ec 14             	sub    esp,0x14
100a6986:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
100a698b:	33 c5                	xor    eax,ebp
100a698d:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100a6990:	56                   	push   esi
100a6991:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100a6994:	57                   	push   edi
100a6995:	8b f9                	mov    edi,ecx
100a6997:	85 f6                	test   esi,esi
100a6999:	0f 84 aa 00 00 00    	je     0x100a6a49
100a699f:	8b 06                	mov    eax,DWORD PTR [esi]
100a69a1:	8b ce                	mov    ecx,esi
100a69a3:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100a69a9:	85 c0                	test   eax,eax
100a69ab:	0f 84 98 00 00 00    	je     0x100a6a49
100a69b1:	ff 76 04             	push   DWORD PTR [esi+0x4]
100a69b4:	e8 27 bc f6 ff       	call   0x100125e0
100a69b9:	8b f0                	mov    esi,eax
100a69bb:	83 c4 04             	add    esp,0x4
100a69be:	85 f6                	test   esi,esi
100a69c0:	0f 84 83 00 00 00    	je     0x100a6a49
100a69c6:	ff b6 68 23 00 00    	push   DWORD PTR [esi+0x2368]
100a69cc:	8d 45 ec             	lea    eax,[ebp-0x14]
100a69cf:	ff b6 64 23 00 00    	push   DWORD PTR [esi+0x2364]
100a69d5:	ff b6 60 23 00 00    	push   DWORD PTR [esi+0x2360]
100a69db:	ff b6 5c 23 00 00    	push   DWORD PTR [esi+0x235c]
100a69e1:	68 74 64 1c 10       	push   0x101c6474
100a69e6:	50                   	push   eax
100a69e7:	e8 74 87 f7 ff       	call   0x1001f160
100a69ec:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a69ef:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a69f5:	6a 00                	push   0x0
100a69f7:	ff 35 ec 65 22 10    	push   DWORD PTR ds:0x102265ec
100a69fd:	6a 01                	push   0x1
100a69ff:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a6a05:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100a6a08:	ff b0 48 02 00 00    	push   DWORD PTR [eax+0x248]
100a6a0e:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a6a14:	6a 00                	push   0x0
100a6a16:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a6a1c:	6a 00                	push   0x0
100a6a1e:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a6a24:	6a 00                	push   0x0
100a6a26:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a6a2c:	8d 45 ec             	lea    eax,[ebp-0x14]
100a6a2f:	50                   	push   eax
100a6a30:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a6a36:	83 c4 3c             	add    esp,0x3c
100a6a39:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a6a3f:	c7 86 a0 1e 00 00 01 	mov    DWORD PTR [esi+0x1ea0],0x1
100a6a46:	00 00 00 
100a6a49:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100a6a4c:	5f                   	pop    edi
100a6a4d:	33 cd                	xor    ecx,ebp
100a6a4f:	5e                   	pop    esi
100a6a50:	e8 5e 71 09 00       	call   0x1013dbb3
100a6a55:	8b e5                	mov    esp,ebp
100a6a57:	5d                   	pop    ebp
100a6a58:	c2 10 00             	ret    0x10
