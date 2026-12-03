
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10023900 <.text+0x22900>:
10023900:	55                   	push   ebp
10023901:	8b ec                	mov    ebp,esp
10023903:	83 e4 f8             	and    esp,0xfffffff8
10023906:	83 ec 30             	sub    esp,0x30
10023909:	56                   	push   esi
1002390a:	8b f1                	mov    esi,ecx
1002390c:	57                   	push   edi
1002390d:	80 be f8 01 00 00 00 	cmp    BYTE PTR [esi+0x1f8],0x0
10023914:	0f 84 97 02 00 00    	je     0x10023bb1
1002391a:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10023920:	85 c9                	test   ecx,ecx
10023922:	0f 84 89 02 00 00    	je     0x10023bb1
10023928:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1002392b:	8b 81 b4 22 00 00    	mov    eax,DWORD PTR [ecx+0x22b4]
10023931:	0b 81 b0 22 00 00    	or     eax,DWORD PTR [ecx+0x22b0]
10023937:	0b 82 84 01 00 00    	or     eax,DWORD PTR [edx+0x184]
1002393d:	a8 01                	test   al,0x1
1002393f:	0f 85 17 01 00 00    	jne    0x10023a5c
10023945:	8b 06                	mov    eax,DWORD PTR [esi]
10023947:	8b ce                	mov    ecx,esi
10023949:	6a 00                	push   0x0
1002394b:	6a 01                	push   0x1
1002394d:	6a 01                	push   0x1
1002394f:	c6 86 f8 01 00 00 00 	mov    BYTE PTR [esi+0x1f8],0x0
10023956:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1002395c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023961:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10023965:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1002396b:	0f 5a c0             	cvtps2pd xmm0,xmm0
1002396e:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
10023975:	10 
10023976:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1002397a:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10023981:	00 
10023982:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10023989:	00 
1002398a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002398d:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10023993:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023996:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002399c:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100239a2:	83 c4 04             	add    esp,0x4
100239a5:	50                   	push   eax
100239a6:	e8 e5 b9 fe ff       	call   0x1000f390
100239ab:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100239b0:	d8 00                	fadd   DWORD PTR [eax]
100239b2:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100239b8:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
100239be:	83 a0 d0 05 00 00 ef 	and    DWORD PTR [eax+0x5d0],0xffffffef
100239c5:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100239cb:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100239ce:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100239d4:	6a 00                	push   0x0
100239d6:	ff 35 60 66 22 10    	push   DWORD PTR ds:0x10226660
100239dc:	6a 08                	push   0x8
100239de:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100239e4:	6a 00                	push   0x0
100239e6:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100239ec:	83 c4 1c             	add    esp,0x1c
100239ef:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100239f5:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100239fb:	6a 64                	push   0x64
100239fd:	6a 20                	push   0x20
100239ff:	83 ec 08             	sub    esp,0x8
10023a02:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10023a05:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10023a0c:	00 
10023a0d:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10023a14:	68 20 ac 1a 10       	push   0x101aac20
10023a19:	6a 01                	push   0x1
10023a1b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10023a21:	e8 ca 8f 0d 00       	call   0x100fc9f0
10023a26:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023a29:	83 c4 1c             	add    esp,0x1c
10023a2c:	6a 64                	push   0x64
10023a2e:	6a 00                	push   0x0
10023a30:	83 ec 08             	sub    esp,0x8
10023a33:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10023a3a:	3f 
10023a3b:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10023a42:	68 48 ac 1a 10       	push   0x101aac48
10023a47:	6a 00                	push   0x0
10023a49:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10023a4f:	e8 9c 8f 0d 00       	call   0x100fc9f0
10023a54:	83 c4 1c             	add    esp,0x1c
10023a57:	e9 55 01 00 00       	jmp    0x10023bb1
10023a5c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023a61:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10023a64:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10023a68:	0f 2f 81 58 02 00 00 	comiss xmm0,DWORD PTR [ecx+0x258]
10023a6f:	76 4a                	jbe    0x10023abb
10023a71:	6a 64                	push   0x64
10023a73:	6a 00                	push   0x0
10023a75:	83 ec 08             	sub    esp,0x8
10023a78:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10023a7f:	3f 
10023a80:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10023a87:	68 20 ac 1a 10       	push   0x101aac20
10023a8c:	6a 01                	push   0x1
10023a8e:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
10023a94:	e8 57 8f 0d 00       	call   0x100fc9f0
10023a99:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023a9e:	83 c4 1c             	add    esp,0x1c
10023aa1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10023aa5:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
10023aac:	10 
10023aad:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023ab0:	f3 0f 11 80 58 02 00 	movss  DWORD PTR [eax+0x258],xmm0
10023ab7:	00 
10023ab8:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10023abb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023ac0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10023ac4:	0f 2f 81 5c 02 00 00 	comiss xmm0,DWORD PTR [ecx+0x25c]
10023acb:	0f 86 e0 00 00 00    	jbe    0x10023bb1
10023ad1:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10023ad7:	8d 54 24 20          	lea    edx,[esp+0x20]
10023adb:	52                   	push   edx
10023adc:	8b 01                	mov    eax,DWORD PTR [ecx]
10023ade:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
10023ae4:	51                   	push   ecx
10023ae5:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10023aeb:	8d 44 24 18          	lea    eax,[esp+0x18]
10023aef:	c7 04 24 b6 7e b2 3d 	mov    DWORD PTR [esp],0x3db27eb6
10023af6:	50                   	push   eax
10023af7:	e8 a4 c3 0b 00       	call   0x100dfea0
10023afc:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10023b02:	ff b0 88 22 00 00    	push   DWORD PTR [eax+0x2288]
10023b08:	ff 70 04             	push   DWORD PTR [eax+0x4]
10023b0b:	6a 05                	push   0x5
10023b0d:	6a 00                	push   0x0
10023b0f:	6a 32                	push   0x32
10023b11:	83 ec 10             	sub    esp,0x10
10023b14:	8b c4                	mov    eax,esp
10023b16:	c7 44 24 0c 00 00 c8 	mov    DWORD PTR [esp+0xc],0x43c80000
10023b1d:	43 
10023b1e:	83 ec 0c             	sub    esp,0xc
10023b21:	c7 00 e3 aa 32 3d    	mov    DWORD PTR [eax],0x3d32aae3
10023b27:	c7 40 04 e3 aa 32 3d 	mov    DWORD PTR [eax+0x4],0x3d32aae3
10023b2e:	c7 40 08 e3 aa 32 3d 	mov    DWORD PTR [eax+0x8],0x3d32aae3
10023b35:	8b c4                	mov    eax,esp
10023b37:	f3 0f 10 44 24 44    	movss  xmm0,DWORD PTR [esp+0x44]
10023b3d:	83 ec 0c             	sub    esp,0xc
10023b40:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10023b44:	f3 0f 10 44 24 54    	movss  xmm0,DWORD PTR [esp+0x54]
10023b4a:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10023b4f:	f3 0f 10 44 24 58    	movss  xmm0,DWORD PTR [esp+0x58]
10023b55:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10023b5a:	8b c4                	mov    eax,esp
10023b5c:	f3 0f 10 44 24 5c    	movss  xmm0,DWORD PTR [esp+0x5c]
10023b62:	6a 06                	push   0x6
10023b64:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10023b68:	f3 0f 10 44 24 64    	movss  xmm0,DWORD PTR [esp+0x64]
10023b6e:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10023b73:	f3 0f 10 44 24 68    	movss  xmm0,DWORD PTR [esp+0x68]
10023b79:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10023b7e:	8d 44 24 6c          	lea    eax,[esp+0x6c]
10023b82:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10023b88:	50                   	push   eax
10023b89:	e8 12 51 06 00       	call   0x10088ca0
10023b8e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023b93:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10023b97:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023b9a:	0f 5a c0             	cvtps2pd xmm0,xmm0
10023b9d:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
10023ba4:	10 
10023ba5:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10023ba9:	f3 0f 11 80 5c 02 00 	movss  DWORD PTR [eax+0x25c],xmm0
10023bb0:	00 
10023bb1:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
10023bb7:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10023bba:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
10023bbf:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
10023bc4:	f3 0f 59 c0          	mulss  xmm0,xmm0
10023bc8:	f3 0f 59 c9          	mulss  xmm1,xmm1
10023bcc:	f3 0f 58 c1          	addss  xmm0,xmm1
10023bd0:	0f 57 c9             	xorps  xmm1,xmm1
10023bd3:	0f 5a c0             	cvtps2pd xmm0,xmm0
10023bd6:	66 0f 2e c8          	ucomisd xmm1,xmm0
10023bda:	77 06                	ja     0x10023be2
10023bdc:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10023be0:	eb 05                	jmp    0x10023be7
10023be2:	e8 a9 82 14 00       	call   0x1016be90
10023be7:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
10023bee:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10023bf2:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
10023bf8:	0f 85 c6 04 00 00    	jne    0x100240c4
10023bfe:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10023c05:	0f 85 b9 04 00 00    	jne    0x100240c4
10023c0b:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
10023c12:	0f 84 ac 04 00 00    	je     0x100240c4
10023c18:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023c1d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10023c21:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
10023c28:	0f 86 96 04 00 00    	jbe    0x100240c4
10023c2e:	8b cf                	mov    ecx,edi
10023c30:	e8 6b 21 0d 00       	call   0x100f5da0
10023c35:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
10023c3b:	85 c0                	test   eax,eax
10023c3d:	0f 84 1b 01 00 00    	je     0x10023d5e
10023c43:	85 c9                	test   ecx,ecx
10023c45:	0f 85 8b 01 00 00    	jne    0x10023dd6
10023c4b:	8b 06                	mov    eax,DWORD PTR [esi]
10023c4d:	51                   	push   ecx
10023c4e:	6a 01                	push   0x1
10023c50:	6a 04                	push   0x4
10023c52:	8b ce                	mov    ecx,esi
10023c54:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
10023c5b:	00 00 00 
10023c5e:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10023c64:	80 be f8 01 00 00 00 	cmp    BYTE PTR [esi+0x1f8],0x0
10023c6b:	0f 84 82 00 00 00    	je     0x10023cf3
10023c71:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023c76:	68 20 ac 1a 10       	push   0x101aac20
10023c7b:	6a 01                	push   0x1
10023c7d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10023c81:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023c84:	0f 5a c0             	cvtps2pd xmm0,xmm0
10023c87:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
10023c8e:	10 
10023c8f:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10023c93:	f3 0f 11 80 5c 02 00 	movss  DWORD PTR [eax+0x25c],xmm0
10023c9a:	00 
10023c9b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10023ca1:	c6 86 f8 01 00 00 00 	mov    BYTE PTR [esi+0x1f8],0x0
10023ca8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10023cab:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10023cb1:	e8 da ac ff ff       	call   0x1001e990
10023cb6:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10023cbc:	83 a0 d0 05 00 00 ef 	and    DWORD PTR [eax+0x5d0],0xffffffef
10023cc3:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10023cc9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10023ccc:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10023cd2:	6a 00                	push   0x0
10023cd4:	ff 35 60 66 22 10    	push   DWORD PTR ds:0x10226660
10023cda:	6a 08                	push   0x8
10023cdc:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10023ce2:	6a 00                	push   0x0
10023ce4:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10023cea:	83 c4 20             	add    esp,0x20
10023ced:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10023cf3:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10023cf9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10023cfc:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10023d02:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023d05:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10023d0b:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10023d11:	83 c4 04             	add    esp,0x4
10023d14:	50                   	push   eax
10023d15:	e8 76 b6 fe ff       	call   0x1000f390
10023d1a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023d1f:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
10023d23:	f3 0f 10 54 24 14    	movss  xmm2,DWORD PTR [esp+0x14]
10023d29:	0f 5a ca             	cvtps2pd xmm1,xmm2
10023d2c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10023d30:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
10023d37:	10 
10023d38:	0f 5a c0             	cvtps2pd xmm0,xmm0
10023d3b:	f2 0f 58 c8          	addsd  xmm1,xmm0
10023d3f:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
10023d43:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10023d4a:	00 
10023d4b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023d50:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
10023d54:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
10023d5b:	00 
10023d5c:	eb 75                	jmp    0x10023dd3
10023d5e:	83 f9 05             	cmp    ecx,0x5
10023d61:	75 73                	jne    0x10023dd6
10023d63:	8b 06                	mov    eax,DWORD PTR [esi]
10023d65:	8b ce                	mov    ecx,esi
10023d67:	6a 00                	push   0x0
10023d69:	6a 01                	push   0x1
10023d6b:	6a 06                	push   0x6
10023d6d:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10023d73:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10023d79:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10023d7c:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10023d82:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023d85:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10023d8b:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10023d91:	83 c4 04             	add    esp,0x4
10023d94:	50                   	push   eax
10023d95:	e8 f6 b5 fe ff       	call   0x1000f390
10023d9a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023d9f:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
10023da3:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
10023da9:	0f 28 c1             	movaps xmm0,xmm1
10023dac:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10023db0:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10023db7:	00 
10023db8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023dbd:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
10023dc1:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
10023dc8:	00 00 00 
10023dcb:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
10023dd2:	00 
10023dd3:	83 c4 08             	add    esp,0x8
10023dd6:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
10023ddc:	0f 57 c0             	xorps  xmm0,xmm0
10023ddf:	0f 2f c8             	comiss xmm1,xmm0
10023de2:	0f 86 3c 01 00 00    	jbe    0x10023f24
10023de8:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10023dee:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10023df1:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
10023df8:	00 04 00 
10023dfb:	0f 84 23 01 00 00    	je     0x10023f24
10023e01:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10023e07:	83 f8 05             	cmp    eax,0x5
10023e0a:	0f 84 14 01 00 00    	je     0x10023f24
10023e10:	83 f8 01             	cmp    eax,0x1
10023e13:	0f 84 0b 01 00 00    	je     0x10023f24
10023e19:	8b 06                	mov    eax,DWORD PTR [esi]
10023e1b:	8b ce                	mov    ecx,esi
10023e1d:	6a 00                	push   0x0
10023e1f:	6a 01                	push   0x1
10023e21:	6a 04                	push   0x4
10023e23:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
10023e2a:	00 00 00 
10023e2d:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10023e33:	80 be f8 01 00 00 00 	cmp    BYTE PTR [esi+0x1f8],0x0
10023e3a:	0f 84 82 00 00 00    	je     0x10023ec2
10023e40:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023e45:	68 20 ac 1a 10       	push   0x101aac20
10023e4a:	6a 01                	push   0x1
10023e4c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10023e50:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023e53:	0f 5a c0             	cvtps2pd xmm0,xmm0
10023e56:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
10023e5d:	10 
10023e5e:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10023e62:	f3 0f 11 80 5c 02 00 	movss  DWORD PTR [eax+0x25c],xmm0
10023e69:	00 
10023e6a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10023e70:	c6 86 f8 01 00 00 00 	mov    BYTE PTR [esi+0x1f8],0x0
10023e77:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10023e7a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10023e80:	e8 0b ab ff ff       	call   0x1001e990
10023e85:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10023e8b:	83 a0 d0 05 00 00 ef 	and    DWORD PTR [eax+0x5d0],0xffffffef
10023e92:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10023e98:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10023e9b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10023ea1:	6a 00                	push   0x0
10023ea3:	ff 35 60 66 22 10    	push   DWORD PTR ds:0x10226660
10023ea9:	6a 08                	push   0x8
10023eab:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10023eb1:	6a 00                	push   0x0
10023eb3:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10023eb9:	83 c4 20             	add    esp,0x20
10023ebc:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10023ec2:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10023ec8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10023ecb:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10023ed1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023ed4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10023eda:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10023ee0:	83 c4 04             	add    esp,0x4
10023ee3:	50                   	push   eax
10023ee4:	e8 a7 b4 fe ff       	call   0x1000f390
10023ee9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023eee:	83 c4 08             	add    esp,0x8
10023ef1:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10023ef5:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
10023efb:	0f 28 c1             	movaps xmm0,xmm1
10023efe:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10023f02:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10023f09:	00 
10023f0a:	0f 57 c0             	xorps  xmm0,xmm0
10023f0d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023f12:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
10023f16:	f3 0f 11 8e 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm1
10023f1d:	00 
10023f1e:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
10023f24:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10023f2a:	8b f9                	mov    edi,ecx
10023f2c:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
10023f2f:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
10023f36:	00 04 00 
10023f39:	0f 84 cf 00 00 00    	je     0x1002400e
10023f3f:	0f 2f c8             	comiss xmm1,xmm0
10023f42:	0f 86 c6 00 00 00    	jbe    0x1002400e
10023f48:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10023f4e:	83 f8 05             	cmp    eax,0x5
10023f51:	0f 84 b7 00 00 00    	je     0x1002400e
10023f57:	83 f8 01             	cmp    eax,0x1
10023f5a:	0f 85 ae 00 00 00    	jne    0x1002400e
10023f60:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023f65:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10023f69:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
10023f70:	0f 86 98 00 00 00    	jbe    0x1002400e
10023f76:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
10023f7b:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
10023f80:	f3 0f 59 c0          	mulss  xmm0,xmm0
10023f84:	f3 0f 59 c9          	mulss  xmm1,xmm1
10023f88:	f3 0f 58 c1          	addss  xmm0,xmm1
10023f8c:	0f 57 c9             	xorps  xmm1,xmm1
10023f8f:	0f 5a c0             	cvtps2pd xmm0,xmm0
10023f92:	66 0f 2e c8          	ucomisd xmm1,xmm0
10023f96:	77 06                	ja     0x10023f9e
10023f98:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
10023f9c:	eb 05                	jmp    0x10023fa3
10023f9e:	e8 ed 7e 14 00       	call   0x1016be90
10023fa3:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
10023fa7:	0f 57 c9             	xorps  xmm1,xmm1
10023faa:	0f 2e c1             	ucomiss xmm0,xmm1
10023fad:	9f                   	lahf
10023fae:	f6 c4 44             	test   ah,0x44
10023fb1:	7b 5e                	jnp    0x10024011
10023fb3:	8b 06                	mov    eax,DWORD PTR [esi]
10023fb5:	8b ce                	mov    ecx,esi
10023fb7:	6a 00                	push   0x0
10023fb9:	6a 01                	push   0x1
10023fbb:	6a 05                	push   0x5
10023fbd:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10023fc3:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10023fc9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10023fcc:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10023fd2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023fd5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10023fdb:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10023fe1:	83 c4 04             	add    esp,0x4
10023fe4:	50                   	push   eax
10023fe5:	e8 a6 b3 fe ff       	call   0x1000f390
10023fea:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10023fef:	83 c4 08             	add    esp,0x8
10023ff2:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
10023ff8:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10023ffc:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
10024002:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10024006:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1002400d:	00 
1002400e:	0f 57 c9             	xorps  xmm1,xmm1
10024011:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10024014:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1002401b:	00 04 00 
1002401e:	74 0b                	je     0x1002402b
10024020:	0f 2f 4c 24 10       	comiss xmm1,DWORD PTR [esp+0x10]
10024025:	0f 82 99 00 00 00    	jb     0x100240c4
1002402b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10024030:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10024034:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1002403b:	0f 86 83 00 00 00    	jbe    0x100240c4
10024041:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
10024047:	83 f8 05             	cmp    eax,0x5
1002404a:	74 78                	je     0x100240c4
1002404c:	83 f8 01             	cmp    eax,0x1
1002404f:	75 73                	jne    0x100240c4
10024051:	8b 06                	mov    eax,DWORD PTR [esi]
10024053:	8b ce                	mov    ecx,esi
10024055:	6a 00                	push   0x0
10024057:	6a 01                	push   0x1
10024059:	6a 06                	push   0x6
1002405b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10024061:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10024067:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002406a:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10024070:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10024073:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10024079:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1002407f:	83 c4 04             	add    esp,0x4
10024082:	50                   	push   eax
10024083:	e8 08 b3 fe ff       	call   0x1000f390
10024088:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002408d:	83 c4 08             	add    esp,0x8
10024090:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
10024094:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
1002409a:	0f 28 c1             	movaps xmm0,xmm1
1002409d:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100240a1:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
100240a8:	00 
100240a9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100240ae:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
100240b2:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
100240b9:	00 00 00 
100240bc:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
100240c3:	00 
100240c4:	8b ce                	mov    ecx,esi
100240c6:	e8 95 94 0f 00       	call   0x1011d560
100240cb:	5f                   	pop    edi
100240cc:	5e                   	pop    esi
100240cd:	8b e5                	mov    esp,ebp
100240cf:	5d                   	pop    ebp
100240d0:	c3                   	ret
