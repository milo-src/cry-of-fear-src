
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002aa40 <.text+0x29a40>:
1002aa40:	55                   	push   ebp
1002aa41:	8b ec                	mov    ebp,esp
1002aa43:	83 ec 0c             	sub    esp,0xc
1002aa46:	56                   	push   esi
1002aa47:	8b f1                	mov    esi,ecx
1002aa49:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1002aa4c:	57                   	push   edi
1002aa4d:	8b 01                	mov    eax,DWORD PTR [ecx]
1002aa4f:	83 e8 01             	sub    eax,0x1
1002aa52:	0f 84 9f 01 00 00    	je     0x1002abf7
1002aa58:	83 e8 01             	sub    eax,0x1
1002aa5b:	0f 84 06 01 00 00    	je     0x1002ab67
1002aa61:	83 e8 01             	sub    eax,0x1
1002aa64:	74 10                	je     0x1002aa76
1002aa66:	51                   	push   ecx
1002aa67:	8b ce                	mov    ecx,esi
1002aa69:	e8 a2 48 09 00       	call   0x100bf310
1002aa6e:	5f                   	pop    edi
1002aa6f:	5e                   	pop    esi
1002aa70:	8b e5                	mov    esp,ebp
1002aa72:	5d                   	pop    ebp
1002aa73:	c2 04 00             	ret    0x4
1002aa76:	f3 0f 2c 05 20 68 22 	cvttss2si eax,DWORD PTR ds:0x10226820
1002aa7d:	10 
1002aa7e:	6a 00                	push   0x0
1002aa80:	6a 00                	push   0x0
1002aa82:	6a 04                	push   0x4
1002aa84:	50                   	push   eax
1002aa85:	51                   	push   ecx
1002aa86:	8b ce                	mov    ecx,esi
1002aa88:	c7 04 24 00 00 5c 42 	mov    DWORD PTR [esp],0x425c0000
1002aa8f:	e8 bc ce 05 00       	call   0x10087950
1002aa94:	8b f8                	mov    edi,eax
1002aa96:	85 ff                	test   edi,edi
1002aa98:	0f 84 cf 01 00 00    	je     0x1002ac6d
1002aa9e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002aaa1:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
1002aaa8:	74 60                	je     0x1002ab0a
1002aaaa:	f3 0f 10 1d 1c 1f 1a 	movss  xmm3,DWORD PTR ds:0x101a1f1c
1002aab1:	10 
1002aab2:	c7 40 68 00 00 a0 40 	mov    DWORD PTR [eax+0x68],0x40a00000
1002aab9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002aabe:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1002aac1:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1002aac6:	f3 0f 10 61 20       	movss  xmm4,DWORD PTR [ecx+0x20]
1002aacb:	f3 0f 10 48 30       	movss  xmm1,DWORD PTR [eax+0x30]
1002aad0:	f3 0f 59 c3          	mulss  xmm0,xmm3
1002aad4:	f3 0f 5c e0          	subss  xmm4,xmm0
1002aad8:	f3 0f 10 40 2c       	movss  xmm0,DWORD PTR [eax+0x2c]
1002aadd:	f3 0f 10 51 24       	movss  xmm2,DWORD PTR [ecx+0x24]
1002aae2:	f3 0f 59 c3          	mulss  xmm0,xmm3
1002aae6:	f3 0f 59 cb          	mulss  xmm1,xmm3
1002aaea:	f3 0f 5c d0          	subss  xmm2,xmm0
1002aaee:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1002aaf3:	f3 0f 5c c1          	subss  xmm0,xmm1
1002aaf7:	0f 14 e2             	unpcklps xmm4,xmm2
1002aafa:	66 0f d6 61 20       	movq   QWORD PTR [ecx+0x20],xmm4
1002aaff:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1002ab04:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1002ab07:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1002ab0a:	8b 07                	mov    eax,DWORD PTR [edi]
1002ab0c:	8b cf                	mov    ecx,edi
1002ab0e:	ff 50 50             	call   DWORD PTR [eax+0x50]
1002ab11:	85 c0                	test   eax,eax
1002ab13:	74 2f                	je     0x1002ab44
1002ab15:	8b 07                	mov    eax,DWORD PTR [edi]
1002ab17:	8b cf                	mov    ecx,edi
1002ab19:	ff 50 50             	call   DWORD PTR [eax+0x50]
1002ab1c:	83 f8 01             	cmp    eax,0x1
1002ab1f:	74 23                	je     0x1002ab44
1002ab21:	6a 05                	push   0x5
1002ab23:	6a fb                	push   0xfffffffb
1002ab25:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002ab2b:	6a 02                	push   0x2
1002ab2d:	6a 00                	push   0x0
1002ab2f:	8d 78 64             	lea    edi,[eax+0x64]
1002ab32:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002ab38:	8b 0c 85 b8 20 21 10 	mov    ecx,DWORD PTR [eax*4+0x102120b8]
1002ab3f:	e9 47 01 00 00       	jmp    0x1002ac8b
1002ab44:	6a 05                	push   0x5
1002ab46:	6a fb                	push   0xfffffffb
1002ab48:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002ab4e:	6a 02                	push   0x2
1002ab50:	6a 00                	push   0x0
1002ab52:	8d 78 64             	lea    edi,[eax+0x64]
1002ab55:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002ab5b:	8b 0c 85 c4 20 21 10 	mov    ecx,DWORD PTR [eax*4+0x102120c4]
1002ab62:	e9 24 01 00 00       	jmp    0x1002ac8b
1002ab67:	f3 0f 2c 05 1c 68 22 	cvttss2si eax,DWORD PTR ds:0x1022681c
1002ab6e:	10 
1002ab6f:	6a 00                	push   0x0
1002ab71:	6a 00                	push   0x0
1002ab73:	6a 04                	push   0x4
1002ab75:	50                   	push   eax
1002ab76:	51                   	push   ecx
1002ab77:	8b ce                	mov    ecx,esi
1002ab79:	c7 04 24 00 00 5c 42 	mov    DWORD PTR [esp],0x425c0000
1002ab80:	e8 cb cd 05 00       	call   0x10087950
1002ab85:	8b f8                	mov    edi,eax
1002ab87:	85 ff                	test   edi,edi
1002ab89:	0f 84 de 00 00 00    	je     0x1002ac6d
1002ab8f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002ab92:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
1002ab99:	0f 84 6b ff ff ff    	je     0x1002ab0a
1002ab9f:	f3 0f 10 0d 1c 1f 1a 	movss  xmm1,DWORD PTR ds:0x101a1f1c
1002aba6:	10 
1002aba7:	c7 40 70 00 00 90 41 	mov    DWORD PTR [eax+0x70],0x41900000
1002abae:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002abb1:	c7 40 68 00 00 a0 40 	mov    DWORD PTR [eax+0x68],0x40a00000
1002abb8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002abbd:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1002abc0:	f3 0f 10 58 40       	movss  xmm3,DWORD PTR [eax+0x40]
1002abc5:	f3 0f 10 50 44       	movss  xmm2,DWORD PTR [eax+0x44]
1002abca:	f3 0f 10 40 48       	movss  xmm0,DWORD PTR [eax+0x48]
1002abcf:	f3 0f 59 d9          	mulss  xmm3,xmm1
1002abd3:	f3 0f 59 d1          	mulss  xmm2,xmm1
1002abd7:	f3 0f 58 59 20       	addss  xmm3,DWORD PTR [ecx+0x20]
1002abdc:	f3 0f 59 c1          	mulss  xmm0,xmm1
1002abe0:	f3 0f 58 51 24       	addss  xmm2,DWORD PTR [ecx+0x24]
1002abe5:	f3 0f 58 41 28       	addss  xmm0,DWORD PTR [ecx+0x28]
1002abea:	0f 14 da             	unpcklps xmm3,xmm2
1002abed:	66 0f d6 59 20       	movq   QWORD PTR [ecx+0x20],xmm3
1002abf2:	e9 08 ff ff ff       	jmp    0x1002aaff
1002abf7:	f3 0f 2c 05 1c 68 22 	cvttss2si eax,DWORD PTR ds:0x1022681c
1002abfe:	10 
1002abff:	6a 00                	push   0x0
1002ac01:	6a 00                	push   0x0
1002ac03:	6a 04                	push   0x4
1002ac05:	50                   	push   eax
1002ac06:	51                   	push   ecx
1002ac07:	8b ce                	mov    ecx,esi
1002ac09:	c7 04 24 00 00 5c 42 	mov    DWORD PTR [esp],0x425c0000
1002ac10:	e8 3b cd 05 00       	call   0x10087950
1002ac15:	8b f8                	mov    edi,eax
1002ac17:	85 ff                	test   edi,edi
1002ac19:	74 52                	je     0x1002ac6d
1002ac1b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002ac1e:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
1002ac25:	0f 84 df fe ff ff    	je     0x1002ab0a
1002ac2b:	f3 0f 10 1d 1c 1f 1a 	movss  xmm3,DWORD PTR ds:0x101a1f1c
1002ac32:	10 
1002ac33:	c7 40 70 00 00 90 c1 	mov    DWORD PTR [eax+0x70],0xc1900000
1002ac3a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002ac3d:	c7 40 68 00 00 a0 40 	mov    DWORD PTR [eax+0x68],0x40a00000
1002ac44:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002ac49:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1002ac4c:	f3 0f 10 40 40       	movss  xmm0,DWORD PTR [eax+0x40]
1002ac51:	f3 0f 10 61 20       	movss  xmm4,DWORD PTR [ecx+0x20]
1002ac56:	f3 0f 10 48 48       	movss  xmm1,DWORD PTR [eax+0x48]
1002ac5b:	f3 0f 59 c3          	mulss  xmm0,xmm3
1002ac5f:	f3 0f 5c e0          	subss  xmm4,xmm0
1002ac63:	f3 0f 10 40 44       	movss  xmm0,DWORD PTR [eax+0x44]
1002ac68:	e9 70 fe ff ff       	jmp    0x1002aadd
1002ac6d:	6a 05                	push   0x5
1002ac6f:	6a fb                	push   0xfffffffb
1002ac71:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002ac77:	6a 01                	push   0x1
1002ac79:	6a 00                	push   0x0
1002ac7b:	8d 78 64             	lea    edi,[eax+0x64]
1002ac7e:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002ac84:	8b 0c 85 d0 20 21 10 	mov    ecx,DWORD PTR [eax*4+0x102120d0]
1002ac8b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002ac8e:	83 c4 10             	add    esp,0x10
1002ac91:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
1002ac97:	57                   	push   edi
1002ac98:	6a 00                	push   0x0
1002ac9a:	83 ec 08             	sub    esp,0x8
1002ac9d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002aca4:	3f 
1002aca5:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002acac:	51                   	push   ecx
1002acad:	6a 01                	push   0x1
1002acaf:	50                   	push   eax
1002acb0:	e8 3b 1d 0d 00       	call   0x100fc9f0
1002acb5:	6a 01                	push   0x1
1002acb7:	6a 00                	push   0x0
1002acb9:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002acbf:	83 c4 24             	add    esp,0x24
1002acc2:	85 c0                	test   eax,eax
1002acc4:	74 07                	je     0x1002accd
1002acc6:	8b ce                	mov    ecx,esi
1002acc8:	e8 d3 fc ff ff       	call   0x1002a9a0
1002accd:	5f                   	pop    edi
1002acce:	5e                   	pop    esi
1002accf:	8b e5                	mov    esp,ebp
1002acd1:	5d                   	pop    ebp
1002acd2:	c2 04 00             	ret    0x4
