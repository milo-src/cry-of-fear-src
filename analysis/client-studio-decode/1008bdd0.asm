
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008bdd0 <.text+0x8add0>:
1008bdd0:	55                   	push   ebp
1008bdd1:	8b ec                	mov    ebp,esp
1008bdd3:	83 ec 0c             	sub    esp,0xc
1008bdd6:	8b 41 44             	mov    eax,DWORD PTR [ecx+0x44]
1008bdd9:	57                   	push   edi
1008bdda:	33 ff                	xor    edi,edi
1008bddc:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
1008bddf:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
1008bde5:	03 c8                	add    ecx,eax
1008bde7:	39 b8 94 00 00 00    	cmp    DWORD PTR [eax+0x94],edi
1008bded:	0f 8e 0d 02 00 00    	jle    0x1008c000
1008bdf3:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1008bdf6:	83 c1 08             	add    ecx,0x8
1008bdf9:	8b 55 14             	mov    edx,DWORD PTR [ebp+0x14]
1008bdfc:	f3 0f 10 65 08       	movss  xmm4,DWORD PTR [ebp+0x8]
1008be01:	2b d0                	sub    edx,eax
1008be03:	f3 0f 10 35 f0 cc 13 	movss  xmm6,DWORD PTR ds:0x1013ccf0
1008be0a:	10 
1008be0b:	f2 0f 10 3d c8 0a 15 	movsd  xmm7,QWORD PTR ds:0x10150ac8
1008be12:	10 
1008be13:	f2 0f 10 2d c0 ee 13 	movsd  xmm5,QWORD PTR ds:0x1013eec0
1008be1a:	10 
1008be1b:	53                   	push   ebx
1008be1c:	56                   	push   esi
1008be1d:	8b d8                	mov    ebx,eax
1008be1f:	89 55 fc             	mov    DWORD PTR [ebp-0x4],edx
1008be22:	8b 51 0c             	mov    edx,DWORD PTR [ecx+0xc]
1008be25:	8b 71 fc             	mov    esi,DWORD PTR [ecx-0x4]
1008be28:	83 fa 03             	cmp    edx,0x3
1008be2b:	0f 8f 37 01 00 00    	jg     0x1008bf68
1008be31:	f7 c6 00 80 00 00    	test   esi,0x8000
1008be37:	0f 84 b1 00 00 00    	je     0x1008beee
1008be3d:	0f b6 04 02          	movzx  eax,BYTE PTR [edx+eax*1]
1008be41:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1008be44:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
1008be47:	0f b6 14 02          	movzx  edx,BYTE PTR [edx+eax*1]
1008be4b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1008be4e:	2b c2                	sub    eax,edx
1008be50:	89 55 f8             	mov    DWORD PTR [ebp-0x8],edx
1008be53:	99                   	cdq
1008be54:	33 c2                	xor    eax,edx
1008be56:	2b c2                	sub    eax,edx
1008be58:	3d 80 00 00 00       	cmp    eax,0x80
1008be5d:	7e 52                	jle    0x1008beb1
1008be5f:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1008be62:	0f 57 c9             	xorps  xmm1,xmm1
1008be65:	0f 28 c6             	movaps xmm0,xmm6
1008be68:	f3 0f 5c c4          	subss  xmm0,xmm4
1008be6c:	0f b6 04 18          	movzx  eax,BYTE PTR [eax+ebx*1]
1008be70:	83 c0 80             	add    eax,0xffffff80
1008be73:	0f b6 c0             	movzx  eax,al
1008be76:	f3 0f 2a c8          	cvtsi2ss xmm1,eax
1008be7a:	0f b6 03             	movzx  eax,BYTE PTR [ebx]
1008be7d:	83 c0 80             	add    eax,0xffffff80
1008be80:	0f b6 c0             	movzx  eax,al
1008be83:	f3 0f 59 c8          	mulss  xmm1,xmm0
1008be87:	0f 57 c0             	xorps  xmm0,xmm0
1008be8a:	f3 0f 2a c0          	cvtsi2ss xmm0,eax
1008be8e:	f3 0f 59 c4          	mulss  xmm0,xmm4
1008be92:	f3 0f 58 c8          	addss  xmm1,xmm0
1008be96:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
1008be9a:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008be9d:	f3 0f 5c 0d 10 a3 14 	subss  xmm1,DWORD PTR ds:0x1014a310
1008bea4:	10 
1008bea5:	0f 5a d9             	cvtps2pd xmm3,xmm1
1008bea8:	f2 0f 59 df          	mulsd  xmm3,xmm7
1008beac:	e9 fa 00 00 00       	jmp    0x1008bfab
1008beb1:	0f 57 c0             	xorps  xmm0,xmm0
1008beb4:	0f 28 dd             	movaps xmm3,xmm5
1008beb7:	f3 0f 5a c4          	cvtss2sd xmm0,xmm4
1008bebb:	f2 0f 5c d8          	subsd  xmm3,xmm0
1008bebf:	0f 57 c0             	xorps  xmm0,xmm0
1008bec2:	f2 0f 2a 45 f8       	cvtsi2sd xmm0,DWORD PTR [ebp-0x8]
1008bec7:	f2 0f 59 d8          	mulsd  xmm3,xmm0
1008becb:	0f 57 c0             	xorps  xmm0,xmm0
1008bece:	f3 0f 2a 45 08       	cvtsi2ss xmm0,DWORD PTR [ebp+0x8]
1008bed3:	f3 0f 59 c4          	mulss  xmm0,xmm4
1008bed7:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008beda:	f2 0f 58 d8          	addsd  xmm3,xmm0
1008bede:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
1008bee2:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008bee5:	f2 0f 59 df          	mulsd  xmm3,xmm7
1008bee9:	e9 bd 00 00 00       	jmp    0x1008bfab
1008beee:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
1008bef1:	0f 57 c0             	xorps  xmm0,xmm0
1008bef4:	f3 0f 5a c4          	cvtss2sd xmm0,xmm4
1008bef8:	0f b6 04 02          	movzx  eax,BYTE PTR [edx+eax*1]
1008befc:	0f 28 cd             	movaps xmm1,xmm5
1008beff:	0f 28 d6             	movaps xmm2,xmm6
1008bf02:	f2 0f 5c c8          	subsd  xmm1,xmm0
1008bf06:	0f 28 dd             	movaps xmm3,xmm5
1008bf09:	0f 57 c0             	xorps  xmm0,xmm0
1008bf0c:	f2 0f 2a c0          	cvtsi2sd xmm0,eax
1008bf10:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1008bf13:	0f b6 04 02          	movzx  eax,BYTE PTR [edx+eax*1]
1008bf17:	f2 0f 59 c8          	mulsd  xmm1,xmm0
1008bf1b:	0f 57 c0             	xorps  xmm0,xmm0
1008bf1e:	f3 0f 2a c0          	cvtsi2ss xmm0,eax
1008bf22:	f3 0f 59 c4          	mulss  xmm0,xmm4
1008bf26:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008bf29:	f2 0f 58 c8          	addsd  xmm1,xmm0
1008bf2d:	0f 57 c0             	xorps  xmm0,xmm0
1008bf30:	f2 0f 5e 0d e0 68 14 	divsd  xmm1,QWORD PTR ds:0x101468e0
1008bf37:	10 
1008bf38:	f2 0f 5a c1          	cvtsd2ss xmm0,xmm1
1008bf3c:	0f 57 c9             	xorps  xmm1,xmm1
1008bf3f:	f3 0f 5f c8          	maxss  xmm1,xmm0
1008bf43:	0f 57 c0             	xorps  xmm0,xmm0
1008bf46:	f3 0f 5d d1          	minss  xmm2,xmm1
1008bf4a:	f3 0f 5a c2          	cvtss2sd xmm0,xmm2
1008bf4e:	f2 0f 5c d8          	subsd  xmm3,xmm0
1008bf52:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
1008bf56:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008bf59:	f2 0f 59 d8          	mulsd  xmm3,xmm0
1008bf5d:	f3 0f 10 41 04       	movss  xmm0,DWORD PTR [ecx+0x4]
1008bf62:	f3 0f 59 c2          	mulss  xmm0,xmm2
1008bf66:	eb 40                	jmp    0x1008bfa8
1008bf68:	0f b6 45 18          	movzx  eax,BYTE PTR [ebp+0x18]
1008bf6c:	0f 57 c0             	xorps  xmm0,xmm0
1008bf6f:	0f 28 ce             	movaps xmm1,xmm6
1008bf72:	0f 28 dd             	movaps xmm3,xmm5
1008bf75:	f2 0f 2a c0          	cvtsi2sd xmm0,eax
1008bf79:	f2 0f 59 05 08 c8 14 	mulsd  xmm0,QWORD PTR ds:0x1014c808
1008bf80:	10 
1008bf81:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008bf85:	f3 0f 5d c8          	minss  xmm1,xmm0
1008bf89:	0f 57 c0             	xorps  xmm0,xmm0
1008bf8c:	f3 0f 5a c1          	cvtss2sd xmm0,xmm1
1008bf90:	f2 0f 5c d8          	subsd  xmm3,xmm0
1008bf94:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
1008bf98:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008bf9b:	f2 0f 59 d8          	mulsd  xmm3,xmm0
1008bf9f:	f3 0f 10 41 04       	movss  xmm0,DWORD PTR [ecx+0x4]
1008bfa4:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008bfa8:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008bfab:	f2 0f 58 d8          	addsd  xmm3,xmm0
1008bfaf:	81 e6 ff 7f 00 00    	and    esi,0x7fff
1008bfb5:	4e                   	dec    esi
1008bfb6:	0f 57 c0             	xorps  xmm0,xmm0
1008bfb9:	f2 0f 5a c3          	cvtsd2ss xmm0,xmm3
1008bfbd:	83 fe 1f             	cmp    esi,0x1f
1008bfc0:	77 25                	ja     0x1008bfe7
1008bfc2:	0f b6 86 14 c0 08 10 	movzx  eax,BYTE PTR [esi+0x1008c014]
1008bfc9:	ff 24 85 08 c0 08 10 	jmp    DWORD PTR [eax*4+0x1008c008]
1008bfd0:	0f 5a c0             	cvtps2pd xmm0,xmm0
1008bfd3:	f2 0f 59 05 f0 e3 13 	mulsd  xmm0,QWORD PTR ds:0x1013e3f0
1008bfda:	10 
1008bfdb:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1008bfdf:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1008bfe2:	f3 0f 11 04 b8       	movss  DWORD PTR [eax+edi*4],xmm0
1008bfe7:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
1008bfea:	47                   	inc    edi
1008bfeb:	43                   	inc    ebx
1008bfec:	83 c1 18             	add    ecx,0x18
1008bfef:	3b b8 94 00 00 00    	cmp    edi,DWORD PTR [eax+0x94]
1008bff5:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1008bff8:	0f 8c 24 fe ff ff    	jl     0x1008be22
1008bffe:	5e                   	pop    esi
1008bfff:	5b                   	pop    ebx
1008c000:	5f                   	pop    edi
1008c001:	8b e5                	mov    esp,ebp
1008c003:	5d                   	pop    ebp
1008c004:	c2 14 00             	ret    0x14
