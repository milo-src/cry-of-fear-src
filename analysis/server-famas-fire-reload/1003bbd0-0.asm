
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003bbd0 <.text+0x3abd0>:
1003bbd0:	55                   	push   ebp
1003bbd1:	8b ec                	mov    ebp,esp
1003bbd3:	83 ec 5c             	sub    esp,0x5c
1003bbd6:	56                   	push   esi
1003bbd7:	57                   	push   edi
1003bbd8:	8b f9                	mov    edi,ecx
1003bbda:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1003bbe0:	f3 0f 10 09          	movss  xmm1,DWORD PTR [ecx]
1003bbe4:	f3 0f 10 87 cc 01 00 	movss  xmm0,DWORD PTR [edi+0x1cc]
1003bbeb:	00 
1003bbec:	0f 2f c1             	comiss xmm0,xmm1
1003bbef:	0f 87 bf 06 00 00    	ja     0x1003c2b4
1003bbf5:	83 bf 28 01 00 00 00 	cmp    DWORD PTR [edi+0x128],0x0
1003bbfc:	0f 85 b2 06 00 00    	jne    0x1003c2b4
1003bc02:	83 bf 40 01 00 00 00 	cmp    DWORD PTR [edi+0x140],0x0
1003bc09:	0f 85 a5 06 00 00    	jne    0x1003c2b4
1003bc0f:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1003bc15:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003bc18:	83 b8 c4 01 00 00 03 	cmp    DWORD PTR [eax+0x1c4],0x3
1003bc1f:	75 3d                	jne    0x1003bc5e
1003bc21:	0f 2f 8f b0 01 00 00 	comiss xmm1,DWORD PTR [edi+0x1b0]
1003bc28:	0f 86 86 06 00 00    	jbe    0x1003c2b4
1003bc2e:	8b 07                	mov    eax,DWORD PTR [edi]
1003bc30:	8b cf                	mov    ecx,edi
1003bc32:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
1003bc38:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003bc3d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003bc41:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003bc44:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
1003bc4b:	10 
1003bc4c:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003bc50:	f3 0f 11 87 b0 01 00 	movss  DWORD PTR [edi+0x1b0],xmm0
1003bc57:	00 
1003bc58:	5f                   	pop    edi
1003bc59:	5e                   	pop    esi
1003bc5a:	8b e5                	mov    esp,ebp
1003bc5c:	5d                   	pop    ebp
1003bc5d:	c3                   	ret
1003bc5e:	83 bf e4 01 00 00 00 	cmp    DWORD PTR [edi+0x1e4],0x0
1003bc65:	0f 8f b7 00 00 00    	jg     0x1003bd22
1003bc6b:	83 bf b8 01 00 00 00 	cmp    DWORD PTR [edi+0x1b8],0x0
1003bc72:	75 10                	jne    0x1003bc84
1003bc74:	8b 07                	mov    eax,DWORD PTR [edi]
1003bc76:	8b cf                	mov    ecx,edi
1003bc78:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
1003bc7e:	5f                   	pop    edi
1003bc7f:	5e                   	pop    esi
1003bc80:	8b e5                	mov    esp,ebp
1003bc82:	5d                   	pop    ebp
1003bc83:	c3                   	ret
1003bc84:	0f 2f 8f b0 01 00 00 	comiss xmm1,DWORD PTR [edi+0x1b0]
1003bc8b:	0f 86 23 06 00 00    	jbe    0x1003c2b4
1003bc91:	8b 07                	mov    eax,DWORD PTR [edi]
1003bc93:	8b cf                	mov    ecx,edi
1003bc95:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
1003bc9b:	80 bf 78 01 00 00 00 	cmp    BYTE PTR [edi+0x178],0x0
1003bca2:	8b cf                	mov    ecx,edi
1003bca4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003bca9:	f2 0f 10 0d 48 1e 1a 	movsd  xmm1,QWORD PTR ds:0x101a1e48
1003bcb0:	10 
1003bcb1:	6a 00                	push   0x0
1003bcb3:	6a 01                	push   0x1
1003bcb5:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003bcb9:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003bcbc:	f2 0f 58 c1          	addsd  xmm0,xmm1
1003bcc0:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003bcc4:	f3 0f 11 87 b0 01 00 	movss  DWORD PTR [edi+0x1b0],xmm0
1003bccb:	00 
1003bccc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003bcd1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003bcd5:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003bcd8:	f2 0f 58 c1          	addsd  xmm0,xmm1
1003bcdc:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003bce0:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
1003bce7:	00 
1003bce8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003bced:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003bcf1:	8b 07                	mov    eax,DWORD PTR [edi]
1003bcf3:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003bcf6:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
1003bcfc:	f2 0f 58 c1          	addsd  xmm0,xmm1
1003bd00:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003bd04:	f3 0f 11 87 d0 01 00 	movss  DWORD PTR [edi+0x1d0],xmm0
1003bd0b:	00 
1003bd0c:	74 0a                	je     0x1003bd18
1003bd0e:	6a 15                	push   0x15
1003bd10:	ff d0                	call   eax
1003bd12:	5f                   	pop    edi
1003bd13:	5e                   	pop    esi
1003bd14:	8b e5                	mov    esp,ebp
1003bd16:	5d                   	pop    ebp
1003bd17:	c3                   	ret
1003bd18:	6a 14                	push   0x14
1003bd1a:	ff d0                	call   eax
1003bd1c:	5f                   	pop    edi
1003bd1d:	5e                   	pop    esi
1003bd1e:	8b e5                	mov    esp,ebp
1003bd20:	5d                   	pop    ebp
1003bd21:	c3                   	ret
1003bd22:	f3 0f 10 49 28       	movss  xmm1,DWORD PTR [ecx+0x28]
1003bd27:	f3 0f 10 05 70 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab670
1003bd2e:	10 
1003bd2f:	f3 0f 10 79 2c       	movss  xmm7,DWORD PTR [ecx+0x2c]
1003bd34:	f3 0f 10 59 34       	movss  xmm3,DWORD PTR [ecx+0x34]
1003bd39:	f3 0f 10 51 3c       	movss  xmm2,DWORD PTR [ecx+0x3c]
1003bd3e:	f3 0f 10 71 40       	movss  xmm6,DWORD PTR [ecx+0x40]
1003bd43:	f3 0f 10 69 44       	movss  xmm5,DWORD PTR [ecx+0x44]
1003bd48:	f3 0f 10 61 48       	movss  xmm4,DWORD PTR [ecx+0x48]
1003bd4d:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003bd51:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003bd54:	f3 0f 59 f8          	mulss  xmm7,xmm0
1003bd58:	6a 01                	push   0x1
1003bd5a:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
1003bd5f:	f3 0f 10 49 30       	movss  xmm1,DWORD PTR [ecx+0x30]
1003bd64:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003bd68:	f3 0f 10 05 28 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f28
1003bd6f:	10 
1003bd70:	f3 0f 59 d8          	mulss  xmm3,xmm0
1003bd74:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
1003bd79:	f3 0f 10 49 38       	movss  xmm1,DWORD PTR [ecx+0x38]
1003bd7e:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003bd82:	f3 0f 59 d0          	mulss  xmm2,xmm0
1003bd86:	f3 0f 10 05 74 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab674
1003bd8d:	10 
1003bd8e:	f3 0f 59 e8          	mulss  xmm5,xmm0
1003bd92:	f3 0f 59 e0          	mulss  xmm4,xmm0
1003bd96:	f3 0f 59 f0          	mulss  xmm6,xmm0
1003bd9a:	f3 0f 58 e9          	addss  xmm5,xmm1
1003bd9e:	f3 0f 10 05 ec 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1eec
1003bda5:	10 
1003bda6:	f3 0f 58 e2          	addss  xmm4,xmm2
1003bdaa:	ff b7 f8 01 00 00    	push   DWORD PTR [edi+0x1f8]
1003bdb0:	f3 0f 58 f3          	addss  xmm6,xmm3
1003bdb4:	f3 0f 58 ef          	addss  xmm5,xmm7
1003bdb8:	51                   	push   ecx
1003bdb9:	f3 0f 58 65 f8       	addss  xmm4,DWORD PTR [ebp-0x8]
1003bdbe:	f3 0f 58 75 fc       	addss  xmm6,DWORD PTR [ebp-0x4]
1003bdc3:	f3 0f 11 6d f0       	movss  DWORD PTR [ebp-0x10],xmm5
1003bdc8:	f3 0f 11 65 f4       	movss  DWORD PTR [ebp-0xc],xmm4
1003bdcd:	f3 0f 11 75 ec       	movss  DWORD PTR [ebp-0x14],xmm6
1003bdd2:	f3 0f 10 49 40       	movss  xmm1,DWORD PTR [ecx+0x40]
1003bdd7:	f3 0f 10 71 44       	movss  xmm6,DWORD PTR [ecx+0x44]
1003bddc:	f3 0f 10 79 48       	movss  xmm7,DWORD PTR [ecx+0x48]
1003bde1:	f3 0f 10 59 28       	movss  xmm3,DWORD PTR [ecx+0x28]
1003bde6:	f3 0f 10 51 30       	movss  xmm2,DWORD PTR [ecx+0x30]
1003bdeb:	f3 0f 10 a8 78 01 00 	movss  xmm5,DWORD PTR [eax+0x178]
1003bdf2:	00 
1003bdf3:	f3 0f 10 a0 7c 01 00 	movss  xmm4,DWORD PTR [eax+0x17c]
1003bdfa:	00 
1003bdfb:	f3 0f 58 68 08       	addss  xmm5,DWORD PTR [eax+0x8]
1003be00:	f3 0f 58 60 0c       	addss  xmm4,DWORD PTR [eax+0xc]
1003be05:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003be09:	f3 0f 59 f0          	mulss  xmm6,xmm0
1003be0d:	f3 0f 59 f8          	mulss  xmm7,xmm0
1003be11:	f3 0f 10 05 14 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f14
1003be18:	10 
1003be19:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
1003be1e:	f3 0f 10 49 2c       	movss  xmm1,DWORD PTR [ecx+0x2c]
1003be23:	f3 0f 59 d8          	mulss  xmm3,xmm0
1003be27:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003be2b:	f3 0f 59 d0          	mulss  xmm2,xmm0
1003be2f:	f3 0f 58 eb          	addss  xmm5,xmm3
1003be33:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
1003be3a:	00 
1003be3b:	f3 0f 58 e1          	addss  xmm4,xmm1
1003be3f:	f3 0f 58 40 10       	addss  xmm0,DWORD PTR [eax+0x10]
1003be44:	f3 0f 58 6d f8       	addss  xmm5,DWORD PTR [ebp-0x8]
1003be49:	f3 0f 58 e6          	addss  xmm4,xmm6
1003be4d:	f3 0f 58 c2          	addss  xmm0,xmm2
1003be51:	f3 0f 11 6d e0       	movss  DWORD PTR [ebp-0x20],xmm5
1003be56:	f3 0f 11 65 e4       	movss  DWORD PTR [ebp-0x1c],xmm4
1003be5b:	f3 0f 58 c7          	addss  xmm0,xmm7
1003be5f:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
1003be64:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
1003be69:	8d 45 ec             	lea    eax,[ebp-0x14]
1003be6c:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1003be71:	50                   	push   eax
1003be72:	8d 45 e0             	lea    eax,[ebp-0x20]
1003be75:	50                   	push   eax
1003be76:	e8 f5 10 0e 00       	call   0x1011cf70
1003be7b:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1003be81:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003be84:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003be8a:	6a 00                	push   0x0
1003be8c:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1003be92:	6a 01                	push   0x1
1003be94:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003be9a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003be9d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003bea3:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1003bea9:	50                   	push   eax
1003beaa:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003beb0:	68 e4 b5 1a 10       	push   0x101ab5e4
1003beb5:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003bebb:	6a 01                	push   0x1
1003bebd:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003bec3:	68 b4 eb 1a 10       	push   0x101aebb4
1003bec8:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003bece:	6a 00                	push   0x0
1003bed0:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003bed6:	83 c4 3c             	add    esp,0x3c
1003bed9:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003bedf:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1003bee5:	80 b8 ea 21 00 00 00 	cmp    BYTE PTR [eax+0x21ea],0x0
1003beec:	75 06                	jne    0x1003bef4
1003beee:	ff 8f e4 01 00 00    	dec    DWORD PTR [edi+0x1e4]
1003bef4:	8b b0 14 28 00 00    	mov    esi,DWORD PTR [eax+0x2814]
1003befa:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003befd:	83 c0 74             	add    eax,0x74
1003bf00:	50                   	push   eax
1003bf01:	e8 1a d4 0d 00       	call   0x10119320
1003bf06:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1003bf0c:	8d 55 d4             	lea    edx,[ebp-0x2c]
1003bf0f:	83 c4 04             	add    esp,0x4
1003bf12:	8b 01                	mov    eax,DWORD PTR [ecx]
1003bf14:	52                   	push   edx
1003bf15:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
1003bf1b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003bf20:	f3 0f 10 05 28 97 1a 	movss  xmm0,DWORD PTR ds:0x101a9728
1003bf27:	10 
1003bf28:	f3 0f 10 65 d4       	movss  xmm4,DWORD PTR [ebp-0x2c]
1003bf2d:	6a 00                	push   0x0
1003bf2f:	f3 0f 10 48 40       	movss  xmm1,DWORD PTR [eax+0x40]
1003bf34:	f3 0f 10 50 44       	movss  xmm2,DWORD PTR [eax+0x44]
1003bf39:	f3 0f 10 58 48       	movss  xmm3,DWORD PTR [eax+0x48]
1003bf3e:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1003bf44:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003bf48:	6a 00                	push   0x0
1003bf4a:	f3 0f 59 d0          	mulss  xmm2,xmm0
1003bf4e:	6a 00                	push   0x0
1003bf50:	ff b7 68 01 00 00    	push   DWORD PTR [edi+0x168]
1003bf56:	f3 0f 59 d8          	mulss  xmm3,xmm0
1003bf5a:	f3 0f 58 e1          	addss  xmm4,xmm1
1003bf5e:	83 ec 08             	sub    esp,0x8
1003bf61:	f3 0f 10 4d d8       	movss  xmm1,DWORD PTR [ebp-0x28]
1003bf66:	f3 0f 10 45 dc       	movss  xmm0,DWORD PTR [ebp-0x24]
1003bf6b:	f3 0f 58 ca          	addss  xmm1,xmm2
1003bf6f:	f3 0f 58 c3          	addss  xmm0,xmm3
1003bf73:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1003bf7a:	00 
1003bf7b:	f3 0f 11 65 c8       	movss  DWORD PTR [ebp-0x38],xmm4
1003bf80:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1003bf87:	f3 0f 11 4d cc       	movss  DWORD PTR [ebp-0x34],xmm1
1003bf8c:	f3 0f 11 45 d0       	movss  DWORD PTR [ebp-0x30],xmm0
1003bf91:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1003bf94:	8d 45 c8             	lea    eax,[ebp-0x38]
1003bf97:	50                   	push   eax
1003bf98:	8d 41 08             	lea    eax,[ecx+0x8]
1003bf9b:	50                   	push   eax
1003bf9c:	0f b7 05 50 1f 23 10 	movzx  eax,WORD PTR ds:0x10231f50
1003bfa3:	51                   	push   ecx
1003bfa4:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1003bfab:	50                   	push   eax
1003bfac:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1003bfb2:	33 c0                	xor    eax,eax
1003bfb4:	83 fe 01             	cmp    esi,0x1
1003bfb7:	0f 95 c0             	setne  al
1003bfba:	50                   	push   eax
1003bfbb:	ff 15 34 31 22 10    	call   DWORD PTR ds:0x10223134
1003bfc1:	83 c4 28             	add    esp,0x28
1003bfc4:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
1003bfcb:	3f 
1003bfcc:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003bfd3:	6a 02                	push   0x2
1003bfd5:	6a fe                	push   0xfffffffe
1003bfd7:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003bfdd:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1003bfe3:	83 c4 04             	add    esp,0x4
1003bfe6:	66 0f 6e c0          	movd   xmm0,eax
1003bfea:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1003bfed:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1003bff2:	e8 b9 d1 0b 00       	call   0x100f91b0
1003bff7:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1003bffd:	f3 0f 10 15 80 13 1a 	movss  xmm2,DWORD PTR ds:0x101a1380
1003c004:	10 
1003c005:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003c008:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x4000
1003c00f:	40 00 00 
1003c012:	74 0d                	je     0x1003c021
1003c014:	f3 0f 10 05 cc 1d 1a 	movss  xmm0,DWORD PTR ds:0x101a1dcc
1003c01b:	10 
1003c01c:	0f 28 c8             	movaps xmm1,xmm0
1003c01f:	eb 18                	jmp    0x1003c039
1003c021:	f3 0f 10 15 24 97 1a 	movss  xmm2,DWORD PTR ds:0x101a9724
1003c028:	10 
1003c029:	f3 0f 10 05 74 e0 1a 	movss  xmm0,DWORD PTR ds:0x101ae074
1003c030:	10 
1003c031:	f3 0f 10 0d 6c e0 1a 	movss  xmm1,DWORD PTR ds:0x101ae06c
1003c038:	10 
1003c039:	83 ec 10             	sub    esp,0x10
1003c03c:	83 c0 08             	add    eax,0x8
1003c03f:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
1003c046:	40 
1003c047:	f3 0f 11 4c 24 08    	movss  DWORD PTR [esp+0x8],xmm1
1003c04d:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
1003c053:	f3 0f 11 14 24       	movss  DWORD PTR [esp],xmm2
1003c058:	50                   	push   eax
1003c059:	e8 82 dd 0d 00       	call   0x10119de0
1003c05e:	8b 07                	mov    eax,DWORD PTR [edi]
1003c060:	83 c4 14             	add    esp,0x14
1003c063:	80 bf 78 01 00 00 00 	cmp    BYTE PTR [edi+0x178],0x0
1003c06a:	8b cf                	mov    ecx,edi
1003c06c:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
1003c072:	6a 00                	push   0x0
1003c074:	6a 01                	push   0x1
1003c076:	74 04                	je     0x1003c07c
1003c078:	6a 11                	push   0x11
1003c07a:	eb 02                	jmp    0x1003c07e
1003c07c:	6a 04                	push   0x4
1003c07e:	ff d0                	call   eax
1003c080:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1003c086:	6a 05                	push   0x5
1003c088:	e8 c3 69 0b 00       	call   0x100f2a50
1003c08d:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1003c093:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003c096:	83 88 18 01 00 00 02 	or     DWORD PTR [eax+0x118],0x2
1003c09d:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1003c0a3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003c0a6:	f3 0f 10 50 68       	movss  xmm2,DWORD PTR [eax+0x68]
1003c0ab:	f3 0f 10 48 6c       	movss  xmm1,DWORD PTR [eax+0x6c]
1003c0b0:	f3 0f 10 40 70       	movss  xmm0,DWORD PTR [eax+0x70]
1003c0b5:	f3 0f 58 50 74       	addss  xmm2,DWORD PTR [eax+0x74]
1003c0ba:	f3 0f 58 48 78       	addss  xmm1,DWORD PTR [eax+0x78]
1003c0bf:	f3 0f 58 40 7c       	addss  xmm0,DWORD PTR [eax+0x7c]
1003c0c4:	8d 45 bc             	lea    eax,[ebp-0x44]
1003c0c7:	50                   	push   eax
1003c0c8:	f3 0f 11 55 bc       	movss  DWORD PTR [ebp-0x44],xmm2
1003c0cd:	f3 0f 11 4d c0       	movss  DWORD PTR [ebp-0x40],xmm1
1003c0d2:	f3 0f 11 45 c4       	movss  DWORD PTR [ebp-0x3c],xmm0
1003c0d7:	e8 44 d2 0d 00       	call   0x10119320
1003c0dc:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1003c0e2:	8d 55 a4             	lea    edx,[ebp-0x5c]
1003c0e5:	83 c4 04             	add    esp,0x4
1003c0e8:	8b 01                	mov    eax,DWORD PTR [ecx]
1003c0ea:	52                   	push   edx
1003c0eb:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
1003c0f1:	51                   	push   ecx
1003c0f2:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1003c0f8:	8d 45 b0             	lea    eax,[ebp-0x50]
1003c0fb:	c7 04 24 d4 d0 31 3e 	mov    DWORD PTR [esp],0x3e31d0d4
1003c102:	50                   	push   eax
1003c103:	e8 98 3d 0a 00       	call   0x100dfea0
1003c108:	f3 0f 10 87 98 01 00 	movss  xmm0,DWORD PTR [edi+0x198]
1003c10f:	00 
1003c110:	f3 0f 58 87 9c 01 00 	addss  xmm0,DWORD PTR [edi+0x19c]
1003c117:	00 
1003c118:	f3 0f 11 87 9c 01 00 	movss  DWORD PTR [edi+0x19c],xmm0
1003c11f:	00 
1003c120:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c125:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003c129:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1003c12f:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003c132:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
1003c139:	10 
1003c13a:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003c13e:	f3 0f 11 87 a0 01 00 	movss  DWORD PTR [edi+0x1a0],xmm0
1003c145:	00 
1003c146:	ff b0 88 22 00 00    	push   DWORD PTR [eax+0x2288]
1003c14c:	ff 70 04             	push   DWORD PTR [eax+0x4]
1003c14f:	8b 87 8c 01 00 00    	mov    eax,DWORD PTR [edi+0x18c]
1003c155:	6a 0f                	push   0xf
1003c157:	6a 02                	push   0x2
1003c159:	6a 03                	push   0x3
1003c15b:	83 ec 10             	sub    esp,0x10
1003c15e:	8b cc                	mov    ecx,esp
1003c160:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x46000000
1003c167:	46 
1003c168:	83 ec 0c             	sub    esp,0xc
1003c16b:	89 01                	mov    DWORD PTR [ecx],eax
1003c16d:	8b 87 90 01 00 00    	mov    eax,DWORD PTR [edi+0x190]
1003c173:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1003c176:	8b 87 94 01 00 00    	mov    eax,DWORD PTR [edi+0x194]
1003c17c:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1003c17f:	8b c4                	mov    eax,esp
1003c181:	f3 0f 10 45 b0       	movss  xmm0,DWORD PTR [ebp-0x50]
1003c186:	83 ec 0c             	sub    esp,0xc
1003c189:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1003c18d:	f3 0f 10 45 b4       	movss  xmm0,DWORD PTR [ebp-0x4c]
1003c192:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1003c197:	f3 0f 10 45 b8       	movss  xmm0,DWORD PTR [ebp-0x48]
1003c19c:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1003c1a1:	8b c4                	mov    eax,esp
1003c1a3:	f3 0f 10 45 a4       	movss  xmm0,DWORD PTR [ebp-0x5c]
1003c1a8:	6a 01                	push   0x1
1003c1aa:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1003c1ae:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
1003c1b3:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1003c1b8:	f3 0f 10 45 ac       	movss  xmm0,DWORD PTR [ebp-0x54]
1003c1bd:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1003c1c2:	8d 45 bc             	lea    eax,[ebp-0x44]
1003c1c5:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1003c1cb:	50                   	push   eax
1003c1cc:	e8 cf ca 04 00       	call   0x10088ca0
1003c1d1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c1d6:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003c1da:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1003c1e1:	10 
1003c1e2:	51                   	push   ecx
1003c1e3:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1003c1e9:	f3 0f 11 87 d8 01 00 	movss  DWORD PTR [edi+0x1d8],xmm0
1003c1f0:	00 
1003c1f1:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003c1f8:	e8 03 cf 0b 00       	call   0x100f9100
1003c1fd:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1003c203:	6a 01                	push   0x1
1003c205:	51                   	push   ecx
1003c206:	83 ec 0c             	sub    esp,0xc
1003c209:	8b 01                	mov    eax,DWORD PTR [ecx]
1003c20b:	54                   	push   esp
1003c20c:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
1003c212:	6a 01                	push   0x1
1003c214:	6a 00                	push   0x0
1003c216:	68 34 eb 1a 10       	push   0x101aeb34
1003c21b:	e8 20 a8 0d 00       	call   0x10116a40
1003c220:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1003c226:	83 c4 20             	add    esp,0x20
1003c229:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
1003c230:	10 
1003c231:	c7 80 98 22 00 00 01 	mov    DWORD PTR [eax+0x2298],0x1
1003c238:	00 00 00 
1003c23b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c240:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003c244:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
1003c24a:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003c24d:	f2 0f 58 05 10 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e10
1003c254:	10 
1003c255:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003c259:	f3 0f 11 80 a0 22 00 	movss  DWORD PTR [eax+0x22a0],xmm0
1003c260:	00 
1003c261:	83 bf e4 01 00 00 00 	cmp    DWORD PTR [edi+0x1e4],0x0
1003c268:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c26d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003c271:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003c274:	f2 0f 58 05 a0 ec 1a 	addsd  xmm0,QWORD PTR ds:0x101aeca0
1003c27b:	10 
1003c27c:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003c280:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
1003c287:	00 
1003c288:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c28d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003c291:	f3 0f 58 c1          	addss  xmm0,xmm1
1003c295:	f3 0f 11 87 d0 01 00 	movss  DWORD PTR [edi+0x1d0],xmm0
1003c29c:	00 
1003c29d:	7f 15                	jg     0x1003c2b4
1003c29f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c2a4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003c2a8:	f3 0f 58 c1          	addss  xmm0,xmm1
1003c2ac:	f3 0f 11 87 cc 01 00 	movss  DWORD PTR [edi+0x1cc],xmm0
1003c2b3:	00 
1003c2b4:	5f                   	pop    edi
1003c2b5:	5e                   	pop    esi
1003c2b6:	8b e5                	mov    esp,ebp
1003c2b8:	5d                   	pop    ebp
1003c2b9:	c3                   	ret
