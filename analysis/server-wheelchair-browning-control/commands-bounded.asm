
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001ab68 <.text+0x19b68>:
1001ab68:	68 68 8a 1a 10       	push   0x101a8a68
1001ab6d:	57                   	push   edi
1001ab6e:	e8 2d 00 ff ff       	call   0x1000aba0
1001ab73:	83 c4 08             	add    esp,0x8
1001ab76:	85 c0                	test   eax,eax
1001ab78:	0f 84 ec 00 00 00    	je     0x1001ac6a
1001ab7e:	53                   	push   ebx
1001ab7f:	e8 5c 7a ff ff       	call   0x100125e0
1001ab84:	83 c4 04             	add    esp,0x4
1001ab87:	89 85 78 ff ff ff    	mov    DWORD PTR [ebp-0x88],eax
1001ab8d:	85 c0                	test   eax,eax
1001ab8f:	0f 84 ab 20 00 00    	je     0x1001cc40
1001ab95:	8b 80 2c 25 00 00    	mov    eax,DWORD PTR [eax+0x252c]
1001ab9b:	85 c0                	test   eax,eax
1001ab9d:	0f 84 9d 20 00 00    	je     0x1001cc40
1001aba3:	83 b8 68 01 00 00 14 	cmp    DWORD PTR [eax+0x168],0x14
1001abaa:	0f 85 90 20 00 00    	jne    0x1001cc40
1001abb0:	ff 70 04             	push   DWORD PTR [eax+0x4]
1001abb3:	e8 88 d8 ff ff       	call   0x10018440
1001abb8:	83 c4 04             	add    esp,0x4
1001abbb:	85 c0                	test   eax,eax
1001abbd:	0f 84 7d 20 00 00    	je     0x1001cc40
1001abc3:	6a 01                	push   0x1
1001abc5:	ff 15 94 30 22 10    	call   DWORD PTR ds:0x10223094
1001abcb:	50                   	push   eax
1001abcc:	e8 8d 09 15 00       	call   0x1016b55e
1001abd1:	6a 02                	push   0x2
1001abd3:	8b f0                	mov    esi,eax
1001abd5:	ff 15 94 30 22 10    	call   DWORD PTR ds:0x10223094
1001abdb:	50                   	push   eax
1001abdc:	e8 7d 09 15 00       	call   0x1016b55e
1001abe1:	6a 03                	push   0x3
1001abe3:	8b f8                	mov    edi,eax
1001abe5:	ff 15 94 30 22 10    	call   DWORD PTR ds:0x10223094
1001abeb:	50                   	push   eax
1001abec:	e8 6d 09 15 00       	call   0x1016b55e
1001abf1:	8b 8d 78 ff ff ff    	mov    ecx,DWORD PTR [ebp-0x88]
1001abf7:	8b d8                	mov    ebx,eax
1001abf9:	8b 89 2c 25 00 00    	mov    ecx,DWORD PTR [ecx+0x252c]
1001abff:	ff 71 04             	push   DWORD PTR [ecx+0x4]
1001ac02:	e8 f9 d8 ff ff       	call   0x10018500
1001ac07:	66 0f 6e c6          	movd   xmm0,esi
1001ac0b:	8b b5 78 ff ff ff    	mov    esi,DWORD PTR [ebp-0x88]
1001ac11:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1001ac14:	f3 0f 11 80 0c 02 00 	movss  DWORD PTR [eax+0x20c],xmm0
1001ac1b:	00 
1001ac1c:	8b 8e 2c 25 00 00    	mov    ecx,DWORD PTR [esi+0x252c]
1001ac22:	ff 71 04             	push   DWORD PTR [ecx+0x4]
1001ac25:	e8 d6 d8 ff ff       	call   0x10018500
1001ac2a:	66 0f 6e c7          	movd   xmm0,edi
1001ac2e:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1001ac31:	f3 0f 11 80 10 02 00 	movss  DWORD PTR [eax+0x210],xmm0
1001ac38:	00 
1001ac39:	8b 86 2c 25 00 00    	mov    eax,DWORD PTR [esi+0x252c]
1001ac3f:	ff 70 04             	push   DWORD PTR [eax+0x4]
1001ac42:	e8 b9 d8 ff ff       	call   0x10018500
1001ac47:	66 0f 6e c3          	movd   xmm0,ebx
1001ac4b:	83 c4 24             	add    esp,0x24
1001ac4e:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1001ac51:	f3 0f 11 80 14 02 00 	movss  DWORD PTR [eax+0x214],xmm0
1001ac58:	00 
1001ac59:	5f                   	pop    edi
1001ac5a:	5e                   	pop    esi
1001ac5b:	5b                   	pop    ebx
1001ac5c:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1001ac5f:	33 cd                	xor    ecx,ebp
1001ac61:	e8 4d 2f 12 00       	call   0x1013dbb3
1001ac66:	8b e5                	mov    esp,ebp
1001ac68:	5d                   	pop    ebp
1001ac69:	c3                   	ret
1001ac6a:	68 7c 8a 1a 10       	push   0x101a8a7c
1001ac6f:	57                   	push   edi
1001ac70:	e8 2b ff fe ff       	call   0x1000aba0
1001ac75:	83 c4 08             	add    esp,0x8
1001ac78:	85 c0                	test   eax,eax
1001ac7a:	0f 84 a2 01 00 00    	je     0x1001ae22
1001ac80:	53                   	push   ebx
1001ac81:	e8 5a 79 ff ff       	call   0x100125e0
1001ac86:	8b d8                	mov    ebx,eax
1001ac88:	83 c4 04             	add    esp,0x4
1001ac8b:	89 9d 78 ff ff ff    	mov    DWORD PTR [ebp-0x88],ebx
1001ac91:	85 db                	test   ebx,ebx
1001ac93:	0f 84 a7 1f 00 00    	je     0x1001cc40
1001ac99:	8b 83 2c 25 00 00    	mov    eax,DWORD PTR [ebx+0x252c]
1001ac9f:	85 c0                	test   eax,eax
1001aca1:	0f 84 99 1f 00 00    	je     0x1001cc40
1001aca7:	83 b8 68 01 00 00 14 	cmp    DWORD PTR [eax+0x168],0x14
1001acae:	0f 85 8c 1f 00 00    	jne    0x1001cc40
1001acb4:	ff 70 04             	push   DWORD PTR [eax+0x4]
1001acb7:	e8 84 d7 ff ff       	call   0x10018440
1001acbc:	8b f0                	mov    esi,eax
1001acbe:	83 c4 04             	add    esp,0x4
1001acc1:	85 f6                	test   esi,esi
1001acc3:	0f 84 77 1f 00 00    	je     0x1001cc40
1001acc9:	8b cb                	mov    ecx,ebx
1001accb:	e8 00 a2 0c 00       	call   0x100e4ed0
1001acd0:	85 c0                	test   eax,eax
1001acd2:	0f 85 68 1f 00 00    	jne    0x1001cc40
1001acd8:	8b 16                	mov    edx,DWORD PTR [esi]
1001acda:	8b ce                	mov    ecx,esi
1001acdc:	ff 92 d0 01 00 00    	call   DWORD PTR [edx+0x1d0]
1001ace2:	50                   	push   eax
1001ace3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001ace8:	83 ec 08             	sub    esp,0x8
1001aceb:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1001acef:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
1001acf5:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
1001acfc:	00 
1001acfd:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1001ad02:	e8 b9 12 10 00       	call   0x1011bfc0
1001ad07:	83 c4 0c             	add    esp,0xc
1001ad0a:	85 c0                	test   eax,eax
1001ad0c:	0f 84 2e 1f 00 00    	je     0x1001cc40
1001ad12:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
1001ad19:	75 10                	jne    0x1001ad2b
1001ad1b:	6b 86 68 01 00 00 2c 	imul   eax,DWORD PTR [esi+0x168],0x2c
1001ad22:	83 b8 90 18 23 10 00 	cmp    DWORD PTR [eax+0x10231890],0x0
1001ad29:	75 24                	jne    0x1001ad4f
1001ad2b:	6b 86 68 01 00 00 2c 	imul   eax,DWORD PTR [esi+0x168],0x2c
1001ad32:	83 b8 a4 18 23 10 ff 	cmp    DWORD PTR [eax+0x102318a4],0xffffffff
1001ad39:	75 1e                	jne    0x1001ad59
1001ad3b:	8b 06                	mov    eax,DWORD PTR [esi]
1001ad3d:	8b ce                	mov    ecx,esi
1001ad3f:	ff 90 68 01 00 00    	call   DWORD PTR [eax+0x168]
1001ad45:	83 bc 83 40 25 00 00 	cmp    DWORD PTR [ebx+eax*4+0x2540],0x0
1001ad4c:	00 
1001ad4d:	75 0a                	jne    0x1001ad59
1001ad4f:	c7 86 b8 01 00 00 01 	mov    DWORD PTR [esi+0x1b8],0x1
1001ad56:	00 00 00 
1001ad59:	6a 01                	push   0x1
1001ad5b:	ff 15 94 30 22 10    	call   DWORD PTR ds:0x10223094
1001ad61:	50                   	push   eax
1001ad62:	e8 f7 07 15 00       	call   0x1016b55e
1001ad67:	6a 02                	push   0x2
1001ad69:	8b f0                	mov    esi,eax
1001ad6b:	ff 15 94 30 22 10    	call   DWORD PTR ds:0x10223094
1001ad71:	50                   	push   eax
1001ad72:	e8 e7 07 15 00       	call   0x1016b55e
1001ad77:	6a 03                	push   0x3
1001ad79:	8b f8                	mov    edi,eax
1001ad7b:	ff 15 94 30 22 10    	call   DWORD PTR ds:0x10223094
1001ad81:	50                   	push   eax
1001ad82:	e8 d7 07 15 00       	call   0x1016b55e
1001ad87:	8b 8d 78 ff ff ff    	mov    ecx,DWORD PTR [ebp-0x88]
1001ad8d:	8b d8                	mov    ebx,eax
1001ad8f:	8b 89 2c 25 00 00    	mov    ecx,DWORD PTR [ecx+0x252c]
1001ad95:	ff 71 04             	push   DWORD PTR [ecx+0x4]
1001ad98:	e8 63 d7 ff ff       	call   0x10018500
1001ad9d:	66 0f 6e c6          	movd   xmm0,esi
1001ada1:	8b b5 78 ff ff ff    	mov    esi,DWORD PTR [ebp-0x88]
1001ada7:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1001adaa:	f3 0f 11 80 00 02 00 	movss  DWORD PTR [eax+0x200],xmm0
1001adb1:	00 
1001adb2:	8b 8e 2c 25 00 00    	mov    ecx,DWORD PTR [esi+0x252c]
1001adb8:	ff 71 04             	push   DWORD PTR [ecx+0x4]
1001adbb:	e8 40 d7 ff ff       	call   0x10018500
1001adc0:	66 0f 6e c7          	movd   xmm0,edi
1001adc4:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1001adc7:	f3 0f 11 80 04 02 00 	movss  DWORD PTR [eax+0x204],xmm0
1001adce:	00 
1001adcf:	8b 86 2c 25 00 00    	mov    eax,DWORD PTR [esi+0x252c]
1001add5:	ff 70 04             	push   DWORD PTR [eax+0x4]
1001add8:	e8 23 d7 ff ff       	call   0x10018500
1001addd:	66 0f 6e c3          	movd   xmm0,ebx
1001ade1:	83 c4 24             	add    esp,0x24
1001ade4:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1001ade7:	8b ce                	mov    ecx,esi
1001ade9:	f3 0f 11 80 08 02 00 	movss  DWORD PTR [eax+0x208],xmm0
1001adf0:	00 
1001adf1:	e8 ba b0 0d 00       	call   0x100f5eb0
1001adf6:	8b 86 2c 25 00 00    	mov    eax,DWORD PTR [esi+0x252c]
1001adfc:	ff 70 04             	push   DWORD PTR [eax+0x4]
1001adff:	e8 fc d6 ff ff       	call   0x10018500
1001ae04:	83 c4 04             	add    esp,0x4
1001ae07:	8b c8                	mov    ecx,eax
1001ae09:	8b 10                	mov    edx,DWORD PTR [eax]
1001ae0b:	ff 92 a4 01 00 00    	call   DWORD PTR [edx+0x1a4]
1001ae11:	5f                   	pop    edi
1001ae12:	5e                   	pop    esi
1001ae13:	5b                   	pop    ebx
1001ae14:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1001ae17:	33 cd                	xor    ecx,ebp
1001ae19:	e8 95 2d 12 00       	call   0x1013dbb3
1001ae1e:	8b e5                	mov    esp,ebp
1001ae20:	5d                   	pop    ebp
1001ae21:	c3                   	ret
1001ae22:	68 8c 8a 1a 10       	push   0x101a8a8c
1001ae27:	57                   	push   edi
1001ae28:	e8 73 fd fe ff       	call   0x1000aba0
1001ae2d:	83 c4 08             	add    esp,0x8
1001ae30:	85 c0                	test   eax,eax
1001ae32:	74 6d                	je     0x1001aea1
1001ae34:	53                   	push   ebx
1001ae35:	e8 a6 77 ff ff       	call   0x100125e0
1001ae3a:	8b f0                	mov    esi,eax
1001ae3c:	83 c4 04             	add    esp,0x4
1001ae3f:	85 f6                	test   esi,esi
1001ae41:	0f 84 f9 1d 00 00    	je     0x1001cc40
1001ae47:	8b 8e 2c 25 00 00    	mov    ecx,DWORD PTR [esi+0x252c]
1001ae4d:	85 c9                	test   ecx,ecx
1001ae4f:	0f 84 eb 1d 00 00    	je     0x1001cc40
1001ae55:	83 b9 68 01 00 00 14 	cmp    DWORD PTR [ecx+0x168],0x14
1001ae5c:	0f 85 de 1d 00 00    	jne    0x1001cc40
1001ae62:	ff 71 04             	push   DWORD PTR [ecx+0x4]
1001ae65:	e8 d6 d5 ff ff       	call   0x10018440
1001ae6a:	83 c4 04             	add    esp,0x4
1001ae6d:	85 c0                	test   eax,eax
1001ae6f:	0f 84 cb 1d 00 00    	je     0x1001cc40
1001ae75:	8b 86 2c 25 00 00    	mov    eax,DWORD PTR [esi+0x252c]
1001ae7b:	ff 70 04             	push   DWORD PTR [eax+0x4]
1001ae7e:	e8 7d d6 ff ff       	call   0x10018500
1001ae83:	83 c4 04             	add    esp,0x4
1001ae86:	8b c8                	mov    ecx,eax
1001ae88:	8b 10                	mov    edx,DWORD PTR [eax]
1001ae8a:	ff 92 c0 01 00 00    	call   DWORD PTR [edx+0x1c0]
1001ae90:	5f                   	pop    edi
1001ae91:	5e                   	pop    esi
1001ae92:	5b                   	pop    ebx
1001ae93:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1001ae96:	33 cd                	xor    ecx,ebp
1001ae98:	e8 16 2d 12 00       	call   0x1013dbb3
1001ae9d:	8b e5                	mov    esp,ebp
1001ae9f:	5d                   	pop    ebp
1001aea0:	c3                   	ret
