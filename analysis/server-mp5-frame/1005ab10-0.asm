
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005ab10 <.text+0x59b10>:
1005ab10:	55                   	push   ebp
1005ab11:	8b ec                	mov    ebp,esp
1005ab13:	83 e4 f8             	and    esp,0xfffffff8
1005ab16:	83 ec 18             	sub    esp,0x18
1005ab19:	56                   	push   esi
1005ab1a:	8b f1                	mov    esi,ecx
1005ab1c:	57                   	push   edi
1005ab1d:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1005ab23:	83 f8 02             	cmp    eax,0x2
1005ab26:	75 19                	jne    0x1005ab41
1005ab28:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
1005ab2f:	0f 85 a3 00 00 00    	jne    0x1005abd8
1005ab35:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1005ab3c:	00 00 00 
1005ab3f:	eb 08                	jmp    0x1005ab49
1005ab41:	85 c0                	test   eax,eax
1005ab43:	0f 85 8f 00 00 00    	jne    0x1005abd8
1005ab49:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1005ab50:	0f 85 82 00 00 00    	jne    0x1005abd8
1005ab56:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005ab5b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005ab5f:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
1005ab66:	76 70                	jbe    0x1005abd8
1005ab68:	0f 2f 86 d0 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d0]
1005ab6f:	76 67                	jbe    0x1005abd8
1005ab71:	0f 2f 86 d4 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d4]
1005ab78:	76 5e                	jbe    0x1005abd8
1005ab7a:	68 8c ec 1a 10       	push   0x101aec8c
1005ab7f:	ff 15 2c 30 22 10    	call   DWORD PTR ds:0x1022302c
1005ab85:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
1005ab89:	f3 0f 10 44 24 14    	movss  xmm0,DWORD PTR [esp+0x14]
1005ab8f:	83 c4 04             	add    esp,0x4
1005ab92:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
1005ab99:	9f                   	lahf
1005ab9a:	f6 c4 44             	test   ah,0x44
1005ab9d:	7a 39                	jp     0x1005abd8
1005ab9f:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1005aba6:	74 30                	je     0x1005abd8
1005aba8:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005abae:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1005abb1:	8b 80 84 01 00 00    	mov    eax,DWORD PTR [eax+0x184]
1005abb7:	0b 81 b4 22 00 00    	or     eax,DWORD PTR [ecx+0x22b4]
1005abbd:	0b 81 b0 22 00 00    	or     eax,DWORD PTR [ecx+0x22b0]
1005abc3:	a8 40                	test   al,0x40
1005abc5:	75 11                	jne    0x1005abd8
1005abc7:	8b 06                	mov    eax,DWORD PTR [esi]
1005abc9:	8b ce                	mov    ecx,esi
1005abcb:	c6 86 78 01 00 00 00 	mov    BYTE PTR [esi+0x178],0x0
1005abd2:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
1005abd8:	80 be a4 01 00 00 00 	cmp    BYTE PTR [esi+0x1a4],0x0
1005abdf:	0f 84 87 00 00 00    	je     0x1005ac6c
1005abe5:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005abeb:	80 b9 e8 1e 00 00 00 	cmp    BYTE PTR [ecx+0x1ee8],0x0
1005abf2:	75 78                	jne    0x1005ac6c
1005abf4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005abf9:	f3 0f 10 81 e4 1e 00 	movss  xmm0,DWORD PTR [ecx+0x1ee4]
1005ac00:	00 
1005ac01:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1005ac05:	0f 2f c1             	comiss xmm0,xmm1
1005ac08:	77 62                	ja     0x1005ac6c
1005ac0a:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1005ac11:	00 
1005ac12:	0f 2f c1             	comiss xmm0,xmm1
1005ac15:	77 55                	ja     0x1005ac6c
1005ac17:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1005ac1e:	00 
1005ac1f:	0f 2f c1             	comiss xmm0,xmm1
1005ac22:	77 48                	ja     0x1005ac6c
1005ac24:	f3 0f 10 86 d4 01 00 	movss  xmm0,DWORD PTR [esi+0x1d4]
1005ac2b:	00 
1005ac2c:	0f 2f c1             	comiss xmm0,xmm1
1005ac2f:	77 3b                	ja     0x1005ac6c
1005ac31:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1005ac38:	75 32                	jne    0x1005ac6c
1005ac3a:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1005ac41:	75 29                	jne    0x1005ac6c
1005ac43:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1005ac4a:	8b ce                	mov    ecx,esi
1005ac4c:	8b 06                	mov    eax,DWORD PTR [esi]
1005ac4e:	74 0f                	je     0x1005ac5f
1005ac50:	c6 86 78 01 00 00 00 	mov    BYTE PTR [esi+0x178],0x0
1005ac57:	ff 90 30 01 00 00    	call   DWORD PTR [eax+0x130]
1005ac5d:	eb 0d                	jmp    0x1005ac6c
1005ac5f:	c6 86 a4 01 00 00 00 	mov    BYTE PTR [esi+0x1a4],0x0
1005ac66:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
1005ac6c:	83 be 40 01 00 00 02 	cmp    DWORD PTR [esi+0x140],0x2
1005ac73:	0f 85 23 01 00 00    	jne    0x1005ad9c
1005ac79:	6a 00                	push   0x0
1005ac7b:	68 80 00 00 00       	push   0x80
1005ac80:	83 ec 08             	sub    esp,0x8
1005ac83:	c7 44 24 24 00 00 00 	mov    DWORD PTR [esp+0x24],0x0
1005ac8a:	00 
1005ac8b:	8d 44 24 24          	lea    eax,[esp+0x24]
1005ac8f:	c7 44 24 28 00 00 00 	mov    DWORD PTR [esp+0x28],0x0
1005ac96:	00 
1005ac97:	c7 44 24 2c 00 00 00 	mov    DWORD PTR [esp+0x2c],0x0
1005ac9e:	00 
1005ac9f:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
1005aca6:	3f 
1005aca7:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1005acae:	50                   	push   eax
1005acaf:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1005acb5:	e8 46 ef 0b 00       	call   0x10119c00
1005acba:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005acc0:	83 c4 18             	add    esp,0x18
1005acc3:	f7 80 b0 22 00 00 01 	test   DWORD PTR [eax+0x22b0],0x801
1005acca:	08 00 00 
1005accd:	0f 84 b1 00 00 00    	je     0x1005ad84
1005acd3:	ff 86 48 01 00 00    	inc    DWORD PTR [esi+0x148]
1005acd9:	83 ec 08             	sub    esp,0x8
1005acdc:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x40000000
1005ace3:	40 
1005ace4:	c7 04 24 9a 99 19 3e 	mov    DWORD PTR [esp],0x3e19999a
1005aceb:	6a 09                	push   0x9
1005aced:	6a 05                	push   0x5
1005acef:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1005acf5:	83 c4 04             	add    esp,0x4
1005acf8:	66 0f 6e c0          	movd   xmm0,eax
1005acfc:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1005acff:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1005ad04:	6a 09                	push   0x9
1005ad06:	6a 05                	push   0x5
1005ad08:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1005ad0e:	83 c4 04             	add    esp,0x4
1005ad11:	66 0f 6e c0          	movd   xmm0,eax
1005ad15:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005ad1b:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1005ad1e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005ad21:	83 c0 08             	add    eax,0x8
1005ad24:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1005ad29:	50                   	push   eax
1005ad2a:	e8 b1 f0 0b 00       	call   0x10119de0
1005ad2f:	6a 02                	push   0x2
1005ad31:	6a 00                	push   0x0
1005ad33:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1005ad39:	83 c4 1c             	add    esp,0x1c
1005ad3c:	83 f8 02             	cmp    eax,0x2
1005ad3f:	75 43                	jne    0x1005ad84
1005ad41:	6a 0f                	push   0xf
1005ad43:	6a 00                	push   0x0
1005ad45:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1005ad4b:	83 c4 08             	add    esp,0x8
1005ad4e:	83 c0 5a             	add    eax,0x5a
1005ad51:	50                   	push   eax
1005ad52:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005ad58:	6a 00                	push   0x0
1005ad5a:	83 ec 08             	sub    esp,0x8
1005ad5d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005ad60:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1005ad67:	3f 
1005ad68:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1005ad6f:	68 30 8b 1a 10       	push   0x101a8b30
1005ad74:	6a 00                	push   0x0
1005ad76:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005ad7c:	e8 6f 1c 0a 00       	call   0x100fc9f0
1005ad81:	83 c4 1c             	add    esp,0x1c
1005ad84:	8b 86 48 01 00 00    	mov    eax,DWORD PTR [esi+0x148]
1005ad8a:	3b 86 44 01 00 00    	cmp    eax,DWORD PTR [esi+0x144]
1005ad90:	7c 0a                	jl     0x1005ad9c
1005ad92:	8b 06                	mov    eax,DWORD PTR [esi]
1005ad94:	8b ce                	mov    ecx,esi
1005ad96:	ff 90 7c 01 00 00    	call   DWORD PTR [eax+0x17c]
1005ad9c:	83 be 40 01 00 00 01 	cmp    DWORD PTR [esi+0x140],0x1
1005ada3:	f2 0f 10 0d 00 99 1a 	movsd  xmm1,QWORD PTR ds:0x101a9900
1005adaa:	10 
1005adab:	0f 85 b1 00 00 00    	jne    0x1005ae62
1005adb1:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
1005adb7:	85 c9                	test   ecx,ecx
1005adb9:	74 7d                	je     0x1005ae38
1005adbb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005adc0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005adc4:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1005adcb:	76 6b                	jbe    0x1005ae38
1005adcd:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005add0:	6a 00                	push   0x0
1005add2:	6a 01                	push   0x1
1005add4:	6a 0f                	push   0xf
1005add6:	8b ce                	mov    ecx,esi
1005add8:	f2 0f 58 c1          	addsd  xmm0,xmm1
1005addc:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005ade0:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1005ade7:	00 
1005ade8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005aded:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005adf1:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005adf4:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
1005adfb:	10 
1005adfc:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005ae00:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1005ae07:	00 
1005ae08:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005ae0d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005ae11:	8b 06                	mov    eax,DWORD PTR [esi]
1005ae13:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005ae16:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1005ae1d:	00 00 00 
1005ae20:	f2 0f 58 c1          	addsd  xmm0,xmm1
1005ae24:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005ae28:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1005ae2f:	00 
1005ae30:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005ae36:	eb 2a                	jmp    0x1005ae62
1005ae38:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005ae3d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005ae41:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1005ae48:	76 18                	jbe    0x1005ae62
1005ae4a:	85 c9                	test   ecx,ecx
1005ae4c:	75 14                	jne    0x1005ae62
1005ae4e:	8b 06                	mov    eax,DWORD PTR [esi]
1005ae50:	8b ce                	mov    ecx,esi
1005ae52:	c7 86 40 01 00 00 02 	mov    DWORD PTR [esi+0x140],0x2
1005ae59:	00 00 00 
1005ae5c:	ff 90 78 01 00 00    	call   DWORD PTR [eax+0x178]
1005ae62:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1005ae68:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1005ae6b:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
1005ae70:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
1005ae75:	f3 0f 59 c0          	mulss  xmm0,xmm0
1005ae79:	f3 0f 59 c9          	mulss  xmm1,xmm1
1005ae7d:	f3 0f 58 c1          	addss  xmm0,xmm1
1005ae81:	0f 57 c9             	xorps  xmm1,xmm1
1005ae84:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005ae87:	66 0f 2e c8          	ucomisd xmm1,xmm0
1005ae8b:	77 06                	ja     0x1005ae93
1005ae8d:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1005ae91:	eb 05                	jmp    0x1005ae98
1005ae93:	e8 f8 0f 11 00       	call   0x1016be90
1005ae98:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
1005ae9f:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1005aea3:	f3 0f 11 44 24 10    	movss  DWORD PTR [esp+0x10],xmm0
1005aea9:	0f 85 fd 03 00 00    	jne    0x1005b2ac
1005aeaf:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1005aeb6:	0f 85 f0 03 00 00    	jne    0x1005b2ac
1005aebc:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
1005aec3:	0f 84 e3 03 00 00    	je     0x1005b2ac
1005aec9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005aece:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005aed2:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
1005aed9:	0f 86 cd 03 00 00    	jbe    0x1005b2ac
1005aedf:	8b cf                	mov    ecx,edi
1005aee1:	e8 ba ae 09 00       	call   0x100f5da0
1005aee6:	85 c0                	test   eax,eax
1005aee8:	0f 84 b5 00 00 00    	je     0x1005afa3
1005aeee:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1005aef5:	0f 85 a8 00 00 00    	jne    0x1005afa3
1005aefb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005af00:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005af04:	0f 2f 86 d4 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1d4]
1005af0b:	0f 86 92 00 00 00    	jbe    0x1005afa3
1005af11:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1005af18:	0f 85 01 01 00 00    	jne    0x1005b01f
1005af1e:	8b 06                	mov    eax,DWORD PTR [esi]
1005af20:	8b ce                	mov    ecx,esi
1005af22:	6a 00                	push   0x0
1005af24:	6a 01                	push   0x1
1005af26:	6a 10                	push   0x10
1005af28:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
1005af2f:	00 00 00 
1005af32:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005af38:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005af3e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005af41:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005af47:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005af4a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005af50:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005af56:	83 c4 04             	add    esp,0x4
1005af59:	50                   	push   eax
1005af5a:	e8 31 44 fb ff       	call   0x1000f390
1005af5f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005af64:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
1005af68:	f3 0f 10 54 24 14    	movss  xmm2,DWORD PTR [esp+0x14]
1005af6e:	0f 5a ca             	cvtps2pd xmm1,xmm2
1005af71:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005af75:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
1005af7c:	10 
1005af7d:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005af80:	f2 0f 58 c8          	addsd  xmm1,xmm0
1005af84:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1005af88:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1005af8f:	00 
1005af90:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005af95:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
1005af99:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
1005afa0:	00 
1005afa1:	eb 79                	jmp    0x1005b01c
1005afa3:	83 be 28 01 00 00 05 	cmp    DWORD PTR [esi+0x128],0x5
1005afaa:	75 73                	jne    0x1005b01f
1005afac:	8b 06                	mov    eax,DWORD PTR [esi]
1005afae:	8b ce                	mov    ecx,esi
1005afb0:	6a 00                	push   0x0
1005afb2:	6a 01                	push   0x1
1005afb4:	6a 11                	push   0x11
1005afb6:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005afbc:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005afc2:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005afc5:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005afcb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005afce:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005afd4:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005afda:	83 c4 04             	add    esp,0x4
1005afdd:	50                   	push   eax
1005afde:	e8 ad 43 fb ff       	call   0x1000f390
1005afe3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005afe8:	d9 5c 24 14          	fstp   DWORD PTR [esp+0x14]
1005afec:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [esp+0x14]
1005aff2:	0f 28 c1             	movaps xmm0,xmm1
1005aff5:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1005aff9:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1005b000:	00 
1005b001:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b006:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
1005b00a:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1005b011:	00 00 00 
1005b014:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
1005b01b:	00 
1005b01c:	83 c4 08             	add    esp,0x8
1005b01f:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
1005b025:	0f 57 c0             	xorps  xmm0,xmm0
1005b028:	0f 2f c8             	comiss xmm1,xmm0
1005b02b:	0f 86 c0 00 00 00    	jbe    0x1005b0f1
1005b031:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005b037:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005b03a:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1005b041:	00 04 00 
1005b044:	0f 84 a7 00 00 00    	je     0x1005b0f1
1005b04a:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1005b050:	83 f8 05             	cmp    eax,0x5
1005b053:	0f 84 98 00 00 00    	je     0x1005b0f1
1005b059:	83 f8 01             	cmp    eax,0x1
1005b05c:	0f 84 8f 00 00 00    	je     0x1005b0f1
1005b062:	8b 06                	mov    eax,DWORD PTR [esi]
1005b064:	8b ce                	mov    ecx,esi
1005b066:	6a 00                	push   0x0
1005b068:	6a 01                	push   0x1
1005b06a:	6a 0d                	push   0xd
1005b06c:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
1005b073:	00 00 00 
1005b076:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005b07c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005b082:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005b085:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005b08b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005b08e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005b094:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005b09a:	83 c4 04             	add    esp,0x4
1005b09d:	50                   	push   eax
1005b09e:	e8 ed 42 fb ff       	call   0x1000f390
1005b0a3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b0a8:	83 c4 08             	add    esp,0x8
1005b0ab:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
1005b0af:	f3 0f 10 54 24 0c    	movss  xmm2,DWORD PTR [esp+0xc]
1005b0b5:	0f 5a ca             	cvtps2pd xmm1,xmm2
1005b0b8:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005b0bc:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
1005b0c3:	10 
1005b0c4:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005b0c7:	f2 0f 58 c8          	addsd  xmm1,xmm0
1005b0cb:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1005b0cf:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
1005b0d5:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1005b0dc:	00 
1005b0dd:	0f 57 c0             	xorps  xmm0,xmm0
1005b0e0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b0e5:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
1005b0e9:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
1005b0f0:	00 
1005b0f1:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005b0f7:	8b f9                	mov    edi,ecx
1005b0f9:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1005b0fc:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
1005b103:	00 04 00 
1005b106:	0f 84 cf 00 00 00    	je     0x1005b1db
1005b10c:	0f 2f c8             	comiss xmm1,xmm0
1005b10f:	0f 86 c6 00 00 00    	jbe    0x1005b1db
1005b115:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1005b11b:	83 f8 05             	cmp    eax,0x5
1005b11e:	0f 84 b7 00 00 00    	je     0x1005b1db
1005b124:	83 f8 01             	cmp    eax,0x1
1005b127:	0f 85 ae 00 00 00    	jne    0x1005b1db
1005b12d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b132:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005b136:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1005b13d:	0f 86 98 00 00 00    	jbe    0x1005b1db
1005b143:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
1005b148:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
1005b14d:	f3 0f 59 c0          	mulss  xmm0,xmm0
1005b151:	f3 0f 59 c9          	mulss  xmm1,xmm1
1005b155:	f3 0f 58 c1          	addss  xmm0,xmm1
1005b159:	0f 57 c9             	xorps  xmm1,xmm1
1005b15c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005b15f:	66 0f 2e c8          	ucomisd xmm1,xmm0
1005b163:	77 06                	ja     0x1005b16b
1005b165:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1005b169:	eb 05                	jmp    0x1005b170
1005b16b:	e8 20 0d 11 00       	call   0x1016be90
1005b170:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1005b174:	0f 57 c9             	xorps  xmm1,xmm1
1005b177:	0f 2e c1             	ucomiss xmm0,xmm1
1005b17a:	9f                   	lahf
1005b17b:	f6 c4 44             	test   ah,0x44
1005b17e:	7b 5e                	jnp    0x1005b1de
1005b180:	8b 06                	mov    eax,DWORD PTR [esi]
1005b182:	8b ce                	mov    ecx,esi
1005b184:	6a 00                	push   0x0
1005b186:	6a 01                	push   0x1
1005b188:	6a 0e                	push   0xe
1005b18a:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005b190:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005b196:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005b199:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005b19f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005b1a2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005b1a8:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005b1ae:	83 c4 04             	add    esp,0x4
1005b1b1:	50                   	push   eax
1005b1b2:	e8 d9 41 fb ff       	call   0x1000f390
1005b1b7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b1bc:	83 c4 08             	add    esp,0x8
1005b1bf:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1005b1c5:	d9 5c 24 0c          	fstp   DWORD PTR [esp+0xc]
1005b1c9:	f3 0f 10 44 24 0c    	movss  xmm0,DWORD PTR [esp+0xc]
1005b1cf:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1005b1d3:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1005b1da:	00 
1005b1db:	0f 57 c9             	xorps  xmm1,xmm1
1005b1de:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1005b1e1:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1005b1e8:	00 04 00 
1005b1eb:	74 0b                	je     0x1005b1f8
1005b1ed:	0f 2f 4c 24 10       	comiss xmm1,DWORD PTR [esp+0x10]
1005b1f2:	0f 82 b4 00 00 00    	jb     0x1005b2ac
1005b1f8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b1fd:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005b201:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1005b208:	0f 86 9e 00 00 00    	jbe    0x1005b2ac
1005b20e:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1005b214:	83 f8 05             	cmp    eax,0x5
1005b217:	0f 84 8f 00 00 00    	je     0x1005b2ac
1005b21d:	83 f8 01             	cmp    eax,0x1
1005b220:	0f 85 86 00 00 00    	jne    0x1005b2ac
1005b226:	8b 06                	mov    eax,DWORD PTR [esi]
1005b228:	8b ce                	mov    ecx,esi
1005b22a:	6a 00                	push   0x0
1005b22c:	6a 01                	push   0x1
1005b22e:	6a 0f                	push   0xf
1005b230:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005b236:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005b23c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005b23f:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1005b245:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005b248:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005b24e:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1005b254:	83 c4 04             	add    esp,0x4
1005b257:	50                   	push   eax
1005b258:	e8 33 41 fb ff       	call   0x1000f390
1005b25d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b262:	dd d8                	fstp   st(0)
1005b264:	83 c4 08             	add    esp,0x8
1005b267:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005b26b:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005b26e:	f2 0f 58 05 00 99 1a 	addsd  xmm0,QWORD PTR ds:0x101a9900
1005b275:	10 
1005b276:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005b27a:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1005b281:	00 
1005b282:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005b287:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1005b28b:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005b28e:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1005b295:	00 00 00 
1005b298:	f2 0f 58 05 28 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e28
1005b29f:	10 
1005b2a0:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1005b2a4:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
1005b2ab:	00 
1005b2ac:	8b ce                	mov    ecx,esi
1005b2ae:	e8 ad 22 0c 00       	call   0x1011d560
1005b2b3:	5f                   	pop    edi
1005b2b4:	5e                   	pop    esi
1005b2b5:	8b e5                	mov    esp,ebp
1005b2b7:	5d                   	pop    ebp
1005b2b8:	c3                   	ret
