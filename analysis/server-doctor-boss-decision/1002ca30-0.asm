
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002ca30 <.text+0x2ba30>:
1002ca30:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002ca35:	56                   	push   esi
1002ca36:	8b f1                	mov    esi,ecx
1002ca38:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1002ca3c:	f3 0f 10 86 88 03 00 	movss  xmm0,DWORD PTR [esi+0x388]
1002ca43:	00 
1002ca44:	0f 2f c1             	comiss xmm0,xmm1
1002ca47:	0f 87 be 04 00 00    	ja     0x1002cf0b
1002ca4d:	80 be 84 03 00 00 00 	cmp    BYTE PTR [esi+0x384],0x0
1002ca54:	0f 85 b1 04 00 00    	jne    0x1002cf0b
1002ca5a:	f3 0f 10 86 7c 03 00 	movss  xmm0,DWORD PTR [esi+0x37c]
1002ca61:	00 
1002ca62:	0f 2f c1             	comiss xmm0,xmm1
1002ca65:	0f 87 a0 04 00 00    	ja     0x1002cf0b
1002ca6b:	57                   	push   edi
1002ca6c:	6a 02                	push   0x2
1002ca6e:	6a 00                	push   0x0
1002ca70:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002ca76:	6a 03                	push   0x3
1002ca78:	6a 01                	push   0x1
1002ca7a:	8b f8                	mov    edi,eax
1002ca7c:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002ca82:	b9 01 00 00 00       	mov    ecx,0x1
1002ca87:	83 c4 10             	add    esp,0x10
1002ca8a:	3b c1                	cmp    eax,ecx
1002ca8c:	0f 44 f9             	cmove  edi,ecx
1002ca8f:	80 be a4 03 00 00 00 	cmp    BYTE PTR [esi+0x3a4],0x0
1002ca96:	74 20                	je     0x1002cab8
1002ca98:	3b f9                	cmp    edi,ecx
1002ca9a:	75 1c                	jne    0x1002cab8
1002ca9c:	51                   	push   ecx
1002ca9d:	6a 00                	push   0x0
1002ca9f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002caa5:	83 c4 08             	add    esp,0x8
1002caa8:	85 c0                	test   eax,eax
1002caaa:	74 0c                	je     0x1002cab8
1002caac:	c6 86 a4 03 00 00 00 	mov    BYTE PTR [esi+0x3a4],0x0
1002cab3:	bf 02 00 00 00       	mov    edi,0x2
1002cab8:	8b 86 a0 03 00 00    	mov    eax,DWORD PTR [esi+0x3a0]
1002cabe:	83 f8 02             	cmp    eax,0x2
1002cac1:	0f 85 99 00 00 00    	jne    0x1002cb60
1002cac7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002cacc:	f3 0f 10 86 78 03 00 	movss  xmm0,DWORD PTR [esi+0x378]
1002cad3:	00 
1002cad4:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1002cad8:	0f 2f c1             	comiss xmm0,xmm1
1002cadb:	76 1a                	jbe    0x1002caf7
1002cadd:	0f 5a c1             	cvtps2pd xmm0,xmm1
1002cae0:	5f                   	pop    edi
1002cae1:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
1002cae8:	10 
1002cae9:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1002caed:	f3 0f 11 86 7c 03 00 	movss  DWORD PTR [esi+0x37c],xmm0
1002caf4:	00 
1002caf5:	5e                   	pop    esi
1002caf6:	c3                   	ret
1002caf7:	8b 86 70 03 00 00    	mov    eax,DWORD PTR [esi+0x370]
1002cafd:	48                   	dec    eax
1002cafe:	83 f8 03             	cmp    eax,0x3
1002cb01:	77 28                	ja     0x1002cb2b
1002cb03:	ff 24 85 10 cf 02 10 	jmp    DWORD PTR [eax*4+0x1002cf10]
1002cb0a:	68 a8 ce 1a 10       	push   0x101acea8
1002cb0f:	eb 13                	jmp    0x1002cb24
1002cb11:	68 e8 ce 1a 10       	push   0x101acee8
1002cb16:	eb 0c                	jmp    0x1002cb24
1002cb18:	68 38 cf 1a 10       	push   0x101acf38
1002cb1d:	eb 05                	jmp    0x1002cb24
1002cb1f:	68 88 cf 1a 10       	push   0x101acf88
1002cb24:	8b ce                	mov    ecx,esi
1002cb26:	e8 95 1d 00 00       	call   0x1002e8c0
1002cb2b:	83 ec 08             	sub    esp,0x8
1002cb2e:	c7 86 a0 03 00 00 00 	mov    DWORD PTR [esi+0x3a0],0x0
1002cb35:	00 00 00 
1002cb38:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x40200000
1002cb3f:	40 
1002cb40:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002cb47:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002cb4d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002cb52:	83 c4 08             	add    esp,0x8
1002cb55:	d8 00                	fadd   DWORD PTR [eax]
1002cb57:	5f                   	pop    edi
1002cb58:	d9 9e 7c 03 00 00    	fstp   DWORD PTR [esi+0x37c]
1002cb5e:	5e                   	pop    esi
1002cb5f:	c3                   	ret
1002cb60:	85 ff                	test   edi,edi
1002cb62:	75 11                	jne    0x1002cb75
1002cb64:	85 c0                	test   eax,eax
1002cb66:	75 0d                	jne    0x1002cb75
1002cb68:	a1 14 2e 22 10       	mov    eax,ds:0x10222e14
1002cb6d:	40                   	inc    eax
1002cb6e:	a3 14 2e 22 10       	mov    ds:0x10222e14,eax
1002cb73:	eb 05                	jmp    0x1002cb7a
1002cb75:	a1 14 2e 22 10       	mov    eax,ds:0x10222e14
1002cb7a:	53                   	push   ebx
1002cb7b:	83 f8 03             	cmp    eax,0x3
1002cb7e:	7c 53                	jl     0x1002cbd3
1002cb80:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002cb85:	bb 02 00 00 00       	mov    ebx,0x2
1002cb8a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002cb8e:	0f 5a c0             	cvtps2pd xmm0,xmm0
1002cb91:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
1002cb98:	10 
1002cb99:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1002cb9d:	f3 0f 11 86 7c 03 00 	movss  DWORD PTR [esi+0x37c],xmm0
1002cba4:	00 
1002cba5:	c7 05 14 2e 22 10 00 	mov    DWORD PTR ds:0x10222e14,0x0
1002cbac:	00 00 00 
1002cbaf:	83 be a0 03 00 00 02 	cmp    DWORD PTR [esi+0x3a0],0x2
1002cbb6:	0f 84 4d 03 00 00    	je     0x1002cf09
1002cbbc:	8b 86 70 03 00 00    	mov    eax,DWORD PTR [esi+0x370]
1002cbc2:	48                   	dec    eax
1002cbc3:	83 f8 03             	cmp    eax,0x3
1002cbc6:	0f 87 3d 03 00 00    	ja     0x1002cf09
1002cbcc:	ff 24 85 20 cf 02 10 	jmp    DWORD PTR [eax*4+0x1002cf20]
1002cbd3:	8b c7                	mov    eax,edi
1002cbd5:	8b df                	mov    ebx,edi
1002cbd7:	83 e8 00             	sub    eax,0x0
1002cbda:	74 12                	je     0x1002cbee
1002cbdc:	83 e8 01             	sub    eax,0x1
1002cbdf:	0f 84 40 01 00 00    	je     0x1002cd25
1002cbe5:	83 e8 01             	sub    eax,0x1
1002cbe8:	74 c5                	je     0x1002cbaf
1002cbea:	5b                   	pop    ebx
1002cbeb:	5f                   	pop    edi
1002cbec:	5e                   	pop    esi
1002cbed:	c3                   	ret
1002cbee:	8b 86 a0 03 00 00    	mov    eax,DWORD PTR [esi+0x3a0]
1002cbf4:	83 e8 00             	sub    eax,0x0
1002cbf7:	0f 84 da 02 00 00    	je     0x1002ced7
1002cbfd:	83 e8 01             	sub    eax,0x1
1002cc00:	0f 85 1f 01 00 00    	jne    0x1002cd25
1002cc06:	8b 86 70 03 00 00    	mov    eax,DWORD PTR [esi+0x370]
1002cc0c:	48                   	dec    eax
1002cc0d:	83 f8 03             	cmp    eax,0x3
1002cc10:	0f 87 0f 01 00 00    	ja     0x1002cd25
1002cc16:	ff 24 85 30 cf 02 10 	jmp    DWORD PTR [eax*4+0x1002cf30]
1002cc1d:	68 cc ce 1a 10       	push   0x101acecc
1002cc22:	8b ce                	mov    ecx,esi
1002cc24:	e8 97 1c 00 00       	call   0x1002e8c0
1002cc29:	c7 86 a0 03 00 00 00 	mov    DWORD PTR [esi+0x3a0],0x0
1002cc30:	00 00 00 
1002cc33:	83 ec 08             	sub    esp,0x8
1002cc36:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x40200000
1002cc3d:	40 
1002cc3e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002cc45:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002cc4b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002cc50:	83 c4 08             	add    esp,0x8
1002cc53:	d8 00                	fadd   DWORD PTR [eax]
1002cc55:	5b                   	pop    ebx
1002cc56:	5f                   	pop    edi
1002cc57:	d9 9e 7c 03 00 00    	fstp   DWORD PTR [esi+0x37c]
1002cc5d:	5e                   	pop    esi
1002cc5e:	c3                   	ret
1002cc5f:	68 0c cf 1a 10       	push   0x101acf0c
1002cc64:	8b ce                	mov    ecx,esi
1002cc66:	e8 55 1c 00 00       	call   0x1002e8c0
1002cc6b:	83 ec 08             	sub    esp,0x8
1002cc6e:	c7 86 a0 03 00 00 00 	mov    DWORD PTR [esi+0x3a0],0x0
1002cc75:	00 00 00 
1002cc78:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x40200000
1002cc7f:	40 
1002cc80:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002cc87:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002cc8d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002cc92:	83 c4 08             	add    esp,0x8
1002cc95:	d8 00                	fadd   DWORD PTR [eax]
1002cc97:	5b                   	pop    ebx
1002cc98:	5f                   	pop    edi
1002cc99:	d9 9e 7c 03 00 00    	fstp   DWORD PTR [esi+0x37c]
1002cc9f:	5e                   	pop    esi
1002cca0:	c3                   	ret
1002cca1:	68 5c cf 1a 10       	push   0x101acf5c
1002cca6:	8b ce                	mov    ecx,esi
1002cca8:	e8 13 1c 00 00       	call   0x1002e8c0
1002ccad:	83 ec 08             	sub    esp,0x8
1002ccb0:	c7 86 a0 03 00 00 00 	mov    DWORD PTR [esi+0x3a0],0x0
1002ccb7:	00 00 00 
1002ccba:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x40200000
1002ccc1:	40 
1002ccc2:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002ccc9:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002cccf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002ccd4:	83 c4 08             	add    esp,0x8
1002ccd7:	d8 00                	fadd   DWORD PTR [eax]
1002ccd9:	5b                   	pop    ebx
1002ccda:	5f                   	pop    edi
1002ccdb:	d9 9e 7c 03 00 00    	fstp   DWORD PTR [esi+0x37c]
1002cce1:	5e                   	pop    esi
1002cce2:	c3                   	ret
1002cce3:	68 ac cf 1a 10       	push   0x101acfac
1002cce8:	8b ce                	mov    ecx,esi
1002ccea:	e8 d1 1b 00 00       	call   0x1002e8c0
1002ccef:	83 ec 08             	sub    esp,0x8
1002ccf2:	c7 86 a0 03 00 00 00 	mov    DWORD PTR [esi+0x3a0],0x0
1002ccf9:	00 00 00 
1002ccfc:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x40200000
1002cd03:	40 
1002cd04:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002cd0b:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002cd11:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002cd16:	83 c4 08             	add    esp,0x8
1002cd19:	d8 00                	fadd   DWORD PTR [eax]
1002cd1b:	5b                   	pop    ebx
1002cd1c:	5f                   	pop    edi
1002cd1d:	d9 9e 7c 03 00 00    	fstp   DWORD PTR [esi+0x37c]
1002cd23:	5e                   	pop    esi
1002cd24:	c3                   	ret
1002cd25:	8b 86 a0 03 00 00    	mov    eax,DWORD PTR [esi+0x3a0]
1002cd2b:	8b df                	mov    ebx,edi
1002cd2d:	83 e8 00             	sub    eax,0x0
1002cd30:	74 0e                	je     0x1002cd40
1002cd32:	83 e8 01             	sub    eax,0x1
1002cd35:	0f 85 74 fe ff ff    	jne    0x1002cbaf
1002cd3b:	e9 f3 fe ff ff       	jmp    0x1002cc33
1002cd40:	8b 86 70 03 00 00    	mov    eax,DWORD PTR [esi+0x370]
1002cd46:	8b df                	mov    ebx,edi
1002cd48:	48                   	dec    eax
1002cd49:	83 f8 03             	cmp    eax,0x3
1002cd4c:	0f 87 5d fe ff ff    	ja     0x1002cbaf
1002cd52:	ff 24 85 40 cf 02 10 	jmp    DWORD PTR [eax*4+0x1002cf40]
1002cd59:	68 b4 ce 1a 10       	push   0x101aceb4
1002cd5e:	8b ce                	mov    ecx,esi
1002cd60:	e8 5b 1b 00 00       	call   0x1002e8c0
1002cd65:	89 be a0 03 00 00    	mov    DWORD PTR [esi+0x3a0],edi
1002cd6b:	e9 c3 fe ff ff       	jmp    0x1002cc33
1002cd70:	68 f4 ce 1a 10       	push   0x101acef4
1002cd75:	8b ce                	mov    ecx,esi
1002cd77:	e8 44 1b 00 00       	call   0x1002e8c0
1002cd7c:	89 be a0 03 00 00    	mov    DWORD PTR [esi+0x3a0],edi
1002cd82:	e9 ac fe ff ff       	jmp    0x1002cc33
1002cd87:	68 44 cf 1a 10       	push   0x101acf44
1002cd8c:	8b ce                	mov    ecx,esi
1002cd8e:	e8 2d 1b 00 00       	call   0x1002e8c0
1002cd93:	89 be a0 03 00 00    	mov    DWORD PTR [esi+0x3a0],edi
1002cd99:	e9 95 fe ff ff       	jmp    0x1002cc33
1002cd9e:	68 94 cf 1a 10       	push   0x101acf94
1002cda3:	8b ce                	mov    ecx,esi
1002cda5:	e8 16 1b 00 00       	call   0x1002e8c0
1002cdaa:	89 be a0 03 00 00    	mov    DWORD PTR [esi+0x3a0],edi
1002cdb0:	e9 7e fe ff ff       	jmp    0x1002cc33
1002cdb5:	68 d8 ce 1a 10       	push   0x101aced8
1002cdba:	8b ce                	mov    ecx,esi
1002cdbc:	e8 ff 1a 00 00       	call   0x1002e8c0
1002cdc1:	c7 86 70 03 00 00 02 	mov    DWORD PTR [esi+0x370],0x2
1002cdc8:	00 00 00 
1002cdcb:	e9 dd 00 00 00       	jmp    0x1002cead
1002cdd0:	6a 01                	push   0x1
1002cdd2:	6a 00                	push   0x0
1002cdd4:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002cdda:	83 c4 08             	add    esp,0x8
1002cddd:	8b ce                	mov    ecx,esi
1002cddf:	83 f8 01             	cmp    eax,0x1
1002cde2:	75 19                	jne    0x1002cdfd
1002cde4:	68 18 cf 1a 10       	push   0x101acf18
1002cde9:	e8 d2 1a 00 00       	call   0x1002e8c0
1002cdee:	c7 86 70 03 00 00 01 	mov    DWORD PTR [esi+0x370],0x1
1002cdf5:	00 00 00 
1002cdf8:	e9 b0 00 00 00       	jmp    0x1002cead
1002cdfd:	68 28 cf 1a 10       	push   0x101acf28
1002ce02:	e9 97 00 00 00       	jmp    0x1002ce9e
1002ce07:	6a 01                	push   0x1
1002ce09:	6a 00                	push   0x0
1002ce0b:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002ce11:	83 c4 08             	add    esp,0x8
1002ce14:	8b ce                	mov    ecx,esi
1002ce16:	83 f8 01             	cmp    eax,0x1
1002ce19:	75 3e                	jne    0x1002ce59
1002ce1b:	68 68 cf 1a 10       	push   0x101acf68
1002ce20:	e8 9b 1a 00 00       	call   0x1002e8c0
1002ce25:	89 9e a0 03 00 00    	mov    DWORD PTR [esi+0x3a0],ebx
1002ce2b:	c7 86 70 03 00 00 02 	mov    DWORD PTR [esi+0x370],0x2
1002ce32:	00 00 00 
1002ce35:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002ce3a:	5b                   	pop    ebx
1002ce3b:	5f                   	pop    edi
1002ce3c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002ce40:	0f 5a c0             	cvtps2pd xmm0,xmm0
1002ce43:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
1002ce4a:	10 
1002ce4b:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1002ce4f:	f3 0f 11 86 7c 03 00 	movss  DWORD PTR [esi+0x37c],xmm0
1002ce56:	00 
1002ce57:	5e                   	pop    esi
1002ce58:	c3                   	ret
1002ce59:	68 78 cf 1a 10       	push   0x101acf78
1002ce5e:	e8 5d 1a 00 00       	call   0x1002e8c0
1002ce63:	89 9e a0 03 00 00    	mov    DWORD PTR [esi+0x3a0],ebx
1002ce69:	c7 86 70 03 00 00 04 	mov    DWORD PTR [esi+0x370],0x4
1002ce70:	00 00 00 
1002ce73:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002ce78:	5b                   	pop    ebx
1002ce79:	5f                   	pop    edi
1002ce7a:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002ce7e:	0f 5a c0             	cvtps2pd xmm0,xmm0
1002ce81:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
1002ce88:	10 
1002ce89:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1002ce8d:	f3 0f 11 86 7c 03 00 	movss  DWORD PTR [esi+0x37c],xmm0
1002ce94:	00 
1002ce95:	5e                   	pop    esi
1002ce96:	c3                   	ret
1002ce97:	68 b8 cf 1a 10       	push   0x101acfb8
1002ce9c:	8b ce                	mov    ecx,esi
1002ce9e:	e8 1d 1a 00 00       	call   0x1002e8c0
1002cea3:	c7 86 70 03 00 00 03 	mov    DWORD PTR [esi+0x370],0x3
1002ceaa:	00 00 00 
1002cead:	89 9e a0 03 00 00    	mov    DWORD PTR [esi+0x3a0],ebx
1002ceb3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002ceb8:	5b                   	pop    ebx
1002ceb9:	5f                   	pop    edi
1002ceba:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1002cebe:	0f 5a c0             	cvtps2pd xmm0,xmm0
1002cec1:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
1002cec8:	10 
1002cec9:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1002cecd:	f3 0f 11 86 7c 03 00 	movss  DWORD PTR [esi+0x37c],xmm0
1002ced4:	00 
1002ced5:	5e                   	pop    esi
1002ced6:	c3                   	ret
1002ced7:	83 ec 08             	sub    esp,0x8
1002ceda:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x40200000
1002cee1:	40 
1002cee2:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002cee9:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002ceef:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002cef4:	83 c4 08             	add    esp,0x8
1002cef7:	d8 00                	fadd   DWORD PTR [eax]
1002cef9:	c7 86 a0 03 00 00 00 	mov    DWORD PTR [esi+0x3a0],0x0
1002cf00:	00 00 00 
1002cf03:	d9 9e 7c 03 00 00    	fstp   DWORD PTR [esi+0x37c]
1002cf09:	5b                   	pop    ebx
1002cf0a:	5f                   	pop    edi
1002cf0b:	5e                   	pop    esi
1002cf0c:	c3                   	ret
