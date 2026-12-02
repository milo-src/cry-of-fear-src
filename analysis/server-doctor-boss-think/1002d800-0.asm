
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002d800 <.text+0x2c800>:
1002d800:	55                   	push   ebp
1002d801:	8b ec                	mov    ebp,esp
1002d803:	81 ec 00 01 00 00    	sub    esp,0x100
1002d809:	56                   	push   esi
1002d80a:	57                   	push   edi
1002d80b:	8b f9                	mov    edi,ecx
1002d80d:	80 bf 6c 03 00 00 00 	cmp    BYTE PTR [edi+0x36c],0x0
1002d814:	0f 85 4c 0f 00 00    	jne    0x1002e766
1002d81a:	83 bf 9c 03 00 00 00 	cmp    DWORD PTR [edi+0x39c],0x0
1002d821:	75 7d                	jne    0x1002d8a0
1002d823:	68 30 21 1a 10       	push   0x101a2130
1002d828:	6a 00                	push   0x0
1002d82a:	e8 31 ac 0e 00       	call   0x10118460
1002d82f:	83 c4 08             	add    esp,0x8
1002d832:	85 c0                	test   eax,eax
1002d834:	0f 84 1d 0f 00 00    	je     0x1002e757
1002d83a:	ff 70 04             	push   DWORD PTR [eax+0x4]
1002d83d:	e8 9e 4d fe ff       	call   0x100125e0
1002d842:	83 c4 04             	add    esp,0x4
1002d845:	8b 80 b0 05 00 00    	mov    eax,DWORD PTR [eax+0x5b0]
1002d84b:	85 c0                	test   eax,eax
1002d84d:	0f 8e 04 0f 00 00    	jle    0x1002e757
1002d853:	89 87 9c 03 00 00    	mov    DWORD PTR [edi+0x39c],eax
1002d859:	83 f8 01             	cmp    eax,0x1
1002d85c:	75 1d                	jne    0x1002d87b
1002d85e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002d861:	c7 80 14 01 00 00 00 	mov    DWORD PTR [eax+0x114],0x0
1002d868:	00 00 00 
1002d86b:	8b 87 9c 03 00 00    	mov    eax,DWORD PTR [edi+0x39c]
1002d871:	c7 87 98 03 00 00 08 	mov    DWORD PTR [edi+0x398],0x8
1002d878:	00 00 00 
1002d87b:	83 f8 02             	cmp    eax,0x2
1002d87e:	0f 85 d3 0e 00 00    	jne    0x1002e757
1002d884:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002d887:	c7 80 14 01 00 00 01 	mov    DWORD PTR [eax+0x114],0x1
1002d88e:	00 00 00 
1002d891:	c7 87 98 03 00 00 06 	mov    DWORD PTR [edi+0x398],0x6
1002d898:	00 00 00 
1002d89b:	e9 b7 0e 00 00       	jmp    0x1002e757
1002d8a0:	51                   	push   ecx
1002d8a1:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1002d8a8:	e8 f3 14 fe ff       	call   0x1000eda0
1002d8ad:	8b cf                	mov    ecx,edi
1002d8af:	dd d8                	fstp   st(0)
1002d8b1:	e8 7a f1 ff ff       	call   0x1002ca30
1002d8b6:	83 bf 68 03 00 00 00 	cmp    DWORD PTR [edi+0x368],0x0
1002d8bd:	74 66                	je     0x1002d925
1002d8bf:	8d 8f 8c 01 00 00    	lea    ecx,[edi+0x18c]
1002d8c5:	e8 b6 9e fe ff       	call   0x10017780
1002d8ca:	85 c0                	test   eax,eax
1002d8cc:	74 13                	je     0x1002d8e1
1002d8ce:	8d 8f 8c 01 00 00    	lea    ecx,[edi+0x18c]
1002d8d4:	e8 b7 9e fe ff       	call   0x10017790
1002d8d9:	3b 87 68 03 00 00    	cmp    eax,DWORD PTR [edi+0x368]
1002d8df:	74 11                	je     0x1002d8f2
1002d8e1:	ff b7 68 03 00 00    	push   DWORD PTR [edi+0x368]
1002d8e7:	8d 8f 8c 01 00 00    	lea    ecx,[edi+0x18c]
1002d8ed:	e8 4e 9e fe ff       	call   0x10017740
1002d8f2:	8d 8f 84 01 00 00    	lea    ecx,[edi+0x184]
1002d8f8:	e8 83 9e fe ff       	call   0x10017780
1002d8fd:	85 c0                	test   eax,eax
1002d8ff:	74 13                	je     0x1002d914
1002d901:	8d 8f 84 01 00 00    	lea    ecx,[edi+0x184]
1002d907:	e8 84 9e fe ff       	call   0x10017790
1002d90c:	3b 87 68 03 00 00    	cmp    eax,DWORD PTR [edi+0x368]
1002d912:	74 11                	je     0x1002d925
1002d914:	ff b7 68 03 00 00    	push   DWORD PTR [edi+0x368]
1002d91a:	8d 8f 84 01 00 00    	lea    ecx,[edi+0x184]
1002d920:	e8 1b 9e fe ff       	call   0x10017740
1002d925:	80 bf 84 03 00 00 00 	cmp    BYTE PTR [edi+0x384],0x0
1002d92c:	0f 84 98 01 00 00    	je     0x1002daca
1002d932:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002d937:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002d93b:	0f 2f 87 78 03 00 00 	comiss xmm0,DWORD PTR [edi+0x378]
1002d942:	0f 86 82 01 00 00    	jbe    0x1002daca
1002d948:	8b b7 14 02 00 00    	mov    esi,DWORD PTR [edi+0x214]
1002d94e:	8b cf                	mov    ecx,edi
1002d950:	68 a8 ce 1a 10       	push   0x101acea8
1002d955:	e8 f6 f5 ff ff       	call   0x1002cf50
1002d95a:	3b f0                	cmp    esi,eax
1002d95c:	74 74                	je     0x1002d9d2
1002d95e:	68 e8 ce 1a 10       	push   0x101acee8
1002d963:	8b cf                	mov    ecx,edi
1002d965:	e8 e6 f5 ff ff       	call   0x1002cf50
1002d96a:	3b f0                	cmp    esi,eax
1002d96c:	74 64                	je     0x1002d9d2
1002d96e:	68 38 cf 1a 10       	push   0x101acf38
1002d973:	8b cf                	mov    ecx,edi
1002d975:	e8 d6 f5 ff ff       	call   0x1002cf50
1002d97a:	3b f0                	cmp    esi,eax
1002d97c:	74 54                	je     0x1002d9d2
1002d97e:	68 88 cf 1a 10       	push   0x101acf88
1002d983:	8b cf                	mov    ecx,edi
1002d985:	e8 c6 f5 ff ff       	call   0x1002cf50
1002d98a:	3b f0                	cmp    esi,eax
1002d98c:	74 44                	je     0x1002d9d2
1002d98e:	68 cc ce 1a 10       	push   0x101acecc
1002d993:	8b cf                	mov    ecx,edi
1002d995:	e8 b6 f5 ff ff       	call   0x1002cf50
1002d99a:	3b f0                	cmp    esi,eax
1002d99c:	74 34                	je     0x1002d9d2
1002d99e:	68 0c cf 1a 10       	push   0x101acf0c
1002d9a3:	8b cf                	mov    ecx,edi
1002d9a5:	e8 a6 f5 ff ff       	call   0x1002cf50
1002d9aa:	3b f0                	cmp    esi,eax
1002d9ac:	74 24                	je     0x1002d9d2
1002d9ae:	68 5c cf 1a 10       	push   0x101acf5c
1002d9b3:	8b cf                	mov    ecx,edi
1002d9b5:	e8 96 f5 ff ff       	call   0x1002cf50
1002d9ba:	3b f0                	cmp    esi,eax
1002d9bc:	74 14                	je     0x1002d9d2
1002d9be:	68 ac cf 1a 10       	push   0x101acfac
1002d9c3:	8b cf                	mov    ecx,edi
1002d9c5:	e8 86 f5 ff ff       	call   0x1002cf50
1002d9ca:	3b f0                	cmp    esi,eax
1002d9cc:	0f 85 f8 00 00 00    	jne    0x1002daca
1002d9d2:	8d 45 ac             	lea    eax,[ebp-0x54]
1002d9d5:	8b cf                	mov    ecx,edi
1002d9d7:	50                   	push   eax
1002d9d8:	8d 45 dc             	lea    eax,[ebp-0x24]
1002d9db:	50                   	push   eax
1002d9dc:	6a 09                	push   0x9
1002d9de:	e8 6d 0e fe ff       	call   0x1000e850
1002d9e3:	8b 87 9c 03 00 00    	mov    eax,DWORD PTR [edi+0x39c]
1002d9e9:	83 e8 01             	sub    eax,0x1
1002d9ec:	74 72                	je     0x1002da60
1002d9ee:	83 e8 01             	sub    eax,0x1
1002d9f1:	0f 85 d3 00 00 00    	jne    0x1002daca
1002d9f7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002d9fc:	6a 0a                	push   0xa
1002d9fe:	6a f6                	push   0xfffffff6
1002da00:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002da04:	f3 0f 58 05 24 97 1a 	addss  xmm0,DWORD PTR ds:0x101a9724
1002da0b:	10 
1002da0c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002da0f:	c6 87 84 03 00 00 00 	mov    BYTE PTR [edi+0x384],0x0
1002da16:	f3 0f 11 87 88 03 00 	movss  DWORD PTR [edi+0x388],xmm0
1002da1d:	00 
1002da1e:	8b b0 0c 02 00 00    	mov    esi,DWORD PTR [eax+0x20c]
1002da24:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002da2a:	83 c4 08             	add    esp,0x8
1002da2d:	83 c0 64             	add    eax,0x64
1002da30:	50                   	push   eax
1002da31:	6a 00                	push   0x0
1002da33:	83 ec 08             	sub    esp,0x8
1002da36:	8d 45 dc             	lea    eax,[ebp-0x24]
1002da39:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1002da40:	00 
1002da41:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002da48:	68 84 d0 1a 10       	push   0x101ad084
1002da4d:	50                   	push   eax
1002da4e:	56                   	push   esi
1002da4f:	e8 5c a8 0e 00       	call   0x101182b0
1002da54:	c7 87 98 03 00 00 06 	mov    DWORD PTR [edi+0x398],0x6
1002da5b:	00 00 00 
1002da5e:	eb 67                	jmp    0x1002dac7
1002da60:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002da65:	6a 0a                	push   0xa
1002da67:	6a f6                	push   0xfffffff6
1002da69:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002da6d:	f3 0f 58 05 a0 1e 1a 	addss  xmm0,DWORD PTR ds:0x101a1ea0
1002da74:	10 
1002da75:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002da78:	c6 87 84 03 00 00 00 	mov    BYTE PTR [edi+0x384],0x0
1002da7f:	f3 0f 11 87 88 03 00 	movss  DWORD PTR [edi+0x388],xmm0
1002da86:	00 
1002da87:	8b b0 0c 02 00 00    	mov    esi,DWORD PTR [eax+0x20c]
1002da8d:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002da93:	83 c4 08             	add    esp,0x8
1002da96:	83 c0 64             	add    eax,0x64
1002da99:	50                   	push   eax
1002da9a:	6a 00                	push   0x0
1002da9c:	83 ec 08             	sub    esp,0x8
1002da9f:	8d 45 dc             	lea    eax,[ebp-0x24]
1002daa2:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1002daa9:	00 
1002daaa:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002dab1:	68 6c d0 1a 10       	push   0x101ad06c
1002dab6:	50                   	push   eax
1002dab7:	56                   	push   esi
1002dab8:	e8 f3 a7 0e 00       	call   0x101182b0
1002dabd:	c7 87 98 03 00 00 08 	mov    DWORD PTR [edi+0x398],0x8
1002dac4:	00 00 00 
1002dac7:	83 c4 1c             	add    esp,0x1c
1002daca:	83 bf a0 03 00 00 01 	cmp    DWORD PTR [edi+0x3a0],0x1
1002dad1:	0f 85 72 0b 00 00    	jne    0x1002e649
1002dad7:	8b b7 14 02 00 00    	mov    esi,DWORD PTR [edi+0x214]
1002dadd:	8b cf                	mov    ecx,edi
1002dadf:	68 c0 ce 1a 10       	push   0x101acec0
1002dae4:	e8 67 f4 ff ff       	call   0x1002cf50
1002dae9:	3b f0                	cmp    esi,eax
1002daeb:	74 34                	je     0x1002db21
1002daed:	68 00 cf 1a 10       	push   0x101acf00
1002daf2:	8b cf                	mov    ecx,edi
1002daf4:	e8 57 f4 ff ff       	call   0x1002cf50
1002daf9:	3b f0                	cmp    esi,eax
1002dafb:	74 24                	je     0x1002db21
1002dafd:	68 50 cf 1a 10       	push   0x101acf50
1002db02:	8b cf                	mov    ecx,edi
1002db04:	e8 47 f4 ff ff       	call   0x1002cf50
1002db09:	3b f0                	cmp    esi,eax
1002db0b:	74 14                	je     0x1002db21
1002db0d:	68 a0 cf 1a 10       	push   0x101acfa0
1002db12:	8b cf                	mov    ecx,edi
1002db14:	e8 37 f4 ff ff       	call   0x1002cf50
1002db19:	3b f0                	cmp    esi,eax
1002db1b:	0f 85 8e 0a 00 00    	jne    0x1002e5af
1002db21:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002db26:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002db2a:	0f 2f 87 80 03 00 00 	comiss xmm0,DWORD PTR [edi+0x380]
1002db31:	0f 86 78 0a 00 00    	jbe    0x1002e5af
1002db37:	83 bf 68 03 00 00 00 	cmp    DWORD PTR [edi+0x368],0x0
1002db3e:	0f 84 6b 0a 00 00    	je     0x1002e5af
1002db44:	8d 85 38 ff ff ff    	lea    eax,[ebp-0xc8]
1002db4a:	8b cf                	mov    ecx,edi
1002db4c:	50                   	push   eax
1002db4d:	8d 45 e8             	lea    eax,[ebp-0x18]
1002db50:	50                   	push   eax
1002db51:	6a 09                	push   0x9
1002db53:	e8 f8 0c fe ff       	call   0x1000e850
1002db58:	8b 87 9c 03 00 00    	mov    eax,DWORD PTR [edi+0x39c]
1002db5e:	83 e8 01             	sub    eax,0x1
1002db61:	0f 84 99 03 00 00    	je     0x1002df00
1002db67:	83 e8 01             	sub    eax,0x1
1002db6a:	0f 85 3f 0a 00 00    	jne    0x1002e5af
1002db70:	8b 8f 68 03 00 00    	mov    ecx,DWORD PTR [edi+0x368]
1002db76:	8d 85 00 ff ff ff    	lea    eax,[ebp-0x100]
1002db7c:	50                   	push   eax
1002db7d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002db80:	8d 55 ac             	lea    edx,[ebp-0x54]
1002db83:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002db89:	8b 01                	mov    eax,DWORD PTR [ecx]
1002db8b:	6a 00                	push   0x0
1002db8d:	52                   	push   edx
1002db8e:	ff 90 00 01 00 00    	call   DWORD PTR [eax+0x100]
1002db94:	50                   	push   eax
1002db95:	8d 45 e8             	lea    eax,[ebp-0x18]
1002db98:	50                   	push   eax
1002db99:	e8 62 cc 0e 00       	call   0x1011a800
1002db9e:	8b 8d 30 ff ff ff    	mov    ecx,DWORD PTR [ebp-0xd0]
1002dba4:	83 c4 14             	add    esp,0x14
1002dba7:	85 c9                	test   ecx,ecx
1002dba9:	0f 84 00 0a 00 00    	je     0x1002e5af
1002dbaf:	8b 49 7c             	mov    ecx,DWORD PTR [ecx+0x7c]
1002dbb2:	85 c9                	test   ecx,ecx
1002dbb4:	0f 84 f5 09 00 00    	je     0x1002e5af
1002dbba:	8b 01                	mov    eax,DWORD PTR [ecx]
1002dbbc:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1002dbc2:	85 c0                	test   eax,eax
1002dbc4:	0f 84 e5 09 00 00    	je     0x1002e5af
1002dbca:	83 bf 98 03 00 00 00 	cmp    DWORD PTR [edi+0x398],0x0
1002dbd1:	0f 8e 61 02 00 00    	jle    0x1002de38
1002dbd7:	83 ec 08             	sub    esp,0x8
1002dbda:	c7 44 24 04 00 00 c0 	mov    DWORD PTR [esp+0x4],0x3fc00000
1002dbe1:	3f 
1002dbe2:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1002dbe9:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002dbef:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002dbf4:	83 c4 08             	add    esp,0x8
1002dbf7:	d8 00                	fadd   DWORD PTR [eax]
1002dbf9:	ff 8f 98 03 00 00    	dec    DWORD PTR [edi+0x398]
1002dbff:	8b 87 9c 03 00 00    	mov    eax,DWORD PTR [edi+0x39c]
1002dc05:	d9 9f 80 03 00 00    	fstp   DWORD PTR [edi+0x380]
1002dc0b:	83 f8 01             	cmp    eax,0x1
1002dc0e:	0f 85 b4 06 00 00    	jne    0x1002e2c8
1002dc14:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002dc17:	83 c0 50             	add    eax,0x50
1002dc1a:	50                   	push   eax
1002dc1b:	e8 00 b7 0e 00       	call   0x10119320
1002dc20:	8b 07                	mov    eax,DWORD PTR [edi]
1002dc22:	8d 4d ac             	lea    ecx,[ebp-0x54]
1002dc25:	83 c4 04             	add    esp,0x4
1002dc28:	51                   	push   ecx
1002dc29:	8b cf                	mov    ecx,edi
1002dc2b:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
1002dc31:	8b 07                	mov    eax,DWORD PTR [edi]
1002dc33:	8d 4d ac             	lea    ecx,[ebp-0x54]
1002dc36:	51                   	push   ecx
1002dc37:	8d 4d 88             	lea    ecx,[ebp-0x78]
1002dc3a:	51                   	push   ecx
1002dc3b:	8b cf                	mov    ecx,edi
1002dc3d:	ff 90 24 02 00 00    	call   DWORD PTR [eax+0x224]
1002dc43:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1002dc49:	8b cf                	mov    ecx,edi
1002dc4b:	50                   	push   eax
1002dc4c:	8d 45 b8             	lea    eax,[ebp-0x48]
1002dc4f:	50                   	push   eax
1002dc50:	6a 01                	push   0x1
1002dc52:	e8 69 0b fe ff       	call   0x1000e7c0
1002dc57:	83 ec 08             	sub    esp,0x8
1002dc5a:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x42200000
1002dc61:	42 
1002dc62:	c7 04 24 00 00 20 c2 	mov    DWORD PTR [esp],0xc2200000
1002dc69:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002dc6f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002dc74:	d9 5d cc             	fstp   DWORD PTR [ebp-0x34]
1002dc77:	c7 44 24 04 00 00 48 	mov    DWORD PTR [esp+0x4],0x43480000
1002dc7e:	43 
1002dc7f:	c7 04 24 00 00 96 42 	mov    DWORD PTR [esp],0x42960000
1002dc86:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1002dc8b:	f3 0f 11 45 c8       	movss  DWORD PTR [ebp-0x38],xmm0
1002dc90:	f3 0f 10 40 2c       	movss  xmm0,DWORD PTR [eax+0x2c]
1002dc95:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
1002dc9a:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
1002dc9f:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1002dca4:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002dcaa:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002dcaf:	d9 5d d8             	fstp   DWORD PTR [ebp-0x28]
1002dcb2:	c7 44 24 04 00 00 b4 	mov    DWORD PTR [esp+0x4],0x42b40000
1002dcb9:	42 
1002dcba:	c7 04 24 00 00 20 42 	mov    DWORD PTR [esp],0x42200000
1002dcc1:	f3 0f 10 40 34       	movss  xmm0,DWORD PTR [eax+0x34]
1002dcc6:	f3 0f 11 45 d4       	movss  DWORD PTR [ebp-0x2c],xmm0
1002dccb:	f3 0f 10 40 38       	movss  xmm0,DWORD PTR [eax+0x38]
1002dcd0:	f3 0f 11 45 c4       	movss  DWORD PTR [ebp-0x3c],xmm0
1002dcd5:	f3 0f 10 40 3c       	movss  xmm0,DWORD PTR [eax+0x3c]
1002dcda:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1002dcdf:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002dce5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002dcea:	83 c4 08             	add    esp,0x8
1002dced:	f3 0f 10 65 d8       	movss  xmm4,DWORD PTR [ebp-0x28]
1002dcf2:	f3 0f 10 5d cc       	movss  xmm3,DWORD PTR [ebp-0x34]
1002dcf7:	0f 28 cc             	movaps xmm1,xmm4
1002dcfa:	f3 0f 59 4d d4       	mulss  xmm1,DWORD PTR [ebp-0x2c]
1002dcff:	f3 0f 10 50 44       	movss  xmm2,DWORD PTR [eax+0x44]
1002dd04:	f3 0f 10 70 48       	movss  xmm6,DWORD PTR [eax+0x48]
1002dd09:	d9 5d d0             	fstp   DWORD PTR [ebp-0x30]
1002dd0c:	f3 0f 10 6d d0       	movss  xmm5,DWORD PTR [ebp-0x30]
1002dd11:	0f 28 c5             	movaps xmm0,xmm5
1002dd14:	f3 0f 59 40 40       	mulss  xmm0,DWORD PTR [eax+0x40]
1002dd19:	f3 0f 58 c8          	addss  xmm1,xmm0
1002dd1d:	0f 28 c3             	movaps xmm0,xmm3
1002dd20:	f3 0f 59 45 c8       	mulss  xmm0,DWORD PTR [ebp-0x38]
1002dd25:	f3 0f 58 c8          	addss  xmm1,xmm0
1002dd29:	0f 28 c4             	movaps xmm0,xmm4
1002dd2c:	f3 0f 59 45 c4       	mulss  xmm0,DWORD PTR [ebp-0x3c]
1002dd31:	f3 0f 11 4d a0       	movss  DWORD PTR [ebp-0x60],xmm1
1002dd36:	0f 28 cd             	movaps xmm1,xmm5
1002dd39:	f3 0f 59 ca          	mulss  xmm1,xmm2
1002dd3d:	f3 0f 59 ee          	mulss  xmm5,xmm6
1002dd41:	f3 0f 58 c8          	addss  xmm1,xmm0
1002dd45:	0f 28 c3             	movaps xmm0,xmm3
1002dd48:	f3 0f 59 45 f8       	mulss  xmm0,DWORD PTR [ebp-0x8]
1002dd4d:	f3 0f 59 5d fc       	mulss  xmm3,DWORD PTR [ebp-0x4]
1002dd52:	f3 0f 58 c8          	addss  xmm1,xmm0
1002dd56:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
1002dd5b:	f3 0f 59 c4          	mulss  xmm0,xmm4
1002dd5f:	f3 0f 11 4d a4       	movss  DWORD PTR [ebp-0x5c],xmm1
1002dd64:	f3 0f 58 c5          	addss  xmm0,xmm5
1002dd68:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002dd6b:	f3 0f 58 c3          	addss  xmm0,xmm3
1002dd6f:	6a 01                	push   0x1
1002dd71:	ff b7 8c 03 00 00    	push   DWORD PTR [edi+0x38c]
1002dd77:	51                   	push   ecx
1002dd78:	f3 0f 11 45 a8       	movss  DWORD PTR [ebp-0x58],xmm0
1002dd7d:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
1002dd82:	8d 45 a0             	lea    eax,[ebp-0x60]
1002dd85:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002dd8a:	50                   	push   eax
1002dd8b:	8d 45 b8             	lea    eax,[ebp-0x48]
1002dd8e:	50                   	push   eax
1002dd8f:	e8 dc f1 0e 00       	call   0x1011cf70
1002dd94:	83 c4 0c             	add    esp,0xc
1002dd97:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
1002dd9e:	41 
1002dd9f:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1002dda6:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002ddac:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
1002ddaf:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
1002ddb6:	41 
1002ddb7:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1002ddbe:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002ddc4:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1002ddc7:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
1002ddce:	41 
1002ddcf:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1002ddd6:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002dddc:	8b 8f 68 03 00 00    	mov    ecx,DWORD PTR [edi+0x368]
1002dde2:	8d 55 94             	lea    edx,[ebp-0x6c]
1002dde5:	83 c4 08             	add    esp,0x8
1002dde8:	d9 5d f4             	fstp   DWORD PTR [ebp-0xc]
1002ddeb:	8b 01                	mov    eax,DWORD PTR [ecx]
1002dded:	52                   	push   edx
1002ddee:	ff 90 00 01 00 00    	call   DWORD PTR [eax+0x100]
1002ddf4:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
1002ddf9:	f3 0f 10 50 04       	movss  xmm2,DWORD PTR [eax+0x4]
1002ddfe:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
1002de03:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1002de07:	f3 0f 58 55 fc       	addss  xmm2,DWORD PTR [ebp-0x4]
1002de0c:	f3 0f 58 4d f4       	addss  xmm1,DWORD PTR [ebp-0xc]
1002de11:	8d 85 44 ff ff ff    	lea    eax,[ebp-0xbc]
1002de17:	50                   	push   eax
1002de18:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002de1b:	f3 0f 11 45 dc       	movss  DWORD PTR [ebp-0x24],xmm0
1002de20:	f3 0f 11 55 e0       	movss  DWORD PTR [ebp-0x20],xmm2
1002de25:	f3 0f 11 4d e4       	movss  DWORD PTR [ebp-0x1c],xmm1
1002de2a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002de30:	8d 45 dc             	lea    eax,[ebp-0x24]
1002de33:	e9 88 03 00 00       	jmp    0x1002e1c0
1002de38:	8b 87 9c 03 00 00    	mov    eax,DWORD PTR [edi+0x39c]
1002de3e:	83 f8 01             	cmp    eax,0x1
1002de41:	75 46                	jne    0x1002de89
1002de43:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002de46:	6a 0a                	push   0xa
1002de48:	6a f6                	push   0xfffffff6
1002de4a:	8b b0 0c 02 00 00    	mov    esi,DWORD PTR [eax+0x20c]
1002de50:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002de56:	83 c4 08             	add    esp,0x8
1002de59:	83 c0 64             	add    eax,0x64
1002de5c:	50                   	push   eax
1002de5d:	6a 00                	push   0x0
1002de5f:	83 ec 08             	sub    esp,0x8
1002de62:	8d 45 e8             	lea    eax,[ebp-0x18]
1002de65:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1002de6c:	00 
1002de6d:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002de74:	68 f8 d0 1a 10       	push   0x101ad0f8
1002de79:	50                   	push   eax
1002de7a:	56                   	push   esi
1002de7b:	e8 30 a4 0e 00       	call   0x101182b0
1002de80:	8b 87 9c 03 00 00    	mov    eax,DWORD PTR [edi+0x39c]
1002de86:	83 c4 1c             	add    esp,0x1c
1002de89:	83 f8 02             	cmp    eax,0x2
1002de8c:	75 40                	jne    0x1002dece
1002de8e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002de91:	6a 0a                	push   0xa
1002de93:	6a f6                	push   0xfffffff6
1002de95:	8b b0 0c 02 00 00    	mov    esi,DWORD PTR [eax+0x20c]
1002de9b:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002dea1:	83 c4 08             	add    esp,0x8
1002dea4:	83 c0 64             	add    eax,0x64
1002dea7:	50                   	push   eax
1002dea8:	6a 00                	push   0x0
1002deaa:	83 ec 08             	sub    esp,0x8
1002dead:	8d 45 e8             	lea    eax,[ebp-0x18]
1002deb0:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1002deb7:	00 
1002deb8:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002debf:	68 18 d1 1a 10       	push   0x101ad118
1002dec4:	50                   	push   eax
1002dec5:	56                   	push   esi
1002dec6:	e8 e5 a3 0e 00       	call   0x101182b0
1002decb:	83 c4 1c             	add    esp,0x1c
1002dece:	8b 87 70 03 00 00    	mov    eax,DWORD PTR [edi+0x370]
1002ded4:	48                   	dec    eax
1002ded5:	c6 87 84 03 00 00 01 	mov    BYTE PTR [edi+0x384],0x1
1002dedc:	83 f8 03             	cmp    eax,0x3
1002dedf:	0f 87 ca 06 00 00    	ja     0x1002e5af
1002dee5:	ff 24 85 6c e7 02 10 	jmp    DWORD PTR [eax*4+0x1002e76c]
1002deec:	68 cc ce 1a 10       	push   0x101acecc
1002def1:	e9 80 06 00 00       	jmp    0x1002e576
1002def6:	68 5c cf 1a 10       	push   0x101acf5c
1002defb:	e9 76 06 00 00       	jmp    0x1002e576
1002df00:	8b 8f 68 03 00 00    	mov    ecx,DWORD PTR [edi+0x368]
1002df06:	8d 85 00 ff ff ff    	lea    eax,[ebp-0x100]
1002df0c:	50                   	push   eax
1002df0d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002df10:	8d 55 94             	lea    edx,[ebp-0x6c]
1002df13:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002df19:	8b 01                	mov    eax,DWORD PTR [ecx]
1002df1b:	6a 00                	push   0x0
1002df1d:	52                   	push   edx
1002df1e:	ff 90 00 01 00 00    	call   DWORD PTR [eax+0x100]
1002df24:	50                   	push   eax
1002df25:	8d 45 e8             	lea    eax,[ebp-0x18]
1002df28:	50                   	push   eax
1002df29:	e8 d2 c8 0e 00       	call   0x1011a800
1002df2e:	8b 8d 30 ff ff ff    	mov    ecx,DWORD PTR [ebp-0xd0]
1002df34:	83 c4 14             	add    esp,0x14
1002df37:	85 c9                	test   ecx,ecx
1002df39:	0f 84 70 06 00 00    	je     0x1002e5af
1002df3f:	8b 49 7c             	mov    ecx,DWORD PTR [ecx+0x7c]
1002df42:	85 c9                	test   ecx,ecx
1002df44:	0f 84 65 06 00 00    	je     0x1002e5af
1002df4a:	8b 01                	mov    eax,DWORD PTR [ecx]
1002df4c:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1002df52:	85 c0                	test   eax,eax
1002df54:	0f 84 55 06 00 00    	je     0x1002e5af
1002df5a:	83 bf 98 03 00 00 00 	cmp    DWORD PTR [edi+0x398],0x0
1002df61:	0f 8e 53 05 00 00    	jle    0x1002e4ba
1002df67:	83 ec 08             	sub    esp,0x8
1002df6a:	c7 44 24 04 00 00 c0 	mov    DWORD PTR [esp+0x4],0x3fc00000
1002df71:	3f 
1002df72:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1002df79:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002df7f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002df84:	83 c4 08             	add    esp,0x8
1002df87:	d8 00                	fadd   DWORD PTR [eax]
1002df89:	ff 8f 98 03 00 00    	dec    DWORD PTR [edi+0x398]
1002df8f:	8b 87 9c 03 00 00    	mov    eax,DWORD PTR [edi+0x39c]
1002df95:	d9 9f 80 03 00 00    	fstp   DWORD PTR [edi+0x380]
1002df9b:	83 f8 01             	cmp    eax,0x1
1002df9e:	0f 85 24 03 00 00    	jne    0x1002e2c8
1002dfa4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002dfa7:	83 c0 50             	add    eax,0x50
1002dfaa:	50                   	push   eax
1002dfab:	e8 70 b3 0e 00       	call   0x10119320
1002dfb0:	8b 07                	mov    eax,DWORD PTR [edi]
1002dfb2:	8d 4d ac             	lea    ecx,[ebp-0x54]
1002dfb5:	83 c4 04             	add    esp,0x4
1002dfb8:	51                   	push   ecx
1002dfb9:	8b cf                	mov    ecx,edi
1002dfbb:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
1002dfc1:	8b 07                	mov    eax,DWORD PTR [edi]
1002dfc3:	8d 4d ac             	lea    ecx,[ebp-0x54]
1002dfc6:	51                   	push   ecx
1002dfc7:	8d 4d 94             	lea    ecx,[ebp-0x6c]
1002dfca:	51                   	push   ecx
1002dfcb:	8b cf                	mov    ecx,edi
1002dfcd:	ff 90 24 02 00 00    	call   DWORD PTR [eax+0x224]
1002dfd3:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1002dfd9:	8b cf                	mov    ecx,edi
1002dfdb:	50                   	push   eax
1002dfdc:	8d 45 b8             	lea    eax,[ebp-0x48]
1002dfdf:	50                   	push   eax
1002dfe0:	6a 01                	push   0x1
1002dfe2:	e8 d9 07 fe ff       	call   0x1000e7c0
1002dfe7:	83 ec 08             	sub    esp,0x8
1002dfea:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x42200000
1002dff1:	42 
1002dff2:	c7 04 24 00 00 20 c2 	mov    DWORD PTR [esp],0xc2200000
1002dff9:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002dfff:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002e004:	d9 5d c4             	fstp   DWORD PTR [ebp-0x3c]
1002e007:	c7 44 24 04 00 00 48 	mov    DWORD PTR [esp+0x4],0x43480000
1002e00e:	43 
1002e00f:	c7 04 24 00 00 96 42 	mov    DWORD PTR [esp],0x42960000
1002e016:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1002e01b:	f3 0f 11 45 c8       	movss  DWORD PTR [ebp-0x38],xmm0
1002e020:	f3 0f 10 40 2c       	movss  xmm0,DWORD PTR [eax+0x2c]
1002e025:	f3 0f 11 45 d0       	movss  DWORD PTR [ebp-0x30],xmm0
1002e02a:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
1002e02f:	f3 0f 11 45 d8       	movss  DWORD PTR [ebp-0x28],xmm0
1002e034:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002e03a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002e03f:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1002e042:	c7 44 24 04 00 00 b4 	mov    DWORD PTR [esp+0x4],0x42b40000
1002e049:	42 
1002e04a:	c7 04 24 00 00 20 42 	mov    DWORD PTR [esp],0x42200000
1002e051:	f3 0f 10 40 34       	movss  xmm0,DWORD PTR [eax+0x34]
1002e056:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1002e05b:	f3 0f 10 40 38       	movss  xmm0,DWORD PTR [eax+0x38]
1002e060:	f3 0f 11 45 cc       	movss  DWORD PTR [ebp-0x34],xmm0
1002e065:	f3 0f 10 40 3c       	movss  xmm0,DWORD PTR [eax+0x3c]
1002e06a:	f3 0f 11 45 d4       	movss  DWORD PTR [ebp-0x2c],xmm0
1002e06f:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002e075:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002e07a:	83 c4 08             	add    esp,0x8
1002e07d:	f3 0f 10 6d fc       	movss  xmm5,DWORD PTR [ebp-0x4]
1002e082:	f3 0f 10 5d c4       	movss  xmm3,DWORD PTR [ebp-0x3c]
1002e087:	0f 28 cd             	movaps xmm1,xmm5
1002e08a:	f3 0f 59 4d f4       	mulss  xmm1,DWORD PTR [ebp-0xc]
1002e08f:	f3 0f 10 50 44       	movss  xmm2,DWORD PTR [eax+0x44]
1002e094:	f3 0f 10 60 48       	movss  xmm4,DWORD PTR [eax+0x48]
1002e099:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
1002e09c:	f3 0f 10 75 f8       	movss  xmm6,DWORD PTR [ebp-0x8]
1002e0a1:	0f 28 c6             	movaps xmm0,xmm6
1002e0a4:	f3 0f 59 40 40       	mulss  xmm0,DWORD PTR [eax+0x40]
1002e0a9:	f3 0f 58 c8          	addss  xmm1,xmm0
1002e0ad:	0f 28 c3             	movaps xmm0,xmm3
1002e0b0:	f3 0f 59 45 c8       	mulss  xmm0,DWORD PTR [ebp-0x38]
1002e0b5:	f3 0f 58 c8          	addss  xmm1,xmm0
1002e0b9:	0f 28 c6             	movaps xmm0,xmm6
1002e0bc:	f3 0f 59 c2          	mulss  xmm0,xmm2
1002e0c0:	f3 0f 59 f4          	mulss  xmm6,xmm4
1002e0c4:	f3 0f 11 4d dc       	movss  DWORD PTR [ebp-0x24],xmm1
1002e0c9:	0f 28 cd             	movaps xmm1,xmm5
1002e0cc:	f3 0f 59 4d cc       	mulss  xmm1,DWORD PTR [ebp-0x34]
1002e0d1:	f3 0f 59 6d d4       	mulss  xmm5,DWORD PTR [ebp-0x2c]
1002e0d6:	f3 0f 58 c8          	addss  xmm1,xmm0
1002e0da:	f3 0f 10 45 d0       	movss  xmm0,DWORD PTR [ebp-0x30]
1002e0df:	f3 0f 59 c3          	mulss  xmm0,xmm3
1002e0e3:	f3 0f 59 5d d8       	mulss  xmm3,DWORD PTR [ebp-0x28]
1002e0e8:	f3 0f 58 f5          	addss  xmm6,xmm5
1002e0ec:	f3 0f 58 c8          	addss  xmm1,xmm0
1002e0f0:	f3 0f 58 f3          	addss  xmm6,xmm3
1002e0f4:	f3 0f 11 4d e0       	movss  DWORD PTR [ebp-0x20],xmm1
1002e0f9:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002e0fc:	6a 01                	push   0x1
1002e0fe:	ff b7 8c 03 00 00    	push   DWORD PTR [edi+0x38c]
1002e104:	f3 0f 11 75 e4       	movss  DWORD PTR [ebp-0x1c],xmm6
1002e109:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
1002e10e:	8d 45 dc             	lea    eax,[ebp-0x24]
1002e111:	51                   	push   ecx
1002e112:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002e117:	50                   	push   eax
1002e118:	8d 45 b8             	lea    eax,[ebp-0x48]
1002e11b:	50                   	push   eax
1002e11c:	e8 4f ee 0e 00       	call   0x1011cf70
1002e121:	83 c4 0c             	add    esp,0xc
1002e124:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
1002e12b:	41 
1002e12c:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1002e133:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002e139:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
1002e13c:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
1002e143:	41 
1002e144:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1002e14b:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002e151:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1002e154:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
1002e15b:	41 
1002e15c:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1002e163:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002e169:	8b 8f 68 03 00 00    	mov    ecx,DWORD PTR [edi+0x368]
1002e16f:	8d 55 88             	lea    edx,[ebp-0x78]
1002e172:	83 c4 08             	add    esp,0x8
1002e175:	d9 5d f4             	fstp   DWORD PTR [ebp-0xc]
1002e178:	8b 01                	mov    eax,DWORD PTR [ecx]
1002e17a:	52                   	push   edx
1002e17b:	ff 90 00 01 00 00    	call   DWORD PTR [eax+0x100]
1002e181:	f3 0f 10 50 04       	movss  xmm2,DWORD PTR [eax+0x4]
1002e186:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
1002e18b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002e18f:	8d 85 44 ff ff ff    	lea    eax,[ebp-0xbc]
1002e195:	f3 0f 58 55 fc       	addss  xmm2,DWORD PTR [ebp-0x4]
1002e19a:	f3 0f 58 4d f4       	addss  xmm1,DWORD PTR [ebp-0xc]
1002e19f:	f3 0f 58 45 f8       	addss  xmm0,DWORD PTR [ebp-0x8]
1002e1a4:	50                   	push   eax
1002e1a5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002e1a8:	f3 0f 11 55 a4       	movss  DWORD PTR [ebp-0x5c],xmm2
1002e1ad:	f3 0f 11 4d a8       	movss  DWORD PTR [ebp-0x58],xmm1
1002e1b2:	f3 0f 11 45 a0       	movss  DWORD PTR [ebp-0x60],xmm0
1002e1b7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002e1bd:	8d 45 a0             	lea    eax,[ebp-0x60]
1002e1c0:	6a 00                	push   0x0
1002e1c2:	50                   	push   eax
1002e1c3:	8d 45 b8             	lea    eax,[ebp-0x48]
1002e1c6:	50                   	push   eax
1002e1c7:	e8 34 c6 0e 00       	call   0x1011a800
1002e1cc:	8b 85 74 ff ff ff    	mov    eax,DWORD PTR [ebp-0x8c]
1002e1d2:	83 c4 14             	add    esp,0x14
1002e1d5:	85 c0                	test   eax,eax
1002e1d7:	75 0e                	jne    0x1002e1e7
1002e1d9:	50                   	push   eax
1002e1da:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1002e1e0:	83 c4 04             	add    esp,0x4
1002e1e3:	85 c0                	test   eax,eax
1002e1e5:	74 33                	je     0x1002e21a
1002e1e7:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1002e1ea:	85 c9                	test   ecx,ecx
1002e1ec:	74 2c                	je     0x1002e21a
1002e1ee:	8b 01                	mov    eax,DWORD PTR [ecx]
1002e1f0:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1002e1f6:	85 c0                	test   eax,eax
1002e1f8:	74 20                	je     0x1002e21a
1002e1fa:	8b 8f 68 03 00 00    	mov    ecx,DWORD PTR [edi+0x368]
1002e200:	f3 0f 10 05 d4 67 22 	movss  xmm0,DWORD PTR ds:0x102267d4
1002e207:	10 
1002e208:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002e20b:	6a 02                	push   0x2
1002e20d:	8b 11                	mov    edx,DWORD PTR [ecx]
1002e20f:	51                   	push   ecx
1002e210:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002e215:	50                   	push   eax
1002e216:	50                   	push   eax
1002e217:	ff 52 64             	call   DWORD PTR [edx+0x64]
1002e21a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002e21d:	6a 0a                	push   0xa
1002e21f:	6a f6                	push   0xfffffff6
1002e221:	8b b0 0c 02 00 00    	mov    esi,DWORD PTR [eax+0x20c]
1002e227:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002e22d:	83 c4 08             	add    esp,0x8
1002e230:	83 c0 64             	add    eax,0x64
1002e233:	50                   	push   eax
1002e234:	6a 00                	push   0x0
1002e236:	83 ec 08             	sub    esp,0x8
1002e239:	8d 45 e8             	lea    eax,[ebp-0x18]
1002e23c:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1002e243:	00 
1002e244:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002e24b:	68 b8 d0 1a 10       	push   0x101ad0b8
1002e250:	50                   	push   eax
1002e251:	56                   	push   esi
1002e252:	e8 59 a0 0e 00       	call   0x101182b0
1002e257:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002e25a:	6a 00                	push   0x0
1002e25c:	83 c0 08             	add    eax,0x8
1002e25f:	50                   	push   eax
1002e260:	ff 35 5c 65 22 10    	push   DWORD PTR ds:0x1022655c
1002e266:	6a 05                	push   0x5
1002e268:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1002e26e:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
1002e273:	83 c4 28             	add    esp,0x28
1002e276:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002e27b:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1002e281:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [ebp-0x14]
1002e286:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002e28b:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1002e291:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
1002e296:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002e29b:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1002e2a1:	6a 0a                	push   0xa
1002e2a3:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1002e2a9:	6a 05                	push   0x5
1002e2ab:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1002e2b1:	6a 1e                	push   0x1e
1002e2b3:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1002e2b9:	83 c4 10             	add    esp,0x10
1002e2bc:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1002e2c2:	8b 87 9c 03 00 00    	mov    eax,DWORD PTR [edi+0x39c]
1002e2c8:	83 f8 02             	cmp    eax,0x2
1002e2cb:	0f 85 de 02 00 00    	jne    0x1002e5af
1002e2d1:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002e2d4:	83 c0 50             	add    eax,0x50
1002e2d7:	50                   	push   eax
1002e2d8:	e8 43 b0 0e 00       	call   0x10119320
1002e2dd:	8b 07                	mov    eax,DWORD PTR [edi]
1002e2df:	8d 4d ac             	lea    ecx,[ebp-0x54]
1002e2e2:	83 c4 04             	add    esp,0x4
1002e2e5:	51                   	push   ecx
1002e2e6:	8b cf                	mov    ecx,edi
1002e2e8:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
1002e2ee:	8b 07                	mov    eax,DWORD PTR [edi]
1002e2f0:	8d 4d ac             	lea    ecx,[ebp-0x54]
1002e2f3:	51                   	push   ecx
1002e2f4:	8d 4d 94             	lea    ecx,[ebp-0x6c]
1002e2f7:	51                   	push   ecx
1002e2f8:	8b cf                	mov    ecx,edi
1002e2fa:	ff 90 24 02 00 00    	call   DWORD PTR [eax+0x224]
1002e300:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1002e306:	8b cf                	mov    ecx,edi
1002e308:	50                   	push   eax
1002e309:	8d 45 b8             	lea    eax,[ebp-0x48]
1002e30c:	50                   	push   eax
1002e30d:	6a 01                	push   0x1
1002e30f:	e8 ac 04 fe ff       	call   0x1000e7c0
1002e314:	83 ec 08             	sub    esp,0x8
1002e317:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
1002e31e:	41 
1002e31f:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1002e326:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002e32c:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
1002e32f:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
1002e336:	41 
1002e337:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1002e33e:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002e344:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1002e347:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
1002e34e:	41 
1002e34f:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1002e356:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002e35c:	8b 8f 68 03 00 00    	mov    ecx,DWORD PTR [edi+0x368]
1002e362:	8d 55 88             	lea    edx,[ebp-0x78]
1002e365:	83 c4 08             	add    esp,0x8
1002e368:	d9 5d f4             	fstp   DWORD PTR [ebp-0xc]
1002e36b:	8b 01                	mov    eax,DWORD PTR [ecx]
1002e36d:	52                   	push   edx
1002e36e:	ff 90 00 01 00 00    	call   DWORD PTR [eax+0x100]
1002e374:	f3 0f 10 50 04       	movss  xmm2,DWORD PTR [eax+0x4]
1002e379:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
1002e37e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002e382:	8d 85 44 ff ff ff    	lea    eax,[ebp-0xbc]
1002e388:	f3 0f 58 45 f8       	addss  xmm0,DWORD PTR [ebp-0x8]
1002e38d:	f3 0f 58 55 fc       	addss  xmm2,DWORD PTR [ebp-0x4]
1002e392:	f3 0f 58 4d f4       	addss  xmm1,DWORD PTR [ebp-0xc]
1002e397:	50                   	push   eax
1002e398:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002e39b:	f3 0f 11 45 dc       	movss  DWORD PTR [ebp-0x24],xmm0
1002e3a0:	f3 0f 11 55 e0       	movss  DWORD PTR [ebp-0x20],xmm2
1002e3a5:	f3 0f 11 4d e4       	movss  DWORD PTR [ebp-0x1c],xmm1
1002e3aa:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002e3b0:	8d 45 dc             	lea    eax,[ebp-0x24]
1002e3b3:	6a 00                	push   0x0
1002e3b5:	50                   	push   eax
1002e3b6:	8d 45 b8             	lea    eax,[ebp-0x48]
1002e3b9:	50                   	push   eax
1002e3ba:	e8 41 c4 0e 00       	call   0x1011a800
1002e3bf:	8b 85 74 ff ff ff    	mov    eax,DWORD PTR [ebp-0x8c]
1002e3c5:	83 c4 14             	add    esp,0x14
1002e3c8:	85 c0                	test   eax,eax
1002e3ca:	75 0e                	jne    0x1002e3da
1002e3cc:	50                   	push   eax
1002e3cd:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1002e3d3:	83 c4 04             	add    esp,0x4
1002e3d6:	85 c0                	test   eax,eax
1002e3d8:	74 33                	je     0x1002e40d
1002e3da:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1002e3dd:	85 c9                	test   ecx,ecx
1002e3df:	74 2c                	je     0x1002e40d
1002e3e1:	8b 01                	mov    eax,DWORD PTR [ecx]
1002e3e3:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1002e3e9:	85 c0                	test   eax,eax
1002e3eb:	74 20                	je     0x1002e40d
1002e3ed:	8b 8f 68 03 00 00    	mov    ecx,DWORD PTR [edi+0x368]
1002e3f3:	f3 0f 10 05 d8 67 22 	movss  xmm0,DWORD PTR ds:0x102267d8
1002e3fa:	10 
1002e3fb:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002e3fe:	6a 02                	push   0x2
1002e400:	8b 11                	mov    edx,DWORD PTR [ecx]
1002e402:	51                   	push   ecx
1002e403:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002e408:	50                   	push   eax
1002e409:	50                   	push   eax
1002e40a:	ff 52 64             	call   DWORD PTR [edx+0x64]
1002e40d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002e410:	6a 0a                	push   0xa
1002e412:	6a f6                	push   0xfffffff6
1002e414:	8b b0 0c 02 00 00    	mov    esi,DWORD PTR [eax+0x20c]
1002e41a:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002e420:	83 c4 08             	add    esp,0x8
1002e423:	83 c0 64             	add    eax,0x64
1002e426:	50                   	push   eax
1002e427:	6a 00                	push   0x0
1002e429:	83 ec 08             	sub    esp,0x8
1002e42c:	8d 45 e8             	lea    eax,[ebp-0x18]
1002e42f:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1002e436:	00 
1002e437:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002e43e:	68 d4 d0 1a 10       	push   0x101ad0d4
1002e443:	50                   	push   eax
1002e444:	56                   	push   esi
1002e445:	e8 66 9e 0e 00       	call   0x101182b0
1002e44a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002e44d:	6a 00                	push   0x0
1002e44f:	83 c0 08             	add    eax,0x8
1002e452:	50                   	push   eax
1002e453:	ff 35 5c 65 22 10    	push   DWORD PTR ds:0x1022655c
1002e459:	6a 05                	push   0x5
1002e45b:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1002e461:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
1002e466:	83 c4 28             	add    esp,0x28
1002e469:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002e46e:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1002e474:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [ebp-0x14]
1002e479:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002e47e:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1002e484:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
1002e489:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002e48e:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1002e494:	6a 0a                	push   0xa
1002e496:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1002e49c:	6a 05                	push   0x5
1002e49e:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1002e4a4:	6a 1e                	push   0x1e
1002e4a6:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1002e4ac:	83 c4 10             	add    esp,0x10
1002e4af:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1002e4b5:	e9 f5 00 00 00       	jmp    0x1002e5af
1002e4ba:	8b 87 9c 03 00 00    	mov    eax,DWORD PTR [edi+0x39c]
1002e4c0:	83 f8 01             	cmp    eax,0x1
1002e4c3:	75 46                	jne    0x1002e50b
1002e4c5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002e4c8:	6a 0a                	push   0xa
1002e4ca:	6a f6                	push   0xfffffff6
1002e4cc:	8b b0 0c 02 00 00    	mov    esi,DWORD PTR [eax+0x20c]
1002e4d2:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002e4d8:	83 c4 08             	add    esp,0x8
1002e4db:	83 c0 64             	add    eax,0x64
1002e4de:	50                   	push   eax
1002e4df:	6a 00                	push   0x0
1002e4e1:	83 ec 08             	sub    esp,0x8
1002e4e4:	8d 45 e8             	lea    eax,[ebp-0x18]
1002e4e7:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1002e4ee:	00 
1002e4ef:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002e4f6:	68 f8 d0 1a 10       	push   0x101ad0f8
1002e4fb:	50                   	push   eax
1002e4fc:	56                   	push   esi
1002e4fd:	e8 ae 9d 0e 00       	call   0x101182b0
1002e502:	8b 87 9c 03 00 00    	mov    eax,DWORD PTR [edi+0x39c]
1002e508:	83 c4 1c             	add    esp,0x1c
1002e50b:	83 f8 02             	cmp    eax,0x2
1002e50e:	75 40                	jne    0x1002e550
1002e510:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002e513:	6a 0a                	push   0xa
1002e515:	6a f6                	push   0xfffffff6
1002e517:	8b b0 0c 02 00 00    	mov    esi,DWORD PTR [eax+0x20c]
1002e51d:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002e523:	83 c4 08             	add    esp,0x8
1002e526:	83 c0 64             	add    eax,0x64
1002e529:	50                   	push   eax
1002e52a:	6a 00                	push   0x0
1002e52c:	83 ec 08             	sub    esp,0x8
1002e52f:	8d 45 e8             	lea    eax,[ebp-0x18]
1002e532:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1002e539:	00 
1002e53a:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002e541:	68 18 d1 1a 10       	push   0x101ad118
1002e546:	50                   	push   eax
1002e547:	56                   	push   esi
1002e548:	e8 63 9d 0e 00       	call   0x101182b0
1002e54d:	83 c4 1c             	add    esp,0x1c
1002e550:	8b 87 70 03 00 00    	mov    eax,DWORD PTR [edi+0x370]
1002e556:	48                   	dec    eax
1002e557:	c6 87 84 03 00 00 01 	mov    BYTE PTR [edi+0x384],0x1
1002e55e:	83 f8 03             	cmp    eax,0x3
1002e561:	77 4c                	ja     0x1002e5af
1002e563:	ff 24 85 7c e7 02 10 	jmp    DWORD PTR [eax*4+0x1002e77c]
1002e56a:	68 0c cf 1a 10       	push   0x101acf0c
1002e56f:	eb 05                	jmp    0x1002e576
1002e571:	68 ac cf 1a 10       	push   0x101acfac
1002e576:	8b cf                	mov    ecx,edi
1002e578:	e8 43 03 00 00       	call   0x1002e8c0
1002e57d:	83 ec 08             	sub    esp,0x8
1002e580:	c7 87 a0 03 00 00 00 	mov    DWORD PTR [edi+0x3a0],0x0
1002e587:	00 00 00 
1002e58a:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x40200000
1002e591:	40 
1002e592:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002e599:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002e59f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002e5a4:	83 c4 08             	add    esp,0x8
1002e5a7:	d8 00                	fadd   DWORD PTR [eax]
1002e5a9:	d9 9f 7c 03 00 00    	fstp   DWORD PTR [edi+0x37c]
1002e5af:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002e5b4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002e5b8:	0f 2f 87 78 03 00 00 	comiss xmm0,DWORD PTR [edi+0x378]
1002e5bf:	0f 86 84 00 00 00    	jbe    0x1002e649
1002e5c5:	8b 87 70 03 00 00    	mov    eax,DWORD PTR [edi+0x370]
1002e5cb:	48                   	dec    eax
1002e5cc:	83 f8 03             	cmp    eax,0x3
1002e5cf:	77 78                	ja     0x1002e649
1002e5d1:	ff 24 85 8c e7 02 10 	jmp    DWORD PTR [eax*4+0x1002e78c]
1002e5d8:	68 c0 ce 1a 10       	push   0x101acec0
1002e5dd:	8b cf                	mov    ecx,edi
1002e5df:	e8 6c e9 ff ff       	call   0x1002cf50
1002e5e4:	39 87 14 02 00 00    	cmp    DWORD PTR [edi+0x214],eax
1002e5ea:	74 5d                	je     0x1002e649
1002e5ec:	68 c0 ce 1a 10       	push   0x101acec0
1002e5f1:	eb 4f                	jmp    0x1002e642
1002e5f3:	68 00 cf 1a 10       	push   0x101acf00
1002e5f8:	8b cf                	mov    ecx,edi
1002e5fa:	e8 51 e9 ff ff       	call   0x1002cf50
1002e5ff:	39 87 14 02 00 00    	cmp    DWORD PTR [edi+0x214],eax
1002e605:	74 42                	je     0x1002e649
1002e607:	68 00 cf 1a 10       	push   0x101acf00
1002e60c:	eb 34                	jmp    0x1002e642
1002e60e:	68 50 cf 1a 10       	push   0x101acf50
1002e613:	8b cf                	mov    ecx,edi
1002e615:	e8 36 e9 ff ff       	call   0x1002cf50
1002e61a:	39 87 14 02 00 00    	cmp    DWORD PTR [edi+0x214],eax
1002e620:	74 27                	je     0x1002e649
1002e622:	68 50 cf 1a 10       	push   0x101acf50
1002e627:	eb 19                	jmp    0x1002e642
1002e629:	68 a0 cf 1a 10       	push   0x101acfa0
1002e62e:	8b cf                	mov    ecx,edi
1002e630:	e8 1b e9 ff ff       	call   0x1002cf50
1002e635:	39 87 14 02 00 00    	cmp    DWORD PTR [edi+0x214],eax
1002e63b:	74 0c                	je     0x1002e649
1002e63d:	68 a0 cf 1a 10       	push   0x101acfa0
1002e642:	8b cf                	mov    ecx,edi
1002e644:	e8 77 02 00 00       	call   0x1002e8c0
1002e649:	83 bf 68 03 00 00 00 	cmp    DWORD PTR [edi+0x368],0x0
1002e650:	75 45                	jne    0x1002e697
1002e652:	68 30 21 1a 10       	push   0x101a2130
1002e657:	6a 00                	push   0x0
1002e659:	e8 02 9e 0e 00       	call   0x10118460
1002e65e:	8b f0                	mov    esi,eax
1002e660:	83 c4 08             	add    esp,0x8
1002e663:	85 f6                	test   esi,esi
1002e665:	74 23                	je     0x1002e68a
1002e667:	8b 16                	mov    edx,DWORD PTR [esi]
1002e669:	8b ce                	mov    ecx,esi
1002e66b:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
1002e671:	85 c0                	test   eax,eax
1002e673:	74 15                	je     0x1002e68a
1002e675:	ff 76 04             	push   DWORD PTR [esi+0x4]
1002e678:	e8 63 3f fe ff       	call   0x100125e0
1002e67d:	83 c4 04             	add    esp,0x4
1002e680:	85 c0                	test   eax,eax
1002e682:	74 06                	je     0x1002e68a
1002e684:	89 87 68 03 00 00    	mov    DWORD PTR [edi+0x368],eax
1002e68a:	83 bf 68 03 00 00 00 	cmp    DWORD PTR [edi+0x368],0x0
1002e691:	0f 84 c0 00 00 00    	je     0x1002e757
1002e697:	80 3d 77 64 22 10 00 	cmp    BYTE PTR ds:0x10226477,0x0
1002e69e:	0f 85 a0 00 00 00    	jne    0x1002e744
1002e6a4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002e6a7:	83 c0 50             	add    eax,0x50
1002e6aa:	50                   	push   eax
1002e6ab:	e8 70 ac 0e 00       	call   0x10119320
1002e6b0:	8b 87 68 03 00 00    	mov    eax,DWORD PTR [edi+0x368]
1002e6b6:	83 ec 08             	sub    esp,0x8
1002e6b9:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
1002e6bc:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1002e6bf:	8b c4                	mov    eax,esp
1002e6c1:	f3 0f 10 51 08       	movss  xmm2,DWORD PTR [ecx+0x8]
1002e6c6:	f3 0f 10 49 0c       	movss  xmm1,DWORD PTR [ecx+0xc]
1002e6cb:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
1002e6d0:	8b cf                	mov    ecx,edi
1002e6d2:	f3 0f 5c 52 08       	subss  xmm2,DWORD PTR [edx+0x8]
1002e6d7:	f3 0f 5c 4a 0c       	subss  xmm1,DWORD PTR [edx+0xc]
1002e6dc:	f3 0f 5c 42 10       	subss  xmm0,DWORD PTR [edx+0x10]
1002e6e1:	f3 0f 11 10          	movss  DWORD PTR [eax],xmm2
1002e6e5:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
1002e6ea:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1002e6ef:	e8 6c 40 09 00       	call   0x100c2760
1002e6f4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002e6f7:	f3 0f 10 15 cc 13 1a 	movss  xmm2,DWORD PTR ds:0x101a13cc
1002e6fe:	10 
1002e6ff:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1002e702:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
1002e707:	f3 0f 5c 48 54       	subss  xmm1,DWORD PTR [eax+0x54]
1002e70c:	0f 2f 0d c4 13 1a 10 	comiss xmm1,DWORD PTR ds:0x101a13c4
1002e713:	76 04                	jbe    0x1002e719
1002e715:	f3 0f 5c ca          	subss  xmm1,xmm2
1002e719:	f3 0f 10 05 d4 13 1a 	movss  xmm0,DWORD PTR ds:0x101a13d4
1002e720:	10 
1002e721:	0f 2f c1             	comiss xmm0,xmm1
1002e724:	76 04                	jbe    0x1002e72a
1002e726:	f3 0f 58 ca          	addss  xmm1,xmm2
1002e72a:	51                   	push   ecx
1002e72b:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
1002e730:	8b cf                	mov    ecx,edi
1002e732:	6a 00                	push   0x0
1002e734:	e8 37 04 fe ff       	call   0x1000eb70
1002e739:	80 3d 77 64 22 10 00 	cmp    BYTE PTR ds:0x10226477,0x0
1002e740:	dd d8                	fstp   st(0)
1002e742:	74 13                	je     0x1002e757
1002e744:	51                   	push   ecx
1002e745:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1002e74c:	8b cf                	mov    ecx,edi
1002e74e:	6a 00                	push   0x0
1002e750:	e8 1b 04 fe ff       	call   0x1000eb70
1002e755:	dd d8                	fstp   st(0)
1002e757:	8b 07                	mov    eax,DWORD PTR [edi]
1002e759:	51                   	push   ecx
1002e75a:	8b cf                	mov    ecx,edi
1002e75c:	c7 04 24 cd cc 4c 3d 	mov    DWORD PTR [esp],0x3d4ccccd
1002e763:	ff 50 08             	call   DWORD PTR [eax+0x8]
1002e766:	5f                   	pop    edi
1002e767:	5e                   	pop    esi
1002e768:	8b e5                	mov    esp,ebp
1002e76a:	5d                   	pop    ebp
1002e76b:	c3                   	ret
