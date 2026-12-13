
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10067b90 <.text+0x66b90>:
10067b90:	55                   	push   ebp
10067b91:	8b ec                	mov    ebp,esp
10067b93:	83 ec 30             	sub    esp,0x30
10067b96:	56                   	push   esi
10067b97:	8b f1                	mov    esi,ecx
10067b99:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10067b9f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10067ba2:	83 c0 74             	add    eax,0x74
10067ba5:	50                   	push   eax
10067ba6:	e8 75 17 0b 00       	call   0x10119320
10067bab:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10067bb1:	8d 55 d0             	lea    edx,[ebp-0x30]
10067bb4:	83 c4 04             	add    esp,0x4
10067bb7:	8b 01                	mov    eax,DWORD PTR [ecx]
10067bb9:	52                   	push   edx
10067bba:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
10067bc0:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10067bc6:	85 c9                	test   ecx,ecx
10067bc8:	74 09                	je     0x10067bd3
10067bca:	8b 01                	mov    eax,DWORD PTR [ecx]
10067bcc:	ff 50 20             	call   DWORD PTR [eax+0x20]
10067bcf:	85 c0                	test   eax,eax
10067bd1:	74 13                	je     0x10067be6
10067bd3:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10067bd9:	83 b8 14 28 00 00 01 	cmp    DWORD PTR [eax+0x2814],0x1
10067be0:	0f 84 92 01 00 00    	je     0x10067d78
10067be6:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10067bec:	f3 0f 10 25 28 1f 1a 	movss  xmm4,DWORD PTR ds:0x101a1f28
10067bf3:	10 
10067bf4:	f3 0f 10 15 70 b6 1a 	movss  xmm2,DWORD PTR ds:0x101ab670
10067bfb:	10 
10067bfc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10067bff:	f3 0f 10 41 2c       	movss  xmm0,DWORD PTR [ecx+0x2c]
10067c04:	f3 0f 10 49 34       	movss  xmm1,DWORD PTR [ecx+0x34]
10067c09:	f3 0f 10 69 38       	movss  xmm5,DWORD PTR [ecx+0x38]
10067c0e:	f3 0f 10 59 44       	movss  xmm3,DWORD PTR [ecx+0x44]
10067c13:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
10067c18:	f3 0f 10 41 30       	movss  xmm0,DWORD PTR [ecx+0x30]
10067c1d:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
10067c22:	f3 0f 10 41 40       	movss  xmm0,DWORD PTR [ecx+0x40]
10067c27:	f3 0f 59 05 00 1f 1a 	mulss  xmm0,DWORD PTR ds:0x101a1f00
10067c2e:	10 
10067c2f:	6a 01                	push   0x1
10067c31:	f3 0f 10 79 3c       	movss  xmm7,DWORD PTR [ecx+0x3c]
10067c36:	f3 0f 10 71 48       	movss  xmm6,DWORD PTR [ecx+0x48]
10067c3b:	f3 0f 59 1d 00 1f 1a 	mulss  xmm3,DWORD PTR ds:0x101a1f00
10067c42:	10 
10067c43:	f3 0f 59 35 00 1f 1a 	mulss  xmm6,DWORD PTR ds:0x101a1f00
10067c4a:	10 
10067c4b:	f3 0f 59 cc          	mulss  xmm1,xmm4
10067c4f:	f3 0f 59 ec          	mulss  xmm5,xmm4
10067c53:	f3 0f 58 c8          	addss  xmm1,xmm0
10067c57:	f3 0f 59 fc          	mulss  xmm7,xmm4
10067c5b:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
10067c60:	f3 0f 58 eb          	addss  xmm5,xmm3
10067c64:	f3 0f 59 c2          	mulss  xmm0,xmm2
10067c68:	f3 0f 58 f7          	addss  xmm6,xmm7
10067c6c:	f3 0f 10 1d ec 1e 1a 	movss  xmm3,DWORD PTR ds:0x101a1eec
10067c73:	10 
10067c74:	ff b6 0c 02 00 00    	push   DWORD PTR [esi+0x20c]
10067c7a:	f3 0f 58 c8          	addss  xmm1,xmm0
10067c7e:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10067c83:	f3 0f 59 c2          	mulss  xmm0,xmm2
10067c87:	51                   	push   ecx
10067c88:	f3 0f 58 e8          	addss  xmm5,xmm0
10067c8c:	f3 0f 11 4d e8       	movss  DWORD PTR [ebp-0x18],xmm1
10067c91:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
10067c96:	f3 0f 59 c2          	mulss  xmm0,xmm2
10067c9a:	f3 0f 11 6d ec       	movss  DWORD PTR [ebp-0x14],xmm5
10067c9f:	f3 0f 58 f0          	addss  xmm6,xmm0
10067ca3:	f3 0f 11 75 f0       	movss  DWORD PTR [ebp-0x10],xmm6
10067ca8:	f3 0f 10 41 44       	movss  xmm0,DWORD PTR [ecx+0x44]
10067cad:	f3 0f 10 88 78 01 00 	movss  xmm1,DWORD PTR [eax+0x178]
10067cb4:	00 
10067cb5:	f3 0f 58 48 08       	addss  xmm1,DWORD PTR [eax+0x8]
10067cba:	f3 0f 10 a8 7c 01 00 	movss  xmm5,DWORD PTR [eax+0x17c]
10067cc1:	00 
10067cc2:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
10067cc7:	f3 0f 10 79 2c       	movss  xmm7,DWORD PTR [ecx+0x2c]
10067ccc:	f3 0f 58 ea          	addss  xmm5,xmm2
10067cd0:	f3 0f 59 3d 00 1f 1a 	mulss  xmm7,DWORD PTR ds:0x101a1f00
10067cd7:	10 
10067cd8:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
10067cdd:	f3 0f 10 41 48       	movss  xmm0,DWORD PTR [ecx+0x48]
10067ce2:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
10067ce7:	f3 0f 58 ef          	addss  xmm5,xmm7
10067ceb:	f3 0f 10 41 30       	movss  xmm0,DWORD PTR [ecx+0x30]
10067cf0:	f3 0f 10 a0 80 01 00 	movss  xmm4,DWORD PTR [eax+0x180]
10067cf7:	00 
10067cf8:	f3 0f 10 70 10       	movss  xmm6,DWORD PTR [eax+0x10]
10067cfd:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
10067d02:	f3 0f 58 f4          	addss  xmm6,xmm4
10067d06:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
10067d0b:	f3 0f 59 05 00 1f 1a 	mulss  xmm0,DWORD PTR ds:0x101a1f00
10067d12:	10 
10067d13:	f3 0f 58 c8          	addss  xmm1,xmm0
10067d17:	f3 0f 10 41 40       	movss  xmm0,DWORD PTR [ecx+0x40]
10067d1c:	f3 0f 59 c3          	mulss  xmm0,xmm3
10067d20:	f3 0f 58 c8          	addss  xmm1,xmm0
10067d24:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
10067d29:	f3 0f 59 c3          	mulss  xmm0,xmm3
10067d2d:	f3 0f 58 e8          	addss  xmm5,xmm0
10067d31:	f3 0f 11 4d dc       	movss  DWORD PTR [ebp-0x24],xmm1
10067d36:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10067d3b:	f3 0f 59 05 00 1f 1a 	mulss  xmm0,DWORD PTR ds:0x101a1f00
10067d42:	10 
10067d43:	f3 0f 11 6d e0       	movss  DWORD PTR [ebp-0x20],xmm5
10067d48:	f3 0f 58 f0          	addss  xmm6,xmm0
10067d4c:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
10067d51:	f3 0f 59 c3          	mulss  xmm0,xmm3
10067d55:	f3 0f 58 f0          	addss  xmm6,xmm0
10067d59:	f3 0f 11 75 e4       	movss  DWORD PTR [ebp-0x1c],xmm6
10067d5e:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
10067d63:	8d 45 e8             	lea    eax,[ebp-0x18]
10067d66:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10067d6b:	50                   	push   eax
10067d6c:	8d 45 dc             	lea    eax,[ebp-0x24]
10067d6f:	50                   	push   eax
10067d70:	e8 fb 51 0b 00       	call   0x1011cf70
10067d75:	83 c4 14             	add    esp,0x14
10067d78:	5e                   	pop    esi
10067d79:	8b e5                	mov    esp,ebp
10067d7b:	5d                   	pop    ebp
10067d7c:	c3                   	ret
