
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007abc0 <.text+0x79bc0>:
1007abc0:	55                   	push   ebp
1007abc1:	8b ec                	mov    ebp,esp
1007abc3:	83 e4 f8             	and    esp,0xfffffff8
1007abc6:	83 ec 08             	sub    esp,0x8
1007abc9:	56                   	push   esi
1007abca:	8b f1                	mov    esi,ecx
1007abcc:	57                   	push   edi
1007abcd:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1007abd3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007abd6:	f3 0f 10 48 24       	movss  xmm1,DWORD PTR [eax+0x24]
1007abdb:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
1007abe0:	f3 0f 59 c0          	mulss  xmm0,xmm0
1007abe4:	f3 0f 59 c9          	mulss  xmm1,xmm1
1007abe8:	f3 0f 58 c1          	addss  xmm0,xmm1
1007abec:	0f 57 c9             	xorps  xmm1,xmm1
1007abef:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007abf2:	66 0f 2e c8          	ucomisd xmm1,xmm0
1007abf6:	77 06                	ja     0x1007abfe
1007abf8:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1007abfc:	eb 05                	jmp    0x1007ac03
1007abfe:	e8 8d 12 0f 00       	call   0x1016be90
1007ac03:	83 be f0 01 00 00 00 	cmp    DWORD PTR [esi+0x1f0],0x0
1007ac0a:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1007ac0e:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
1007ac14:	0f 85 96 03 00 00    	jne    0x1007afb0
1007ac1a:	83 be 28 01 00 00 02 	cmp    DWORD PTR [esi+0x128],0x2
1007ac21:	0f 84 89 03 00 00    	je     0x1007afb0
1007ac27:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007ac2c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007ac30:	0f 2f 86 cc 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1cc]
1007ac37:	0f 86 73 03 00 00    	jbe    0x1007afb0
1007ac3d:	8b cf                	mov    ecx,edi
1007ac3f:	e8 5c b1 07 00       	call   0x100f5da0
1007ac44:	8b 8e 28 01 00 00    	mov    ecx,DWORD PTR [esi+0x128]
1007ac4a:	85 c0                	test   eax,eax
1007ac4c:	0f 84 8c 00 00 00    	je     0x1007acde
1007ac52:	85 c9                	test   ecx,ecx
1007ac54:	0f 85 fc 00 00 00    	jne    0x1007ad56
1007ac5a:	8b 06                	mov    eax,DWORD PTR [esi]
1007ac5c:	51                   	push   ecx
1007ac5d:	6a 01                	push   0x1
1007ac5f:	6a 06                	push   0x6
1007ac61:	8b ce                	mov    ecx,esi
1007ac63:	c7 86 28 01 00 00 05 	mov    DWORD PTR [esi+0x128],0x5
1007ac6a:	00 00 00 
1007ac6d:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007ac73:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007ac79:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007ac7c:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1007ac82:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007ac85:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007ac8b:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1007ac91:	83 c4 04             	add    esp,0x4
1007ac94:	50                   	push   eax
1007ac95:	e8 f6 46 f9 ff       	call   0x1000f390
1007ac9a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007ac9f:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
1007aca3:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
1007aca9:	0f 5a ca             	cvtps2pd xmm1,xmm2
1007acac:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007acb0:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
1007acb7:	10 
1007acb8:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007acbb:	f2 0f 58 c8          	addsd  xmm1,xmm0
1007acbf:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1007acc3:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1007acca:	00 
1007accb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007acd0:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
1007acd4:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
1007acdb:	00 
1007acdc:	eb 75                	jmp    0x1007ad53
1007acde:	83 f9 05             	cmp    ecx,0x5
1007ace1:	75 73                	jne    0x1007ad56
1007ace3:	8b 06                	mov    eax,DWORD PTR [esi]
1007ace5:	8b ce                	mov    ecx,esi
1007ace7:	6a 00                	push   0x0
1007ace9:	6a 01                	push   0x1
1007aceb:	6a 08                	push   0x8
1007aced:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007acf3:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007acf9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007acfc:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1007ad02:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007ad05:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007ad0b:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1007ad11:	83 c4 04             	add    esp,0x4
1007ad14:	50                   	push   eax
1007ad15:	e8 76 46 f9 ff       	call   0x1000f390
1007ad1a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007ad1f:	d9 5c 24 10          	fstp   DWORD PTR [esp+0x10]
1007ad23:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [esp+0x10]
1007ad29:	0f 28 c1             	movaps xmm0,xmm1
1007ad2c:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1007ad30:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1007ad37:	00 
1007ad38:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007ad3d:	f3 0f 58 08          	addss  xmm1,DWORD PTR [eax]
1007ad41:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1007ad48:	00 00 00 
1007ad4b:	f3 0f 11 8e d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm1
1007ad52:	00 
1007ad53:	83 c4 08             	add    esp,0x8
1007ad56:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
1007ad5c:	0f 57 c0             	xorps  xmm0,xmm0
1007ad5f:	0f 2f c8             	comiss xmm1,xmm0
1007ad62:	0f 86 c0 00 00 00    	jbe    0x1007ae28
1007ad68:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007ad6e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007ad71:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1007ad78:	00 04 00 
1007ad7b:	0f 84 a7 00 00 00    	je     0x1007ae28
1007ad81:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1007ad87:	83 f8 05             	cmp    eax,0x5
1007ad8a:	0f 84 98 00 00 00    	je     0x1007ae28
1007ad90:	83 f8 01             	cmp    eax,0x1
1007ad93:	0f 84 8f 00 00 00    	je     0x1007ae28
1007ad99:	8b 06                	mov    eax,DWORD PTR [esi]
1007ad9b:	8b ce                	mov    ecx,esi
1007ad9d:	6a 00                	push   0x0
1007ad9f:	6a 01                	push   0x1
1007ada1:	6a 06                	push   0x6
1007ada3:	c7 86 28 01 00 00 01 	mov    DWORD PTR [esi+0x128],0x1
1007adaa:	00 00 00 
1007adad:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007adb3:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007adb9:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007adbc:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1007adc2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007adc5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007adcb:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1007add1:	83 c4 04             	add    esp,0x4
1007add4:	50                   	push   eax
1007add5:	e8 b6 45 f9 ff       	call   0x1000f390
1007adda:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007addf:	83 c4 08             	add    esp,0x8
1007ade2:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
1007ade6:	f3 0f 10 54 24 08    	movss  xmm2,DWORD PTR [esp+0x8]
1007adec:	0f 5a ca             	cvtps2pd xmm1,xmm2
1007adef:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007adf3:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
1007adfa:	10 
1007adfb:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007adfe:	f2 0f 58 c8          	addsd  xmm1,xmm0
1007ae02:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
1007ae06:	f3 0f 10 4c 24 0c    	movss  xmm1,DWORD PTR [esp+0xc]
1007ae0c:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1007ae13:	00 
1007ae14:	0f 57 c0             	xorps  xmm0,xmm0
1007ae17:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007ae1c:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
1007ae20:	f3 0f 11 96 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm2
1007ae27:	00 
1007ae28:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1007ae2e:	8b f9                	mov    edi,ecx
1007ae30:	8b 51 04             	mov    edx,DWORD PTR [ecx+0x4]
1007ae33:	f7 82 a8 01 00 00 00 	test   DWORD PTR [edx+0x1a8],0x40000
1007ae3a:	00 04 00 
1007ae3d:	0f 84 cf 00 00 00    	je     0x1007af12
1007ae43:	0f 2f c8             	comiss xmm1,xmm0
1007ae46:	0f 86 c6 00 00 00    	jbe    0x1007af12
1007ae4c:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1007ae52:	83 f8 05             	cmp    eax,0x5
1007ae55:	0f 84 b7 00 00 00    	je     0x1007af12
1007ae5b:	83 f8 01             	cmp    eax,0x1
1007ae5e:	0f 85 ae 00 00 00    	jne    0x1007af12
1007ae64:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007ae69:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007ae6d:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1007ae74:	0f 86 98 00 00 00    	jbe    0x1007af12
1007ae7a:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
1007ae7f:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
1007ae84:	f3 0f 59 c0          	mulss  xmm0,xmm0
1007ae88:	f3 0f 59 c9          	mulss  xmm1,xmm1
1007ae8c:	f3 0f 58 c1          	addss  xmm0,xmm1
1007ae90:	0f 57 c9             	xorps  xmm1,xmm1
1007ae93:	0f 5a c0             	cvtps2pd xmm0,xmm0
1007ae96:	66 0f 2e c8          	ucomisd xmm1,xmm0
1007ae9a:	77 06                	ja     0x1007aea2
1007ae9c:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1007aea0:	eb 05                	jmp    0x1007aea7
1007aea2:	e8 e9 0f 0f 00       	call   0x1016be90
1007aea7:	f2 0f 5a c0          	cvtsd2ss xmm0,xmm0
1007aeab:	0f 57 c9             	xorps  xmm1,xmm1
1007aeae:	0f 2e c1             	ucomiss xmm0,xmm1
1007aeb1:	9f                   	lahf
1007aeb2:	f6 c4 44             	test   ah,0x44
1007aeb5:	7b 5e                	jnp    0x1007af15
1007aeb7:	8b 06                	mov    eax,DWORD PTR [esi]
1007aeb9:	8b ce                	mov    ecx,esi
1007aebb:	6a 00                	push   0x0
1007aebd:	6a 01                	push   0x1
1007aebf:	6a 07                	push   0x7
1007aec1:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007aec7:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007aecd:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007aed0:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1007aed6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007aed9:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007aedf:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1007aee5:	83 c4 04             	add    esp,0x4
1007aee8:	50                   	push   eax
1007aee9:	e8 a2 44 f9 ff       	call   0x1000f390
1007aeee:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007aef3:	83 c4 08             	add    esp,0x8
1007aef6:	8b be 60 01 00 00    	mov    edi,DWORD PTR [esi+0x160]
1007aefc:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
1007af00:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [esp+0x8]
1007af06:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1007af0a:	f3 0f 11 86 2c 01 00 	movss  DWORD PTR [esi+0x12c],xmm0
1007af11:	00 
1007af12:	0f 57 c9             	xorps  xmm1,xmm1
1007af15:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007af18:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1007af1f:	00 04 00 
1007af22:	74 0b                	je     0x1007af2f
1007af24:	0f 2f 4c 24 0c       	comiss xmm1,DWORD PTR [esp+0xc]
1007af29:	0f 82 81 00 00 00    	jb     0x1007afb0
1007af2f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007af34:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007af38:	0f 2f 86 2c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x12c]
1007af3f:	76 6f                	jbe    0x1007afb0
1007af41:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
1007af47:	83 f8 05             	cmp    eax,0x5
1007af4a:	74 64                	je     0x1007afb0
1007af4c:	83 f8 01             	cmp    eax,0x1
1007af4f:	75 5f                	jne    0x1007afb0
1007af51:	8b 06                	mov    eax,DWORD PTR [esi]
1007af53:	8b ce                	mov    ecx,esi
1007af55:	6a 00                	push   0x0
1007af57:	6a 01                	push   0x1
1007af59:	6a 08                	push   0x8
1007af5b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1007af61:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1007af67:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007af6a:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1007af70:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007af73:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007af79:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1007af7f:	83 c4 04             	add    esp,0x4
1007af82:	50                   	push   eax
1007af83:	e8 08 44 f9 ff       	call   0x1000f390
1007af88:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007af8d:	83 c4 08             	add    esp,0x8
1007af90:	d9 5c 24 08          	fstp   DWORD PTR [esp+0x8]
1007af94:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [esp+0x8]
1007af9a:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1007af9e:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1007afa5:	00 00 00 
1007afa8:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
1007afaf:	00 
1007afb0:	8b ce                	mov    ecx,esi
1007afb2:	e8 a9 25 0a 00       	call   0x1011d560
1007afb7:	5f                   	pop    edi
1007afb8:	5e                   	pop    esi
1007afb9:	8b e5                	mov    esp,ebp
1007afbb:	5d                   	pop    ebp
1007afbc:	c3                   	ret
