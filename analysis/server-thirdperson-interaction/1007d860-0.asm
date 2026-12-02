
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007d860 <.text+0x7c860>:
1007d860:	55                   	push   ebp
1007d861:	8b ec                	mov    ebp,esp
1007d863:	56                   	push   esi
1007d864:	57                   	push   edi
1007d865:	8b f9                	mov    edi,ecx
1007d867:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1007d86a:	8b 01                	mov    eax,DWORD PTR [ecx]
1007d86c:	83 e8 01             	sub    eax,0x1
1007d86f:	0f 84 17 01 00 00    	je     0x1007d98c
1007d875:	83 e8 01             	sub    eax,0x1
1007d878:	74 2d                	je     0x1007d8a7
1007d87a:	83 e8 01             	sub    eax,0x1
1007d87d:	74 0e                	je     0x1007d88d
1007d87f:	51                   	push   ecx
1007d880:	8b cf                	mov    ecx,edi
1007d882:	e8 89 1a 04 00       	call   0x100bf310
1007d887:	5f                   	pop    edi
1007d888:	5e                   	pop    esi
1007d889:	5d                   	pop    ebp
1007d88a:	c2 04 00             	ret    0x4
1007d88d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007d890:	c6 87 68 03 00 00 01 	mov    BYTE PTR [edi+0x368],0x1
1007d897:	5f                   	pop    edi
1007d898:	5e                   	pop    esi
1007d899:	c7 80 14 01 00 00 01 	mov    DWORD PTR [eax+0x114],0x1
1007d8a0:	00 00 00 
1007d8a3:	5d                   	pop    ebp
1007d8a4:	c2 04 00             	ret    0x4
1007d8a7:	8d 8f 6c 03 00 00    	lea    ecx,[edi+0x36c]
1007d8ad:	e8 ce 9e f9 ff       	call   0x10017780
1007d8b2:	85 c0                	test   eax,eax
1007d8b4:	0f 84 52 02 00 00    	je     0x1007db0c
1007d8ba:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007d8bd:	6a 64                	push   0x64
1007d8bf:	6a 00                	push   0x0
1007d8c1:	83 ec 08             	sub    esp,0x8
1007d8c4:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007d8cb:	3f 
1007d8cc:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007d8d3:	68 74 bf 1a 10       	push   0x101abf74
1007d8d8:	6a 04                	push   0x4
1007d8da:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007d8e0:	e8 0b f1 07 00       	call   0x100fc9f0
1007d8e5:	83 c4 0c             	add    esp,0xc
1007d8e8:	8d 8f 6c 03 00 00    	lea    ecx,[edi+0x36c]
1007d8ee:	c7 44 24 0c 00 00 20 	mov    DWORD PTR [esp+0xc],0x41200000
1007d8f5:	41 
1007d8f6:	c7 44 24 08 00 00 00 	mov    DWORD PTR [esp+0x8],0x40000000
1007d8fd:	40 
1007d8fe:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
1007d905:	41 
1007d906:	c7 04 24 00 00 a0 40 	mov    DWORD PTR [esp],0x40a00000
1007d90d:	e8 8e 9e f9 ff       	call   0x100177a0
1007d912:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d915:	83 c0 08             	add    eax,0x8
1007d918:	50                   	push   eax
1007d919:	e8 c2 c4 09 00       	call   0x10119de0
1007d91e:	83 c4 14             	add    esp,0x14
1007d921:	8d 8f 6c 03 00 00    	lea    ecx,[edi+0x36c]
1007d927:	e8 74 9e f9 ff       	call   0x100177a0
1007d92c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d92f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007d935:	6a 00                	push   0x0
1007d937:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
1007d93d:	6a 01                	push   0x1
1007d93f:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007d945:	83 c4 0c             	add    esp,0xc
1007d948:	c7 04 24 00 00 8c 42 	mov    DWORD PTR [esp],0x428c0000
1007d94f:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1007d955:	6a 00                	push   0x0
1007d957:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007d95d:	6a 00                	push   0x0
1007d95f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007d965:	83 c4 0c             	add    esp,0xc
1007d968:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1007d96e:	8d 8f 6c 03 00 00    	lea    ecx,[edi+0x36c]
1007d974:	e8 27 9e f9 ff       	call   0x100177a0
1007d979:	5f                   	pop    edi
1007d97a:	5e                   	pop    esi
1007d97b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d97e:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x42960000
1007d985:	00 96 42 
1007d988:	5d                   	pop    ebp
1007d989:	c2 04 00             	ret    0x4
1007d98c:	53                   	push   ebx
1007d98d:	8d 9f 6c 03 00 00    	lea    ebx,[edi+0x36c]
1007d993:	8b cb                	mov    ecx,ebx
1007d995:	e8 e6 9d f9 ff       	call   0x10017780
1007d99a:	85 c0                	test   eax,eax
1007d99c:	0f 84 69 01 00 00    	je     0x1007db0b
1007d9a2:	8b cb                	mov    ecx,ebx
1007d9a4:	e8 f7 9d f9 ff       	call   0x100177a0
1007d9a9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d9ac:	50                   	push   eax
1007d9ad:	e8 2e 4c f9 ff       	call   0x100125e0
1007d9b2:	83 c4 04             	add    esp,0x4
1007d9b5:	8b cb                	mov    ecx,ebx
1007d9b7:	c6 80 29 1f 00 00 01 	mov    BYTE PTR [eax+0x1f29],0x1
1007d9be:	e8 dd 9d f9 ff       	call   0x100177a0
1007d9c3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d9c6:	50                   	push   eax
1007d9c7:	e8 14 4c f9 ff       	call   0x100125e0
1007d9cc:	83 c4 04             	add    esp,0x4
1007d9cf:	8b cb                	mov    ecx,ebx
1007d9d1:	8b b0 b4 05 00 00    	mov    esi,DWORD PTR [eax+0x5b4]
1007d9d7:	83 ce 01             	or     esi,0x1
1007d9da:	e8 c1 9d f9 ff       	call   0x100177a0
1007d9df:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d9e2:	50                   	push   eax
1007d9e3:	e8 f8 4b f9 ff       	call   0x100125e0
1007d9e8:	83 c4 04             	add    esp,0x4
1007d9eb:	8b cb                	mov    ecx,ebx
1007d9ed:	89 b0 b4 05 00 00    	mov    DWORD PTR [eax+0x5b4],esi
1007d9f3:	e8 a8 9d f9 ff       	call   0x100177a0
1007d9f8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d9fb:	50                   	push   eax
1007d9fc:	e8 df 4b f9 ff       	call   0x100125e0
1007da01:	83 c4 04             	add    esp,0x4
1007da04:	8b cb                	mov    ecx,ebx
1007da06:	8b b0 b4 05 00 00    	mov    esi,DWORD PTR [eax+0x5b4]
1007da0c:	83 ce 02             	or     esi,0x2
1007da0f:	e8 8c 9d f9 ff       	call   0x100177a0
1007da14:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007da17:	50                   	push   eax
1007da18:	e8 c3 4b f9 ff       	call   0x100125e0
1007da1d:	83 c4 04             	add    esp,0x4
1007da20:	8b cb                	mov    ecx,ebx
1007da22:	89 b0 b4 05 00 00    	mov    DWORD PTR [eax+0x5b4],esi
1007da28:	e8 73 9d f9 ff       	call   0x100177a0
1007da2d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007da30:	50                   	push   eax
1007da31:	e8 aa 4b f9 ff       	call   0x100125e0
1007da36:	83 c4 04             	add    esp,0x4
1007da39:	8b cb                	mov    ecx,ebx
1007da3b:	8b b0 b4 05 00 00    	mov    esi,DWORD PTR [eax+0x5b4]
1007da41:	83 ce 04             	or     esi,0x4
1007da44:	e8 57 9d f9 ff       	call   0x100177a0
1007da49:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007da4c:	50                   	push   eax
1007da4d:	e8 8e 4b f9 ff       	call   0x100125e0
1007da52:	83 c4 04             	add    esp,0x4
1007da55:	8b cb                	mov    ecx,ebx
1007da57:	89 b0 b4 05 00 00    	mov    DWORD PTR [eax+0x5b4],esi
1007da5d:	e8 3e 9d f9 ff       	call   0x100177a0
1007da62:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007da65:	50                   	push   eax
1007da66:	e8 75 4b f9 ff       	call   0x100125e0
1007da6b:	83 c4 04             	add    esp,0x4
1007da6e:	8b cb                	mov    ecx,ebx
1007da70:	8b b0 b4 05 00 00    	mov    esi,DWORD PTR [eax+0x5b4]
1007da76:	83 ce 20             	or     esi,0x20
1007da79:	e8 22 9d f9 ff       	call   0x100177a0
1007da7e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007da81:	50                   	push   eax
1007da82:	e8 59 4b f9 ff       	call   0x100125e0
1007da87:	83 c4 04             	add    esp,0x4
1007da8a:	8b cb                	mov    ecx,ebx
1007da8c:	89 b0 b4 05 00 00    	mov    DWORD PTR [eax+0x5b4],esi
1007da92:	e8 09 9d f9 ff       	call   0x100177a0
1007da97:	8b cb                	mov    ecx,ebx
1007da99:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007da9c:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
1007daa3:	00 00 00 
1007daa6:	e8 f5 9c f9 ff       	call   0x100177a0
1007daab:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007daae:	50                   	push   eax
1007daaf:	e8 2c 4b f9 ff       	call   0x100125e0
1007dab4:	83 c4 04             	add    esp,0x4
1007dab7:	8b c8                	mov    ecx,eax
1007dab9:	8b 10                	mov    edx,DWORD PTR [eax]
1007dabb:	6a 01                	push   0x1
1007dabd:	ff 77 04             	push   DWORD PTR [edi+0x4]
1007dac0:	ff 52 6c             	call   DWORD PTR [edx+0x6c]
1007dac3:	80 bf 68 03 00 00 00 	cmp    BYTE PTR [edi+0x368],0x0
1007daca:	74 3f                	je     0x1007db0b
1007dacc:	83 ec 10             	sub    esp,0x10
1007dacf:	8b cb                	mov    ecx,ebx
1007dad1:	c7 44 24 0c 00 00 20 	mov    DWORD PTR [esp+0xc],0x41200000
1007dad8:	41 
1007dad9:	c7 44 24 08 cd cc cc 	mov    DWORD PTR [esp+0x8],0x3dcccccd
1007dae0:	3d 
1007dae1:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
1007dae8:	41 
1007dae9:	c7 04 24 00 00 a0 40 	mov    DWORD PTR [esp],0x40a00000
1007daf0:	e8 ab 9c f9 ff       	call   0x100177a0
1007daf5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007daf8:	83 c0 08             	add    eax,0x8
1007dafb:	50                   	push   eax
1007dafc:	e8 df c2 09 00       	call   0x10119de0
1007db01:	83 c4 14             	add    esp,0x14
1007db04:	c6 87 68 03 00 00 00 	mov    BYTE PTR [edi+0x368],0x0
1007db0b:	5b                   	pop    ebx
1007db0c:	5f                   	pop    edi
1007db0d:	5e                   	pop    esi
1007db0e:	5d                   	pop    ebp
1007db0f:	c2 04 00             	ret    0x4
