
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10114a20 <.text+0x113a20>:
10114a20:	55                   	push   ebp
10114a21:	8b ec                	mov    ebp,esp
10114a23:	83 e4 f8             	and    esp,0xfffffff8
10114a26:	83 ec 38             	sub    esp,0x38
10114a29:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10114a2e:	56                   	push   esi
10114a2f:	57                   	push   edi
10114a30:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10114a33:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10114a39:	8b f9                	mov    edi,ecx
10114a3b:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
10114a3e:	03 82 cc 01 00 00    	add    eax,DWORD PTR [edx+0x1cc]
10114a44:	50                   	push   eax
10114a45:	6a 00                	push   0x0
10114a47:	e8 b4 3a 00 00       	call   0x10118500
10114a4c:	8b f0                	mov    esi,eax
10114a4e:	83 c4 0c             	add    esp,0xc
10114a51:	89 74 24 0c          	mov    DWORD PTR [esp+0xc],esi
10114a55:	85 f6                	test   esi,esi
10114a57:	0f 84 09 0a 00 00    	je     0x10115466
10114a5d:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
10114a61:	0f 84 ff 09 00 00    	je     0x10115466
10114a67:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10114a6a:	f6 81 a4 01 00 00 01 	test   BYTE PTR [ecx+0x1a4],0x1
10114a71:	74 2c                	je     0x10114a9f
10114a73:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10114a78:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10114a7b:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
10114a81:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
10114a87:	03 c1                	add    eax,ecx
10114a89:	50                   	push   eax
10114a8a:	8b 02                	mov    eax,DWORD PTR [edx]
10114a8c:	03 c1                	add    eax,ecx
10114a8e:	50                   	push   eax
10114a8f:	68 98 37 1e 10       	push   0x101e3798
10114a94:	6a 01                	push   0x1
10114a96:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10114a9c:	83 c4 10             	add    esp,0x10
10114a9f:	8b 8f dc 00 00 00    	mov    ecx,DWORD PTR [edi+0xdc]
10114aa5:	85 c9                	test   ecx,ecx
10114aa7:	0f 84 93 01 00 00    	je     0x10114c40
10114aad:	8b 87 e0 00 00 00    	mov    eax,DWORD PTR [edi+0xe0]
10114ab3:	83 e8 00             	sub    eax,0x0
10114ab6:	0f 84 aa 00 00 00    	je     0x10114b66
10114abc:	83 e8 01             	sub    eax,0x1
10114abf:	0f 85 7b 01 00 00    	jne    0x10114c40
10114ac5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114ac8:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10114acf:	74 45                	je     0x10114b16
10114ad1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114ad4:	83 ec 18             	sub    esp,0x18
10114ad7:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
10114adc:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114adf:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
10114ae5:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
10114aea:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114aed:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
10114af3:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10114af8:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114afb:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10114b00:	68 c0 37 1e 10       	push   0x101e37c0
10114b05:	6a 01                	push   0x1
10114b07:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10114b0d:	8b 8f dc 00 00 00    	mov    ecx,DWORD PTR [edi+0xdc]
10114b13:	83 c4 20             	add    esp,0x20
10114b16:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10114b1b:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10114b21:	03 c1                	add    eax,ecx
10114b23:	50                   	push   eax
10114b24:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10114b27:	8d 44 24 3c          	lea    eax,[esp+0x3c]
10114b2b:	57                   	push   edi
10114b2c:	50                   	push   eax
10114b2d:	e8 0e 37 fa ff       	call   0x100b8240
10114b32:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10114b35:	f3 0f 10 10          	movss  xmm2,DWORD PTR [eax]
10114b39:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
10114b3e:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10114b43:	f3 0f 58 51 08       	addss  xmm2,DWORD PTR [ecx+0x8]
10114b48:	f3 0f 58 49 0c       	addss  xmm1,DWORD PTR [ecx+0xc]
10114b4d:	f3 0f 58 41 10       	addss  xmm0,DWORD PTR [ecx+0x10]
10114b52:	0f 14 d1             	unpcklps xmm2,xmm1
10114b55:	f3 0f 11 44 24 40    	movss  DWORD PTR [esp+0x40],xmm0
10114b5b:	8b 44 24 40          	mov    eax,DWORD PTR [esp+0x40]
10114b5f:	66 0f d6 51 08       	movq   QWORD PTR [ecx+0x8],xmm2
10114b64:	eb 7c                	jmp    0x10114be2
10114b66:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114b69:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10114b70:	74 45                	je     0x10114bb7
10114b72:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114b75:	83 ec 18             	sub    esp,0x18
10114b78:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
10114b7d:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114b80:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
10114b86:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
10114b8b:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114b8e:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
10114b94:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10114b99:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114b9c:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10114ba1:	68 c0 37 1e 10       	push   0x101e37c0
10114ba6:	6a 01                	push   0x1
10114ba8:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10114bae:	8b 8f dc 00 00 00    	mov    ecx,DWORD PTR [edi+0xdc]
10114bb4:	83 c4 20             	add    esp,0x20
10114bb7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10114bbc:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10114bc2:	03 c1                	add    eax,ecx
10114bc4:	50                   	push   eax
10114bc5:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10114bc8:	8d 44 24 3c          	lea    eax,[esp+0x3c]
10114bcc:	57                   	push   edi
10114bcd:	50                   	push   eax
10114bce:	e8 3d 35 fa ff       	call   0x100b8110
10114bd3:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10114bd6:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
10114bda:	66 0f d6 41 08       	movq   QWORD PTR [ecx+0x8],xmm0
10114bdf:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10114be2:	89 41 10             	mov    DWORD PTR [ecx+0x10],eax
10114be5:	83 c4 10             	add    esp,0x10
10114be8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114beb:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10114bf2:	74 3f                	je     0x10114c33
10114bf4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114bf7:	83 ec 18             	sub    esp,0x18
10114bfa:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
10114bff:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114c02:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
10114c08:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
10114c0d:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114c10:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
10114c16:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10114c1b:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114c1e:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10114c23:	68 e4 37 1e 10       	push   0x101e37e4
10114c28:	6a 01                	push   0x1
10114c2a:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10114c30:	83 c4 20             	add    esp,0x20
10114c33:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114c36:	81 a0 a8 01 00 00 ff 	and    DWORD PTR [eax+0x1a8],0xfffffdff
10114c3d:	fd ff ff 
10114c40:	8b 8f e4 00 00 00    	mov    ecx,DWORD PTR [edi+0xe4]
10114c46:	85 c9                	test   ecx,ecx
10114c48:	0f 84 71 02 00 00    	je     0x10114ebf
10114c4e:	8b 87 e8 00 00 00    	mov    eax,DWORD PTR [edi+0xe8]
10114c54:	83 e8 00             	sub    eax,0x0
10114c57:	0f 84 78 01 00 00    	je     0x10114dd5
10114c5d:	83 e8 01             	sub    eax,0x1
10114c60:	0f 84 aa 00 00 00    	je     0x10114d10
10114c66:	83 e8 01             	sub    eax,0x1
10114c69:	0f 85 50 02 00 00    	jne    0x10114ebf
10114c6f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10114c74:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10114c7a:	03 c1                	add    eax,ecx
10114c7c:	50                   	push   eax
10114c7d:	8d 44 24 14          	lea    eax,[esp+0x14]
10114c81:	50                   	push   eax
10114c82:	e8 09 59 00 00       	call   0x1011a590
10114c87:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114c8a:	83 c4 08             	add    esp,0x8
10114c8d:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10114c94:	74 3f                	je     0x10114cd5
10114c96:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114c99:	83 ec 18             	sub    esp,0x18
10114c9c:	f3 0f 10 40 58       	movss  xmm0,DWORD PTR [eax+0x58]
10114ca1:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114ca4:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
10114caa:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
10114caf:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114cb2:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
10114cb8:	f3 0f 10 40 50       	movss  xmm0,DWORD PTR [eax+0x50]
10114cbd:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114cc0:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10114cc5:	68 18 38 1e 10       	push   0x101e3818
10114cca:	6a 01                	push   0x1
10114ccc:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10114cd2:	83 c4 20             	add    esp,0x20
10114cd5:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10114cd8:	f3 0f 10 51 50       	movss  xmm2,DWORD PTR [ecx+0x50]
10114cdd:	f3 0f 10 49 54       	movss  xmm1,DWORD PTR [ecx+0x54]
10114ce2:	f3 0f 10 41 58       	movss  xmm0,DWORD PTR [ecx+0x58]
10114ce7:	f3 0f 58 54 24 10    	addss  xmm2,DWORD PTR [esp+0x10]
10114ced:	f3 0f 58 4c 24 14    	addss  xmm1,DWORD PTR [esp+0x14]
10114cf3:	f3 0f 58 44 24 18    	addss  xmm0,DWORD PTR [esp+0x18]
10114cf9:	0f 14 d1             	unpcklps xmm2,xmm1
10114cfc:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
10114d02:	8b 44 24 30          	mov    eax,DWORD PTR [esp+0x30]
10114d06:	66 0f d6 51 50       	movq   QWORD PTR [ecx+0x50],xmm2
10114d0b:	e9 61 01 00 00       	jmp    0x10114e71
10114d10:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10114d15:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10114d1b:	03 87 ec 00 00 00    	add    eax,DWORD PTR [edi+0xec]
10114d21:	50                   	push   eax
10114d22:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10114d25:	8d 44 24 3c          	lea    eax,[esp+0x3c]
10114d29:	57                   	push   edi
10114d2a:	50                   	push   eax
10114d2b:	e8 10 35 fa ff       	call   0x100b8240
10114d30:	83 c4 10             	add    esp,0x10
10114d33:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
10114d37:	66 0f d6 44 24 10    	movq   QWORD PTR [esp+0x10],xmm0
10114d3d:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10114d40:	89 44 24 18          	mov    DWORD PTR [esp+0x18],eax
10114d44:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114d47:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10114d4e:	74 3f                	je     0x10114d8f
10114d50:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114d53:	83 ec 18             	sub    esp,0x18
10114d56:	f3 0f 10 40 58       	movss  xmm0,DWORD PTR [eax+0x58]
10114d5b:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114d5e:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
10114d64:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
10114d69:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114d6c:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
10114d72:	f3 0f 10 40 50       	movss  xmm0,DWORD PTR [eax+0x50]
10114d77:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114d7a:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10114d7f:	68 18 38 1e 10       	push   0x101e3818
10114d84:	6a 01                	push   0x1
10114d86:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10114d8c:	83 c4 20             	add    esp,0x20
10114d8f:	8d 44 24 10          	lea    eax,[esp+0x10]
10114d93:	50                   	push   eax
10114d94:	8d 44 24 38          	lea    eax,[esp+0x38]
10114d98:	50                   	push   eax
10114d99:	e8 32 5b 00 00       	call   0x1011a8d0
10114d9e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10114da1:	f3 0f 10 10          	movss  xmm2,DWORD PTR [eax]
10114da5:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
10114daa:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10114daf:	f3 0f 58 51 50       	addss  xmm2,DWORD PTR [ecx+0x50]
10114db4:	f3 0f 58 49 54       	addss  xmm1,DWORD PTR [ecx+0x54]
10114db9:	f3 0f 58 41 58       	addss  xmm0,DWORD PTR [ecx+0x58]
10114dbe:	0f 14 d1             	unpcklps xmm2,xmm1
10114dc1:	f3 0f 11 44 24 38    	movss  DWORD PTR [esp+0x38],xmm0
10114dc7:	8b 44 24 38          	mov    eax,DWORD PTR [esp+0x38]
10114dcb:	66 0f d6 51 50       	movq   QWORD PTR [ecx+0x50],xmm2
10114dd0:	e9 99 00 00 00       	jmp    0x10114e6e
10114dd5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10114dda:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10114de0:	03 c1                	add    eax,ecx
10114de2:	50                   	push   eax
10114de3:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10114de6:	8d 44 24 3c          	lea    eax,[esp+0x3c]
10114dea:	57                   	push   edi
10114deb:	50                   	push   eax
10114dec:	e8 4f 34 fa ff       	call   0x100b8240
10114df1:	83 c4 10             	add    esp,0x10
10114df4:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
10114df8:	66 0f d6 44 24 10    	movq   QWORD PTR [esp+0x10],xmm0
10114dfe:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10114e01:	89 44 24 18          	mov    DWORD PTR [esp+0x18],eax
10114e05:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114e08:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10114e0f:	74 3f                	je     0x10114e50
10114e11:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114e14:	83 ec 18             	sub    esp,0x18
10114e17:	f3 0f 10 40 58       	movss  xmm0,DWORD PTR [eax+0x58]
10114e1c:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114e1f:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
10114e25:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
10114e2a:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114e2d:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
10114e33:	f3 0f 10 40 50       	movss  xmm0,DWORD PTR [eax+0x50]
10114e38:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114e3b:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10114e40:	68 f4 37 1e 10       	push   0x101e37f4
10114e45:	6a 01                	push   0x1
10114e47:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10114e4d:	83 c4 20             	add    esp,0x20
10114e50:	8d 44 24 10          	lea    eax,[esp+0x10]
10114e54:	50                   	push   eax
10114e55:	8d 44 24 38          	lea    eax,[esp+0x38]
10114e59:	50                   	push   eax
10114e5a:	e8 71 5a 00 00       	call   0x1011a8d0
10114e5f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10114e62:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
10114e66:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
10114e6b:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10114e6e:	83 c4 08             	add    esp,0x8
10114e71:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
10114e74:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114e77:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10114e7e:	74 3f                	je     0x10114ebf
10114e80:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114e83:	83 ec 18             	sub    esp,0x18
10114e86:	f3 0f 10 40 58       	movss  xmm0,DWORD PTR [eax+0x58]
10114e8b:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114e8e:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
10114e94:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
10114e99:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114e9c:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
10114ea2:	f3 0f 10 40 50       	movss  xmm0,DWORD PTR [eax+0x50]
10114ea7:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114eaa:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10114eaf:	68 e4 37 1e 10       	push   0x101e37e4
10114eb4:	6a 01                	push   0x1
10114eb6:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10114ebc:	83 c4 20             	add    esp,0x20
10114ebf:	8b 8f ec 00 00 00    	mov    ecx,DWORD PTR [edi+0xec]
10114ec5:	85 c9                	test   ecx,ecx
10114ec7:	0f 84 15 04 00 00    	je     0x101152e2
10114ecd:	8b 87 f0 00 00 00    	mov    eax,DWORD PTR [edi+0xf0]
10114ed3:	83 f8 03             	cmp    eax,0x3
10114ed6:	0f 87 06 04 00 00    	ja     0x101152e2
10114edc:	ff 24 85 70 54 11 10 	jmp    DWORD PTR [eax*4+0x10115470]
10114ee3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114ee6:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10114eed:	74 45                	je     0x10114f34
10114eef:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114ef2:	83 ec 18             	sub    esp,0x18
10114ef5:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
10114efa:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114efd:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
10114f03:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
10114f08:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114f0b:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
10114f11:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
10114f16:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114f19:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10114f1e:	68 3c 38 1e 10       	push   0x101e383c
10114f23:	6a 01                	push   0x1
10114f25:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10114f2b:	8b 8f ec 00 00 00    	mov    ecx,DWORD PTR [edi+0xec]
10114f31:	83 c4 20             	add    esp,0x20
10114f34:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10114f39:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10114f3f:	03 c1                	add    eax,ecx
10114f41:	50                   	push   eax
10114f42:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10114f45:	8d 44 24 3c          	lea    eax,[esp+0x3c]
10114f49:	57                   	push   edi
10114f4a:	50                   	push   eax
10114f4b:	e8 f0 32 fa ff       	call   0x100b8240
10114f50:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10114f53:	83 c4 10             	add    esp,0x10
10114f56:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
10114f5a:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
10114f5f:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10114f62:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10114f65:	e9 2d 03 00 00       	jmp    0x10115297
10114f6a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114f6d:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10114f74:	74 45                	je     0x10114fbb
10114f76:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114f79:	83 ec 18             	sub    esp,0x18
10114f7c:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
10114f81:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114f84:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
10114f8a:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
10114f8f:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114f92:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
10114f98:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
10114f9d:	0f 5a c0             	cvtps2pd xmm0,xmm0
10114fa0:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10114fa5:	68 3c 38 1e 10       	push   0x101e383c
10114faa:	6a 01                	push   0x1
10114fac:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10114fb2:	8b 8f ec 00 00 00    	mov    ecx,DWORD PTR [edi+0xec]
10114fb8:	83 c4 20             	add    esp,0x20
10114fbb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10114fc0:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10114fc6:	03 c1                	add    eax,ecx
10114fc8:	50                   	push   eax
10114fc9:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10114fcc:	8d 44 24 3c          	lea    eax,[esp+0x3c]
10114fd0:	57                   	push   edi
10114fd1:	50                   	push   eax
10114fd2:	e8 69 32 fa ff       	call   0x100b8240
10114fd7:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10114fda:	83 c4 10             	add    esp,0x10
10114fdd:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
10114fe2:	f3 0f 10 51 20       	movss  xmm2,DWORD PTR [ecx+0x20]
10114fe7:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10114fec:	f3 0f 58 10          	addss  xmm2,DWORD PTR [eax]
10114ff0:	f3 0f 58 49 24       	addss  xmm1,DWORD PTR [ecx+0x24]
10114ff5:	f3 0f 58 41 28       	addss  xmm0,DWORD PTR [ecx+0x28]
10114ffa:	0f 14 d1             	unpcklps xmm2,xmm1
10114ffd:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
10115003:	8b 44 24 30          	mov    eax,DWORD PTR [esp+0x30]
10115007:	66 0f d6 51 20       	movq   QWORD PTR [ecx+0x20],xmm2
1011500c:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1011500f:	e9 83 02 00 00       	jmp    0x10115297
10115014:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10115019:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011501f:	03 c1                	add    eax,ecx
10115021:	50                   	push   eax
10115022:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10115025:	8d 44 24 3c          	lea    eax,[esp+0x3c]
10115029:	57                   	push   edi
1011502a:	50                   	push   eax
1011502b:	e8 10 32 fa ff       	call   0x100b8240
10115030:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
10115034:	66 0f d6 44 24 20    	movq   QWORD PTR [esp+0x20],xmm0
1011503a:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
1011503d:	89 44 24 28          	mov    DWORD PTR [esp+0x28],eax
10115041:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10115044:	83 c0 20             	add    eax,0x20
10115047:	50                   	push   eax
10115048:	8d 44 24 48          	lea    eax,[esp+0x48]
1011504c:	50                   	push   eax
1011504d:	e8 7e 58 00 00       	call   0x1011a8d0
10115052:	8b f0                	mov    esi,eax
10115054:	8d 44 24 28          	lea    eax,[esp+0x28]
10115058:	50                   	push   eax
10115059:	8d 44 24 44          	lea    eax,[esp+0x44]
1011505d:	50                   	push   eax
1011505e:	e8 6d 58 00 00       	call   0x1011a8d0
10115063:	f3 0f 10 66 04       	movss  xmm4,DWORD PTR [esi+0x4]
10115068:	f3 0f 10 5e 08       	movss  xmm3,DWORD PTR [esi+0x8]
1011506d:	f3 0f 10 06          	movss  xmm0,DWORD PTR [esi]
10115071:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
10115076:	f3 0f 10 50 08       	movss  xmm2,DWORD PTR [eax+0x8]
1011507b:	f3 0f 58 e1          	addss  xmm4,xmm1
1011507f:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10115083:	f3 0f 58 d3          	addss  xmm2,xmm3
10115087:	8d 44 24 3c          	lea    eax,[esp+0x3c]
1011508b:	50                   	push   eax
1011508c:	f3 0f 11 64 24 44    	movss  DWORD PTR [esp+0x44],xmm4
10115092:	f3 0f 11 44 24 40    	movss  DWORD PTR [esp+0x40],xmm0
10115098:	f3 0f 11 54 24 48    	movss  DWORD PTR [esp+0x48],xmm2
1011509e:	e8 7d 42 00 00       	call   0x10119320
101150a3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101150a6:	83 c4 24             	add    esp,0x24
101150a9:	8b 74 24 0c          	mov    esi,DWORD PTR [esp+0xc]
101150ad:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
101150b4:	74 3f                	je     0x101150f5
101150b6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101150b9:	83 ec 18             	sub    esp,0x18
101150bc:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
101150c1:	0f 5a c0             	cvtps2pd xmm0,xmm0
101150c4:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
101150ca:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
101150cf:	0f 5a c0             	cvtps2pd xmm0,xmm0
101150d2:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
101150d8:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
101150dd:	0f 5a c0             	cvtps2pd xmm0,xmm0
101150e0:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101150e5:	68 60 38 1e 10       	push   0x101e3860
101150ea:	6a 01                	push   0x1
101150ec:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101150f2:	83 c4 20             	add    esp,0x20
101150f5:	8b 76 04             	mov    esi,DWORD PTR [esi+0x4]
101150f8:	f3 0f 10 4e 24       	movss  xmm1,DWORD PTR [esi+0x24]
101150fd:	f3 0f 10 56 20       	movss  xmm2,DWORD PTR [esi+0x20]
10115102:	f3 0f 10 46 28       	movss  xmm0,DWORD PTR [esi+0x28]
10115107:	f3 0f 59 d2          	mulss  xmm2,xmm2
1011510b:	f3 0f 59 c9          	mulss  xmm1,xmm1
1011510f:	f3 0f 59 c0          	mulss  xmm0,xmm0
10115113:	f3 0f 58 d1          	addss  xmm2,xmm1
10115117:	0f 57 c9             	xorps  xmm1,xmm1
1011511a:	f3 0f 58 d0          	addss  xmm2,xmm0
1011511e:	0f 5a c2             	cvtps2pd xmm0,xmm2
10115121:	66 0f 2e c8          	ucomisd xmm1,xmm0
10115125:	77 06                	ja     0x1011512d
10115127:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1011512b:	eb 05                	jmp    0x10115132
1011512d:	e8 5e 6d 05 00       	call   0x1016be90
10115132:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10115137:	0f 57 d2             	xorps  xmm2,xmm2
1011513a:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
1011513e:	0f 28 da             	movaps xmm3,xmm2
10115141:	f3 0f 59 58 28       	mulss  xmm3,DWORD PTR [eax+0x28]
10115146:	e9 0d 01 00 00       	jmp    0x10115258
1011514b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10115150:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10115156:	03 c1                	add    eax,ecx
10115158:	50                   	push   eax
10115159:	8d 44 24 14          	lea    eax,[esp+0x14]
1011515d:	50                   	push   eax
1011515e:	e8 2d 54 00 00       	call   0x1011a590
10115163:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10115166:	83 c0 20             	add    eax,0x20
10115169:	50                   	push   eax
1011516a:	8d 44 24 40          	lea    eax,[esp+0x40]
1011516e:	50                   	push   eax
1011516f:	e8 5c 57 00 00       	call   0x1011a8d0
10115174:	f3 0f 10 44 24 20    	movss  xmm0,DWORD PTR [esp+0x20]
1011517a:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1011517e:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
10115183:	f3 0f 10 50 08       	movss  xmm2,DWORD PTR [eax+0x8]
10115188:	8d 44 24 2c          	lea    eax,[esp+0x2c]
1011518c:	50                   	push   eax
1011518d:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
10115193:	f3 0f 10 44 24 28    	movss  xmm0,DWORD PTR [esp+0x28]
10115199:	f3 0f 58 c1          	addss  xmm0,xmm1
1011519d:	f3 0f 11 44 24 34    	movss  DWORD PTR [esp+0x34],xmm0
101151a3:	f3 0f 10 44 24 2c    	movss  xmm0,DWORD PTR [esp+0x2c]
101151a9:	f3 0f 58 c2          	addss  xmm0,xmm2
101151ad:	f3 0f 11 44 24 38    	movss  DWORD PTR [esp+0x38],xmm0
101151b3:	e8 68 41 00 00       	call   0x10119320
101151b8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101151bb:	83 c4 14             	add    esp,0x14
101151be:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
101151c5:	74 3f                	je     0x10115206
101151c7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101151ca:	83 ec 18             	sub    esp,0x18
101151cd:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
101151d2:	0f 5a c0             	cvtps2pd xmm0,xmm0
101151d5:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
101151db:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
101151e0:	0f 5a c0             	cvtps2pd xmm0,xmm0
101151e3:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
101151e9:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
101151ee:	0f 5a c0             	cvtps2pd xmm0,xmm0
101151f1:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101151f6:	68 60 38 1e 10       	push   0x101e3860
101151fb:	6a 01                	push   0x1
101151fd:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10115203:	83 c4 20             	add    esp,0x20
10115206:	8b 76 04             	mov    esi,DWORD PTR [esi+0x4]
10115209:	f3 0f 10 4e 24       	movss  xmm1,DWORD PTR [esi+0x24]
1011520e:	f3 0f 10 56 20       	movss  xmm2,DWORD PTR [esi+0x20]
10115213:	f3 0f 10 46 28       	movss  xmm0,DWORD PTR [esi+0x28]
10115218:	f3 0f 59 d2          	mulss  xmm2,xmm2
1011521c:	f3 0f 59 c9          	mulss  xmm1,xmm1
10115220:	f3 0f 59 c0          	mulss  xmm0,xmm0
10115224:	f3 0f 58 d1          	addss  xmm2,xmm1
10115228:	0f 57 c9             	xorps  xmm1,xmm1
1011522b:	f3 0f 58 d0          	addss  xmm2,xmm0
1011522f:	0f 5a c2             	cvtps2pd xmm0,xmm2
10115232:	66 0f 2e c8          	ucomisd xmm1,xmm0
10115236:	77 06                	ja     0x1011523e
10115238:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1011523c:	eb 05                	jmp    0x10115243
1011523e:	e8 4d 6c 05 00       	call   0x1016be90
10115243:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10115248:	0f 57 d2             	xorps  xmm2,xmm2
1011524b:	f2 0f 5a d0          	cvtsd2ss xmm2,xmm0
1011524f:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
10115254:	f3 0f 59 da          	mulss  xmm3,xmm2
10115258:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
1011525d:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
10115262:	f3 0f 59 c2          	mulss  xmm0,xmm2
10115266:	f3 0f 59 ca          	mulss  xmm1,xmm2
1011526a:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
10115270:	8b 44 24 30          	mov    eax,DWORD PTR [esp+0x30]
10115274:	0f 14 d9             	unpcklps xmm3,xmm1
10115277:	66 0f d6 5e 20       	movq   QWORD PTR [esi+0x20],xmm3
1011527c:	89 46 28             	mov    DWORD PTR [esi+0x28],eax
1011527f:	8b 74 24 0c          	mov    esi,DWORD PTR [esp+0xc]
10115283:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10115286:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1011528b:	0f 57 05 e0 13 1a 10 	xorps  xmm0,XMMWORD PTR ds:0x101a13e0
10115292:	f3 0f 11 40 28       	movss  DWORD PTR [eax+0x28],xmm0
10115297:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1011529a:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
101152a1:	74 3f                	je     0x101152e2
101152a3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101152a6:	83 ec 18             	sub    esp,0x18
101152a9:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
101152ae:	0f 5a c0             	cvtps2pd xmm0,xmm0
101152b1:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
101152b7:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
101152bc:	0f 5a c0             	cvtps2pd xmm0,xmm0
101152bf:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
101152c5:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
101152ca:	0f 5a c0             	cvtps2pd xmm0,xmm0
101152cd:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101152d2:	68 e4 37 1e 10       	push   0x101e37e4
101152d7:	6a 01                	push   0x1
101152d9:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101152df:	83 c4 20             	add    esp,0x20
101152e2:	8b 87 f8 00 00 00    	mov    eax,DWORD PTR [edi+0xf8]
101152e8:	83 e8 00             	sub    eax,0x0
101152eb:	0f 84 ab 00 00 00    	je     0x1011539c
101152f1:	83 e8 01             	sub    eax,0x1
101152f4:	0f 85 6c 01 00 00    	jne    0x10115466
101152fa:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101152ff:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10115305:	03 87 f4 00 00 00    	add    eax,DWORD PTR [edi+0xf4]
1011530b:	50                   	push   eax
1011530c:	8d 44 24 14          	lea    eax,[esp+0x14]
10115310:	50                   	push   eax
10115311:	e8 7a 52 00 00       	call   0x1011a590
10115316:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10115319:	83 c4 08             	add    esp,0x8
1011531c:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10115323:	74 3f                	je     0x10115364
10115325:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10115328:	83 ec 18             	sub    esp,0x18
1011532b:	f3 0f 10 40 64       	movss  xmm0,DWORD PTR [eax+0x64]
10115330:	0f 5a c0             	cvtps2pd xmm0,xmm0
10115333:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
10115339:	f3 0f 10 40 60       	movss  xmm0,DWORD PTR [eax+0x60]
1011533e:	0f 5a c0             	cvtps2pd xmm0,xmm0
10115341:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
10115347:	f3 0f 10 40 5c       	movss  xmm0,DWORD PTR [eax+0x5c]
1011534c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1011534f:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10115354:	68 88 38 1e 10       	push   0x101e3888
10115359:	6a 01                	push   0x1
1011535b:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10115361:	83 c4 20             	add    esp,0x20
10115364:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10115367:	f3 0f 10 54 24 10    	movss  xmm2,DWORD PTR [esp+0x10]
1011536d:	f3 0f 10 49 60       	movss  xmm1,DWORD PTR [ecx+0x60]
10115372:	f3 0f 10 41 64       	movss  xmm0,DWORD PTR [ecx+0x64]
10115377:	f3 0f 58 51 5c       	addss  xmm2,DWORD PTR [ecx+0x5c]
1011537c:	f3 0f 58 4c 24 14    	addss  xmm1,DWORD PTR [esp+0x14]
10115382:	f3 0f 58 44 24 18    	addss  xmm0,DWORD PTR [esp+0x18]
10115388:	0f 14 d1             	unpcklps xmm2,xmm1
1011538b:	f3 0f 11 44 24 30    	movss  DWORD PTR [esp+0x30],xmm0
10115391:	8b 44 24 30          	mov    eax,DWORD PTR [esp+0x30]
10115395:	66 0f d6 51 5c       	movq   QWORD PTR [ecx+0x5c],xmm2
1011539a:	eb 7c                	jmp    0x10115418
1011539c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101153a1:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
101153a7:	03 87 f4 00 00 00    	add    eax,DWORD PTR [edi+0xf4]
101153ad:	50                   	push   eax
101153ae:	8d 44 24 14          	lea    eax,[esp+0x14]
101153b2:	50                   	push   eax
101153b3:	e8 d8 51 00 00       	call   0x1011a590
101153b8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101153bb:	83 c4 08             	add    esp,0x8
101153be:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
101153c5:	74 3f                	je     0x10115406
101153c7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101153ca:	83 ec 18             	sub    esp,0x18
101153cd:	f3 0f 10 40 64       	movss  xmm0,DWORD PTR [eax+0x64]
101153d2:	0f 5a c0             	cvtps2pd xmm0,xmm0
101153d5:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
101153db:	f3 0f 10 40 60       	movss  xmm0,DWORD PTR [eax+0x60]
101153e0:	0f 5a c0             	cvtps2pd xmm0,xmm0
101153e3:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
101153e9:	f3 0f 10 40 5c       	movss  xmm0,DWORD PTR [eax+0x5c]
101153ee:	0f 5a c0             	cvtps2pd xmm0,xmm0
101153f1:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101153f6:	68 88 38 1e 10       	push   0x101e3888
101153fb:	6a 01                	push   0x1
101153fd:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10115403:	83 c4 20             	add    esp,0x20
10115406:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10115409:	f3 0f 7e 44 24 10    	movq   xmm0,QWORD PTR [esp+0x10]
1011540f:	66 0f d6 41 5c       	movq   QWORD PTR [ecx+0x5c],xmm0
10115414:	8b 44 24 18          	mov    eax,DWORD PTR [esp+0x18]
10115418:	89 41 64             	mov    DWORD PTR [ecx+0x64],eax
1011541b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1011541e:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10115425:	74 3f                	je     0x10115466
10115427:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011542a:	83 ec 18             	sub    esp,0x18
1011542d:	f3 0f 10 40 64       	movss  xmm0,DWORD PTR [eax+0x64]
10115432:	0f 5a c0             	cvtps2pd xmm0,xmm0
10115435:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
1011543b:	f3 0f 10 40 60       	movss  xmm0,DWORD PTR [eax+0x60]
10115440:	0f 5a c0             	cvtps2pd xmm0,xmm0
10115443:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
10115449:	f3 0f 10 40 5c       	movss  xmm0,DWORD PTR [eax+0x5c]
1011544e:	0f 5a c0             	cvtps2pd xmm0,xmm0
10115451:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10115456:	68 e4 37 1e 10       	push   0x101e37e4
1011545b:	6a 01                	push   0x1
1011545d:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10115463:	83 c4 20             	add    esp,0x20
10115466:	5f                   	pop    edi
10115467:	5e                   	pop    esi
10115468:	8b e5                	mov    esp,ebp
1011546a:	5d                   	pop    ebp
1011546b:	c2 10 00             	ret    0x10
