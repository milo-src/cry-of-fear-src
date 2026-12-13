
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10111c20 <.text+0x110c20>:
10111c20:	55                   	push   ebp
10111c21:	8b ec                	mov    ebp,esp
10111c23:	83 ec 30             	sub    esp,0x30
10111c26:	53                   	push   ebx
10111c27:	56                   	push   esi
10111c28:	57                   	push   edi
10111c29:	8b f9                	mov    edi,ecx
10111c2b:	89 7d fc             	mov    DWORD PTR [ebp-0x4],edi
10111c2e:	8d b7 ec 00 00 00    	lea    esi,[edi+0xec]
10111c34:	8b ce                	mov    ecx,esi
10111c36:	89 75 f4             	mov    DWORD PTR [ebp-0xc],esi
10111c39:	e8 42 5b f0 ff       	call   0x10017780
10111c3e:	85 c0                	test   eax,eax
10111c40:	0f 84 9e 0a 00 00    	je     0x101126e4
10111c46:	8d 9f f4 00 00 00    	lea    ebx,[edi+0xf4]
10111c4c:	8b cb                	mov    ecx,ebx
10111c4e:	e8 2d 5b f0 ff       	call   0x10017780
10111c53:	85 c0                	test   eax,eax
10111c55:	0f 84 89 0a 00 00    	je     0x101126e4
10111c5b:	8b 07                	mov    eax,DWORD PTR [edi]
10111c5d:	51                   	push   ecx
10111c5e:	8b cf                	mov    ecx,edi
10111c60:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10111c67:	ff 50 08             	call   DWORD PTR [eax+0x8]
10111c6a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10111c6d:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10111c74:	74 46                	je     0x10111cbc
10111c76:	8b cb                	mov    ecx,ebx
10111c78:	e8 23 5b f0 ff       	call   0x100177a0
10111c7d:	8b cb                	mov    ecx,ebx
10111c7f:	8b 70 04             	mov    esi,DWORD PTR [eax+0x4]
10111c82:	e8 19 5b f0 ff       	call   0x100177a0
10111c87:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10111c8d:	8b 50 04             	mov    edx,DWORD PTR [eax+0x4]
10111c90:	8b 81 98 00 00 00    	mov    eax,DWORD PTR [ecx+0x98]
10111c96:	03 86 d0 01 00 00    	add    eax,DWORD PTR [esi+0x1d0]
10111c9c:	50                   	push   eax
10111c9d:	8b 81 98 00 00 00    	mov    eax,DWORD PTR [ecx+0x98]
10111ca3:	03 02                	add    eax,DWORD PTR [edx]
10111ca5:	50                   	push   eax
10111ca6:	68 f4 39 1e 10       	push   0x101e39f4
10111cab:	6a 01                	push   0x1
10111cad:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10111cb3:	83 c4 10             	add    esp,0x10
10111cb6:	8d b7 ec 00 00 00    	lea    esi,[edi+0xec]
10111cbc:	8b 8f dc 00 00 00    	mov    ecx,DWORD PTR [edi+0xdc]
10111cc2:	85 c9                	test   ecx,ecx
10111cc4:	0f 84 50 05 00 00    	je     0x1011221a
10111cca:	8b 87 e0 00 00 00    	mov    eax,DWORD PTR [edi+0xe0]
10111cd0:	83 f8 04             	cmp    eax,0x4
10111cd3:	0f 87 41 05 00 00    	ja     0x1011221a
10111cd9:	ff 24 85 20 27 11 10 	jmp    DWORD PTR [eax*4+0x10112720]
10111ce0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10111ce3:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10111cea:	74 64                	je     0x10111d50
10111cec:	8b cb                	mov    ecx,ebx
10111cee:	e8 ad 5a f0 ff       	call   0x100177a0
10111cf3:	83 ec 08             	sub    esp,0x8
10111cf6:	8b cb                	mov    ecx,ebx
10111cf8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111cfb:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
10111d00:	0f 5a c0             	cvtps2pd xmm0,xmm0
10111d03:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10111d08:	e8 93 5a f0 ff       	call   0x100177a0
10111d0d:	83 ec 08             	sub    esp,0x8
10111d10:	8b cb                	mov    ecx,ebx
10111d12:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111d15:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
10111d1a:	0f 5a c0             	cvtps2pd xmm0,xmm0
10111d1d:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10111d22:	e8 79 5a f0 ff       	call   0x100177a0
10111d27:	83 ec 08             	sub    esp,0x8
10111d2a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111d2d:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10111d32:	0f 5a c0             	cvtps2pd xmm0,xmm0
10111d35:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10111d3a:	68 c0 37 1e 10       	push   0x101e37c0
10111d3f:	6a 01                	push   0x1
10111d41:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10111d47:	8b 8f dc 00 00 00    	mov    ecx,DWORD PTR [edi+0xdc]
10111d4d:	83 c4 20             	add    esp,0x20
10111d50:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10111d55:	83 ec 0c             	sub    esp,0xc
10111d58:	8b f4                	mov    esi,esp
10111d5a:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10111d60:	03 c1                	add    eax,ecx
10111d62:	8d 8f ec 00 00 00    	lea    ecx,[edi+0xec]
10111d68:	50                   	push   eax
10111d69:	e8 22 5a f0 ff       	call   0x10017790
10111d6e:	50                   	push   eax
10111d6f:	57                   	push   edi
10111d70:	56                   	push   esi
10111d71:	e8 9a 63 fa ff       	call   0x100b8110
10111d76:	83 c4 10             	add    esp,0x10
10111d79:	8b cb                	mov    ecx,ebx
10111d7b:	e8 10 5a f0 ff       	call   0x10017790
10111d80:	50                   	push   eax
10111d81:	e8 ca 27 fb ff       	call   0x100c4550
10111d86:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10111d89:	83 c4 10             	add    esp,0x10
10111d8c:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10111d93:	74 5e                	je     0x10111df3
10111d95:	8b cb                	mov    ecx,ebx
10111d97:	e8 04 5a f0 ff       	call   0x100177a0
10111d9c:	83 ec 08             	sub    esp,0x8
10111d9f:	8b cb                	mov    ecx,ebx
10111da1:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111da4:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
10111da9:	0f 5a c0             	cvtps2pd xmm0,xmm0
10111dac:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10111db1:	e8 ea 59 f0 ff       	call   0x100177a0
10111db6:	83 ec 08             	sub    esp,0x8
10111db9:	8b cb                	mov    ecx,ebx
10111dbb:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111dbe:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
10111dc3:	0f 5a c0             	cvtps2pd xmm0,xmm0
10111dc6:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10111dcb:	e8 d0 59 f0 ff       	call   0x100177a0
10111dd0:	83 ec 08             	sub    esp,0x8
10111dd3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111dd6:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10111ddb:	0f 5a c0             	cvtps2pd xmm0,xmm0
10111dde:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10111de3:	68 e4 37 1e 10       	push   0x101e37e4
10111de8:	6a 01                	push   0x1
10111dea:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10111df0:	83 c4 20             	add    esp,0x20
10111df3:	8b cb                	mov    ecx,ebx
10111df5:	e8 a6 59 f0 ff       	call   0x100177a0
10111dfa:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111dfd:	81 a0 a8 01 00 00 ff 	and    DWORD PTR [eax+0x1a8],0xfffffdff
10111e04:	fd ff ff 
10111e07:	e9 0e 04 00 00       	jmp    0x1011221a
10111e0c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10111e0f:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10111e16:	74 64                	je     0x10111e7c
10111e18:	8b cb                	mov    ecx,ebx
10111e1a:	e8 81 59 f0 ff       	call   0x100177a0
10111e1f:	83 ec 08             	sub    esp,0x8
10111e22:	8b cb                	mov    ecx,ebx
10111e24:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111e27:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
10111e2c:	0f 5a c0             	cvtps2pd xmm0,xmm0
10111e2f:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10111e34:	e8 67 59 f0 ff       	call   0x100177a0
10111e39:	83 ec 08             	sub    esp,0x8
10111e3c:	8b cb                	mov    ecx,ebx
10111e3e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111e41:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
10111e46:	0f 5a c0             	cvtps2pd xmm0,xmm0
10111e49:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10111e4e:	e8 4d 59 f0 ff       	call   0x100177a0
10111e53:	83 ec 08             	sub    esp,0x8
10111e56:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111e59:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10111e5e:	0f 5a c0             	cvtps2pd xmm0,xmm0
10111e61:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10111e66:	68 14 3a 1e 10       	push   0x101e3a14
10111e6b:	6a 01                	push   0x1
10111e6d:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10111e73:	8b 8f dc 00 00 00    	mov    ecx,DWORD PTR [edi+0xdc]
10111e79:	83 c4 20             	add    esp,0x20
10111e7c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10111e81:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10111e87:	03 c1                	add    eax,ecx
10111e89:	8b ce                	mov    ecx,esi
10111e8b:	50                   	push   eax
10111e8c:	e8 ff 58 f0 ff       	call   0x10017790
10111e91:	50                   	push   eax
10111e92:	8d 45 d0             	lea    eax,[ebp-0x30]
10111e95:	57                   	push   edi
10111e96:	50                   	push   eax
10111e97:	e8 a4 63 fa ff       	call   0x100b8240
10111e9c:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10111ea2:	83 c4 04             	add    esp,0x4
10111ea5:	8b f4                	mov    esi,esp
10111ea7:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10111eab:	f3 0f 10 41 04       	movss  xmm0,DWORD PTR [ecx+0x4]
10111eb0:	8b cb                	mov    ecx,ebx
10111eb2:	f3 0f 59 c8          	mulss  xmm1,xmm0
10111eb6:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
10111ebb:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
10111ec0:	f3 0f 59 c8          	mulss  xmm1,xmm0
10111ec4:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
10111ec9:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
10111ece:	f3 0f 59 c8          	mulss  xmm1,xmm0
10111ed2:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
10111ed7:	e8 c4 58 f0 ff       	call   0x100177a0
10111edc:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111edf:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
10111ee4:	f3 0f 10 48 10       	movss  xmm1,DWORD PTR [eax+0x10]
10111ee9:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10111eee:	f3 0f 58 55 fc       	addss  xmm2,DWORD PTR [ebp-0x4]
10111ef3:	f3 0f 58 4d f8       	addss  xmm1,DWORD PTR [ebp-0x8]
10111ef8:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
10111efd:	f3 0f 11 56 04       	movss  DWORD PTR [esi+0x4],xmm2
10111f02:	f3 0f 11 4e 08       	movss  DWORD PTR [esi+0x8],xmm1
10111f07:	f3 0f 11 06          	movss  DWORD PTR [esi],xmm0
10111f0b:	e9 69 fe ff ff       	jmp    0x10111d79
10111f10:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10111f13:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10111f1a:	74 64                	je     0x10111f80
10111f1c:	8b cb                	mov    ecx,ebx
10111f1e:	e8 7d 58 f0 ff       	call   0x100177a0
10111f23:	83 ec 08             	sub    esp,0x8
10111f26:	8b cb                	mov    ecx,ebx
10111f28:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111f2b:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
10111f30:	0f 5a c0             	cvtps2pd xmm0,xmm0
10111f33:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10111f38:	e8 63 58 f0 ff       	call   0x100177a0
10111f3d:	83 ec 08             	sub    esp,0x8
10111f40:	8b cb                	mov    ecx,ebx
10111f42:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111f45:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
10111f4a:	0f 5a c0             	cvtps2pd xmm0,xmm0
10111f4d:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10111f52:	e8 49 58 f0 ff       	call   0x100177a0
10111f57:	83 ec 08             	sub    esp,0x8
10111f5a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111f5d:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
10111f62:	0f 5a c0             	cvtps2pd xmm0,xmm0
10111f65:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10111f6a:	68 3c 38 1e 10       	push   0x101e383c
10111f6f:	6a 01                	push   0x1
10111f71:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10111f77:	8b 8f dc 00 00 00    	mov    ecx,DWORD PTR [edi+0xdc]
10111f7d:	83 c4 20             	add    esp,0x20
10111f80:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10111f85:	83 ec 0c             	sub    esp,0xc
10111f88:	8b f4                	mov    esi,esp
10111f8a:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10111f90:	03 c1                	add    eax,ecx
10111f92:	8d 8f ec 00 00 00    	lea    ecx,[edi+0xec]
10111f98:	50                   	push   eax
10111f99:	e8 f2 57 f0 ff       	call   0x10017790
10111f9e:	50                   	push   eax
10111f9f:	57                   	push   edi
10111fa0:	56                   	push   esi
10111fa1:	e8 9a 62 fa ff       	call   0x100b8240
10111fa6:	83 c4 10             	add    esp,0x10
10111fa9:	8b cb                	mov    ecx,ebx
10111fab:	e8 e0 57 f0 ff       	call   0x10017790
10111fb0:	50                   	push   eax
10111fb1:	e8 1a 2f fb ff       	call   0x100c4ed0
10111fb6:	e9 f2 01 00 00       	jmp    0x101121ad
10111fbb:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10111fbe:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10111fc5:	74 64                	je     0x1011202b
10111fc7:	8b cb                	mov    ecx,ebx
10111fc9:	e8 d2 57 f0 ff       	call   0x100177a0
10111fce:	83 ec 08             	sub    esp,0x8
10111fd1:	8b cb                	mov    ecx,ebx
10111fd3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111fd6:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
10111fdb:	0f 5a c0             	cvtps2pd xmm0,xmm0
10111fde:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10111fe3:	e8 b8 57 f0 ff       	call   0x100177a0
10111fe8:	83 ec 08             	sub    esp,0x8
10111feb:	8b cb                	mov    ecx,ebx
10111fed:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10111ff0:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
10111ff5:	0f 5a c0             	cvtps2pd xmm0,xmm0
10111ff8:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10111ffd:	e8 9e 57 f0 ff       	call   0x100177a0
10112002:	83 ec 08             	sub    esp,0x8
10112005:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10112008:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
1011200d:	0f 5a c0             	cvtps2pd xmm0,xmm0
10112010:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10112015:	68 38 3a 1e 10       	push   0x101e3a38
1011201a:	6a 01                	push   0x1
1011201c:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10112022:	8b 8f dc 00 00 00    	mov    ecx,DWORD PTR [edi+0xdc]
10112028:	83 c4 20             	add    esp,0x20
1011202b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10112030:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10112036:	03 c1                	add    eax,ecx
10112038:	8b ce                	mov    ecx,esi
1011203a:	50                   	push   eax
1011203b:	e8 50 57 f0 ff       	call   0x10017790
10112040:	50                   	push   eax
10112041:	8d 45 d0             	lea    eax,[ebp-0x30]
10112044:	57                   	push   edi
10112045:	50                   	push   eax
10112046:	e8 f5 61 fa ff       	call   0x100b8240
1011204b:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10112051:	83 c4 04             	add    esp,0x4
10112054:	8b f4                	mov    esi,esp
10112056:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1011205a:	f3 0f 10 41 04       	movss  xmm0,DWORD PTR [ecx+0x4]
1011205f:	8b cb                	mov    ecx,ebx
10112061:	f3 0f 59 c8          	mulss  xmm1,xmm0
10112065:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
1011206a:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
1011206f:	f3 0f 59 c8          	mulss  xmm1,xmm0
10112073:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
10112078:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
1011207d:	f3 0f 59 c8          	mulss  xmm1,xmm0
10112081:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
10112086:	e8 15 57 f0 ff       	call   0x100177a0
1011208b:	8b cb                	mov    ecx,ebx
1011208d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10112090:	f3 0f 10 50 24       	movss  xmm2,DWORD PTR [eax+0x24]
10112095:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
1011209a:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
1011209f:	f3 0f 58 55 f4       	addss  xmm2,DWORD PTR [ebp-0xc]
101120a4:	f3 0f 58 4d f8       	addss  xmm1,DWORD PTR [ebp-0x8]
101120a9:	f3 0f 58 45 fc       	addss  xmm0,DWORD PTR [ebp-0x4]
101120ae:	f3 0f 11 56 04       	movss  DWORD PTR [esi+0x4],xmm2
101120b3:	f3 0f 11 4e 08       	movss  DWORD PTR [esi+0x8],xmm1
101120b8:	f3 0f 11 06          	movss  DWORD PTR [esi],xmm0
101120bc:	e8 cf 56 f0 ff       	call   0x10017790
101120c1:	50                   	push   eax
101120c2:	e8 09 2e fb ff       	call   0x100c4ed0
101120c7:	e9 e1 00 00 00       	jmp    0x101121ad
101120cc:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101120cf:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
101120d6:	74 5e                	je     0x10112136
101120d8:	8b cb                	mov    ecx,ebx
101120da:	e8 c1 56 f0 ff       	call   0x100177a0
101120df:	83 ec 08             	sub    esp,0x8
101120e2:	8b cb                	mov    ecx,ebx
101120e4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
101120e7:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
101120ec:	0f 5a c0             	cvtps2pd xmm0,xmm0
101120ef:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101120f4:	e8 a7 56 f0 ff       	call   0x100177a0
101120f9:	83 ec 08             	sub    esp,0x8
101120fc:	8b cb                	mov    ecx,ebx
101120fe:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10112101:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
10112106:	0f 5a c0             	cvtps2pd xmm0,xmm0
10112109:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
1011210e:	e8 8d 56 f0 ff       	call   0x100177a0
10112113:	83 ec 08             	sub    esp,0x8
10112116:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10112119:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
1011211e:	0f 5a c0             	cvtps2pd xmm0,xmm0
10112121:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10112126:	68 5c 3a 1e 10       	push   0x101e3a5c
1011212b:	6a 01                	push   0x1
1011212d:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10112133:	83 c4 20             	add    esp,0x20
10112136:	8b cb                	mov    ecx,ebx
10112138:	e8 63 56 f0 ff       	call   0x100177a0
1011213d:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10112140:	83 ec 0c             	sub    esp,0xc
10112143:	8b fc                	mov    edi,esp
10112145:	8b 70 04             	mov    esi,DWORD PTR [eax+0x4]
10112148:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011214d:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10112153:	03 81 dc 00 00 00    	add    eax,DWORD PTR [ecx+0xdc]
10112159:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
1011215c:	50                   	push   eax
1011215d:	e8 2e 56 f0 ff       	call   0x10017790
10112162:	50                   	push   eax
10112163:	ff 75 fc             	push   DWORD PTR [ebp-0x4]
10112166:	8d 45 d0             	lea    eax,[ebp-0x30]
10112169:	50                   	push   eax
1011216a:	e8 a1 5f fa ff       	call   0x100b8110
1011216f:	83 c4 10             	add    esp,0x10
10112172:	8b cb                	mov    ecx,ebx
10112174:	f3 0f 10 50 04       	movss  xmm2,DWORD PTR [eax+0x4]
10112179:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
1011217e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10112182:	f3 0f 5c 56 0c       	subss  xmm2,DWORD PTR [esi+0xc]
10112187:	f3 0f 5c 4e 10       	subss  xmm1,DWORD PTR [esi+0x10]
1011218c:	f3 0f 5c 46 08       	subss  xmm0,DWORD PTR [esi+0x8]
10112191:	f3 0f 11 57 04       	movss  DWORD PTR [edi+0x4],xmm2
10112196:	f3 0f 11 4f 08       	movss  DWORD PTR [edi+0x8],xmm1
1011219b:	f3 0f 11 07          	movss  DWORD PTR [edi],xmm0
1011219f:	e8 ec 55 f0 ff       	call   0x10017790
101121a4:	50                   	push   eax
101121a5:	e8 26 2d fb ff       	call   0x100c4ed0
101121aa:	8b 7d fc             	mov    edi,DWORD PTR [ebp-0x4]
101121ad:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101121b0:	83 c4 10             	add    esp,0x10
101121b3:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
101121ba:	74 5e                	je     0x1011221a
101121bc:	8b cb                	mov    ecx,ebx
101121be:	e8 dd 55 f0 ff       	call   0x100177a0
101121c3:	83 ec 08             	sub    esp,0x8
101121c6:	8b cb                	mov    ecx,ebx
101121c8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
101121cb:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
101121d0:	0f 5a c0             	cvtps2pd xmm0,xmm0
101121d3:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101121d8:	e8 c3 55 f0 ff       	call   0x100177a0
101121dd:	83 ec 08             	sub    esp,0x8
101121e0:	8b cb                	mov    ecx,ebx
101121e2:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
101121e5:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
101121ea:	0f 5a c0             	cvtps2pd xmm0,xmm0
101121ed:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101121f2:	e8 a9 55 f0 ff       	call   0x100177a0
101121f7:	83 ec 08             	sub    esp,0x8
101121fa:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
101121fd:	f3 0f 10 40 20       	movss  xmm0,DWORD PTR [eax+0x20]
10112202:	0f 5a c0             	cvtps2pd xmm0,xmm0
10112205:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
1011220a:	68 e4 37 1e 10       	push   0x101e37e4
1011220f:	6a 01                	push   0x1
10112211:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10112217:	83 c4 20             	add    esp,0x20
1011221a:	8b 97 e4 00 00 00    	mov    edx,DWORD PTR [edi+0xe4]
10112220:	85 d2                	test   edx,edx
10112222:	0f 84 ee 04 00 00    	je     0x10112716
10112228:	8b 87 e8 00 00 00    	mov    eax,DWORD PTR [edi+0xe8]
1011222e:	83 f8 03             	cmp    eax,0x3
10112231:	0f 87 df 04 00 00    	ja     0x10112716
10112237:	ff 24 85 34 27 11 10 	jmp    DWORD PTR [eax*4+0x10112734]
1011223e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10112243:	8d 8f ec 00 00 00    	lea    ecx,[edi+0xec]
10112249:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011224f:	03 c2                	add    eax,edx
10112251:	50                   	push   eax
10112252:	e8 39 55 f0 ff       	call   0x10017790
10112257:	50                   	push   eax
10112258:	8d 45 d0             	lea    eax,[ebp-0x30]
1011225b:	57                   	push   edi
1011225c:	50                   	push   eax
1011225d:	e8 de 5f fa ff       	call   0x100b8240
10112262:	83 c4 10             	add    esp,0x10
10112265:	8d 4d e8             	lea    ecx,[ebp-0x18]
10112268:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
1011226c:	66 0f d6 45 e8       	movq   QWORD PTR [ebp-0x18],xmm0
10112271:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10112274:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
10112277:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1011227a:	68 34 2f 22 10       	push   0x10222f34
1011227f:	8b 80 a4 01 00 00    	mov    eax,DWORD PTR [eax+0x1a4]
10112285:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10112288:	e8 d3 68 ff ff       	call   0x10108b60
1011228d:	85 c0                	test   eax,eax
1011228f:	74 7b                	je     0x1011230c
10112291:	f6 45 fc 01          	test   BYTE PTR [ebp-0x4],0x1
10112295:	74 5e                	je     0x101122f5
10112297:	8b cb                	mov    ecx,ebx
10112299:	e8 02 55 f0 ff       	call   0x100177a0
1011229e:	83 ec 08             	sub    esp,0x8
101122a1:	8b cb                	mov    ecx,ebx
101122a3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
101122a6:	f3 0f 10 40 58       	movss  xmm0,DWORD PTR [eax+0x58]
101122ab:	0f 5a c0             	cvtps2pd xmm0,xmm0
101122ae:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101122b3:	e8 e8 54 f0 ff       	call   0x100177a0
101122b8:	83 ec 08             	sub    esp,0x8
101122bb:	8b cb                	mov    ecx,ebx
101122bd:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
101122c0:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
101122c5:	0f 5a c0             	cvtps2pd xmm0,xmm0
101122c8:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101122cd:	e8 ce 54 f0 ff       	call   0x100177a0
101122d2:	83 ec 08             	sub    esp,0x8
101122d5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
101122d8:	f3 0f 10 40 50       	movss  xmm0,DWORD PTR [eax+0x50]
101122dd:	0f 5a c0             	cvtps2pd xmm0,xmm0
101122e0:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101122e5:	68 f4 37 1e 10       	push   0x101e37f4
101122ea:	6a 01                	push   0x1
101122ec:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101122f2:	83 c4 20             	add    esp,0x20
101122f5:	83 ec 0c             	sub    esp,0xc
101122f8:	8d 4d e8             	lea    ecx,[ebp-0x18]
101122fb:	8b c4                	mov    eax,esp
101122fd:	51                   	push   ecx
101122fe:	50                   	push   eax
101122ff:	e8 cc 85 00 00       	call   0x1011a8d0
10112304:	83 c4 08             	add    esp,0x8
10112307:	e9 49 02 00 00       	jmp    0x10112555
1011230c:	f6 45 fc 01          	test   BYTE PTR [ebp-0x4],0x1
10112310:	0f 84 00 04 00 00    	je     0x10112716
10112316:	68 88 3a 1e 10       	push   0x101e3a88
1011231b:	6a 01                	push   0x1
1011231d:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10112323:	83 c4 08             	add    esp,0x8
10112326:	5f                   	pop    edi
10112327:	5e                   	pop    esi
10112328:	5b                   	pop    ebx
10112329:	8b e5                	mov    esp,ebp
1011232b:	5d                   	pop    ebp
1011232c:	c3                   	ret
1011232d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10112332:	8d 8f ec 00 00 00    	lea    ecx,[edi+0xec]
10112338:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011233e:	03 c2                	add    eax,edx
10112340:	50                   	push   eax
10112341:	e8 4a 54 f0 ff       	call   0x10017790
10112346:	50                   	push   eax
10112347:	8d 45 d0             	lea    eax,[ebp-0x30]
1011234a:	57                   	push   edi
1011234b:	50                   	push   eax
1011234c:	e8 ef 5e fa ff       	call   0x100b8240
10112351:	83 c4 10             	add    esp,0x10
10112354:	8d 4d e8             	lea    ecx,[ebp-0x18]
10112357:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
1011235b:	66 0f d6 45 e8       	movq   QWORD PTR [ebp-0x18],xmm0
10112360:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10112363:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
10112366:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10112369:	68 34 2f 22 10       	push   0x10222f34
1011236e:	8b 80 a4 01 00 00    	mov    eax,DWORD PTR [eax+0x1a4]
10112374:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10112377:	e8 e4 67 ff ff       	call   0x10108b60
1011237c:	85 c0                	test   eax,eax
1011237e:	0f 84 d5 00 00 00    	je     0x10112459
10112384:	f6 45 fc 01          	test   BYTE PTR [ebp-0x4],0x1
10112388:	74 5e                	je     0x101123e8
1011238a:	8b cb                	mov    ecx,ebx
1011238c:	e8 0f 54 f0 ff       	call   0x100177a0
10112391:	83 ec 08             	sub    esp,0x8
10112394:	8b cb                	mov    ecx,ebx
10112396:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10112399:	f3 0f 10 40 58       	movss  xmm0,DWORD PTR [eax+0x58]
1011239e:	0f 5a c0             	cvtps2pd xmm0,xmm0
101123a1:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101123a6:	e8 f5 53 f0 ff       	call   0x100177a0
101123ab:	83 ec 08             	sub    esp,0x8
101123ae:	8b cb                	mov    ecx,ebx
101123b0:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
101123b3:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
101123b8:	0f 5a c0             	cvtps2pd xmm0,xmm0
101123bb:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101123c0:	e8 db 53 f0 ff       	call   0x100177a0
101123c5:	83 ec 08             	sub    esp,0x8
101123c8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
101123cb:	f3 0f 10 40 50       	movss  xmm0,DWORD PTR [eax+0x50]
101123d0:	0f 5a c0             	cvtps2pd xmm0,xmm0
101123d3:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101123d8:	68 ac 3a 1e 10       	push   0x101e3aac
101123dd:	6a 01                	push   0x1
101123df:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101123e5:	83 c4 20             	add    esp,0x20
101123e8:	8d 45 e8             	lea    eax,[ebp-0x18]
101123eb:	50                   	push   eax
101123ec:	8d 45 d0             	lea    eax,[ebp-0x30]
101123ef:	50                   	push   eax
101123f0:	e8 db 84 00 00       	call   0x1011a8d0
101123f5:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
101123fb:	51                   	push   ecx
101123fc:	8b f4                	mov    esi,esp
101123fe:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
10112402:	f3 0f 10 41 04       	movss  xmm0,DWORD PTR [ecx+0x4]
10112407:	8b cb                	mov    ecx,ebx
10112409:	f3 0f 59 c8          	mulss  xmm1,xmm0
1011240d:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
10112412:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [eax+0x4]
10112417:	f3 0f 59 c8          	mulss  xmm1,xmm0
1011241b:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
10112420:	f3 0f 10 48 08       	movss  xmm1,DWORD PTR [eax+0x8]
10112425:	f3 0f 59 c8          	mulss  xmm1,xmm0
10112429:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
1011242e:	e8 6d 53 f0 ff       	call   0x100177a0
10112433:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10112436:	f3 0f 10 50 54       	movss  xmm2,DWORD PTR [eax+0x54]
1011243b:	f3 0f 10 48 58       	movss  xmm1,DWORD PTR [eax+0x58]
10112440:	f3 0f 10 40 50       	movss  xmm0,DWORD PTR [eax+0x50]
10112445:	f3 0f 58 55 f4       	addss  xmm2,DWORD PTR [ebp-0xc]
1011244a:	f3 0f 58 4d f8       	addss  xmm1,DWORD PTR [ebp-0x8]
1011244f:	f3 0f 58 45 fc       	addss  xmm0,DWORD PTR [ebp-0x4]
10112454:	e9 ee 00 00 00       	jmp    0x10112547
10112459:	f6 45 fc 01          	test   BYTE PTR [ebp-0x4],0x1
1011245d:	e9 ae fe ff ff       	jmp    0x10112310
10112462:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10112467:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011246d:	03 c2                	add    eax,edx
1011246f:	50                   	push   eax
10112470:	8d 45 dc             	lea    eax,[ebp-0x24]
10112473:	50                   	push   eax
10112474:	e8 17 81 00 00       	call   0x1011a590
10112479:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1011247c:	83 c4 08             	add    esp,0x8
1011247f:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10112486:	74 5e                	je     0x101124e6
10112488:	8b cb                	mov    ecx,ebx
1011248a:	e8 11 53 f0 ff       	call   0x100177a0
1011248f:	83 ec 08             	sub    esp,0x8
10112492:	8b cb                	mov    ecx,ebx
10112494:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10112497:	f3 0f 10 40 58       	movss  xmm0,DWORD PTR [eax+0x58]
1011249c:	0f 5a c0             	cvtps2pd xmm0,xmm0
1011249f:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101124a4:	e8 f7 52 f0 ff       	call   0x100177a0
101124a9:	83 ec 08             	sub    esp,0x8
101124ac:	8b cb                	mov    ecx,ebx
101124ae:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
101124b1:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
101124b6:	0f 5a c0             	cvtps2pd xmm0,xmm0
101124b9:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101124be:	e8 dd 52 f0 ff       	call   0x100177a0
101124c3:	83 ec 08             	sub    esp,0x8
101124c6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
101124c9:	f3 0f 10 40 50       	movss  xmm0,DWORD PTR [eax+0x50]
101124ce:	0f 5a c0             	cvtps2pd xmm0,xmm0
101124d1:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101124d6:	68 18 38 1e 10       	push   0x101e3818
101124db:	6a 01                	push   0x1
101124dd:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101124e3:	83 c4 20             	add    esp,0x20
101124e6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101124eb:	83 ec 0c             	sub    esp,0xc
101124ee:	f3 0f 10 4d dc       	movss  xmm1,DWORD PTR [ebp-0x24]
101124f3:	8b cb                	mov    ecx,ebx
101124f5:	8b f4                	mov    esi,esp
101124f7:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
101124fc:	f3 0f 59 c8          	mulss  xmm1,xmm0
10112500:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
10112505:	f3 0f 10 4d e0       	movss  xmm1,DWORD PTR [ebp-0x20]
1011250a:	f3 0f 59 c8          	mulss  xmm1,xmm0
1011250e:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
10112513:	f3 0f 10 4d e4       	movss  xmm1,DWORD PTR [ebp-0x1c]
10112518:	f3 0f 59 c8          	mulss  xmm1,xmm0
1011251c:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
10112521:	e8 7a 52 f0 ff       	call   0x100177a0
10112526:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10112529:	f3 0f 10 50 54       	movss  xmm2,DWORD PTR [eax+0x54]
1011252e:	f3 0f 10 48 58       	movss  xmm1,DWORD PTR [eax+0x58]
10112533:	f3 0f 10 40 50       	movss  xmm0,DWORD PTR [eax+0x50]
10112538:	f3 0f 58 55 f4       	addss  xmm2,DWORD PTR [ebp-0xc]
1011253d:	f3 0f 58 4d f8       	addss  xmm1,DWORD PTR [ebp-0x8]
10112542:	f3 0f 58 45 fc       	addss  xmm0,DWORD PTR [ebp-0x4]
10112547:	f3 0f 11 06          	movss  DWORD PTR [esi],xmm0
1011254b:	f3 0f 11 56 04       	movss  DWORD PTR [esi+0x4],xmm2
10112550:	f3 0f 11 4e 08       	movss  DWORD PTR [esi+0x8],xmm1
10112555:	8b cb                	mov    ecx,ebx
10112557:	e8 34 52 f0 ff       	call   0x10017790
1011255c:	50                   	push   eax
1011255d:	e8 7e 23 fb ff       	call   0x100c48e0
10112562:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10112565:	83 c4 10             	add    esp,0x10
10112568:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
1011256f:	0f 84 a1 01 00 00    	je     0x10112716
10112575:	8b cb                	mov    ecx,ebx
10112577:	e8 24 52 f0 ff       	call   0x100177a0
1011257c:	83 ec 08             	sub    esp,0x8
1011257f:	8b cb                	mov    ecx,ebx
10112581:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10112584:	f3 0f 10 40 58       	movss  xmm0,DWORD PTR [eax+0x58]
10112589:	0f 5a c0             	cvtps2pd xmm0,xmm0
1011258c:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10112591:	e8 0a 52 f0 ff       	call   0x100177a0
10112596:	83 ec 08             	sub    esp,0x8
10112599:	8b cb                	mov    ecx,ebx
1011259b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1011259e:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
101125a3:	0f 5a c0             	cvtps2pd xmm0,xmm0
101125a6:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101125ab:	e8 f0 51 f0 ff       	call   0x100177a0
101125b0:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
101125b3:	f3 0f 10 40 50       	movss  xmm0,DWORD PTR [eax+0x50]
101125b8:	0f 5a c0             	cvtps2pd xmm0,xmm0
101125bb:	83 ec 08             	sub    esp,0x8
101125be:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101125c3:	68 e4 37 1e 10       	push   0x101e37e4
101125c8:	6a 01                	push   0x1
101125ca:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101125d0:	83 c4 20             	add    esp,0x20
101125d3:	5f                   	pop    edi
101125d4:	5e                   	pop    esi
101125d5:	5b                   	pop    ebx
101125d6:	8b e5                	mov    esp,ebp
101125d8:	5d                   	pop    ebp
101125d9:	c3                   	ret
101125da:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101125df:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
101125e5:	03 c2                	add    eax,edx
101125e7:	50                   	push   eax
101125e8:	8d 45 e8             	lea    eax,[ebp-0x18]
101125eb:	50                   	push   eax
101125ec:	e8 9f 7f 00 00       	call   0x1011a590
101125f1:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101125f4:	83 c4 08             	add    esp,0x8
101125f7:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
101125fe:	74 5e                	je     0x1011265e
10112600:	8b cb                	mov    ecx,ebx
10112602:	e8 99 51 f0 ff       	call   0x100177a0
10112607:	83 ec 08             	sub    esp,0x8
1011260a:	8b cb                	mov    ecx,ebx
1011260c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1011260f:	f3 0f 10 40 64       	movss  xmm0,DWORD PTR [eax+0x64]
10112614:	0f 5a c0             	cvtps2pd xmm0,xmm0
10112617:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
1011261c:	e8 7f 51 f0 ff       	call   0x100177a0
10112621:	83 ec 08             	sub    esp,0x8
10112624:	8b cb                	mov    ecx,ebx
10112626:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10112629:	f3 0f 10 40 60       	movss  xmm0,DWORD PTR [eax+0x60]
1011262e:	0f 5a c0             	cvtps2pd xmm0,xmm0
10112631:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
10112636:	e8 65 51 f0 ff       	call   0x100177a0
1011263b:	83 ec 08             	sub    esp,0x8
1011263e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10112641:	f3 0f 10 40 5c       	movss  xmm0,DWORD PTR [eax+0x5c]
10112646:	0f 5a c0             	cvtps2pd xmm0,xmm0
10112649:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
1011264e:	68 88 38 1e 10       	push   0x101e3888
10112653:	6a 01                	push   0x1
10112655:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1011265b:	83 c4 20             	add    esp,0x20
1011265e:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
10112663:	83 ec 0c             	sub    esp,0xc
10112666:	8b c4                	mov    eax,esp
10112668:	8b cb                	mov    ecx,ebx
1011266a:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
1011266e:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [ebp-0x14]
10112673:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10112678:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
1011267d:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10112682:	e8 09 51 f0 ff       	call   0x10017790
10112687:	50                   	push   eax
10112688:	e8 03 25 fb ff       	call   0x100c4b90
1011268d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10112690:	83 c4 10             	add    esp,0x10
10112693:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
1011269a:	74 7a                	je     0x10112716
1011269c:	8b cb                	mov    ecx,ebx
1011269e:	e8 fd 50 f0 ff       	call   0x100177a0
101126a3:	83 ec 08             	sub    esp,0x8
101126a6:	8b cb                	mov    ecx,ebx
101126a8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
101126ab:	f3 0f 10 40 64       	movss  xmm0,DWORD PTR [eax+0x64]
101126b0:	0f 5a c0             	cvtps2pd xmm0,xmm0
101126b3:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101126b8:	e8 e3 50 f0 ff       	call   0x100177a0
101126bd:	83 ec 08             	sub    esp,0x8
101126c0:	8b cb                	mov    ecx,ebx
101126c2:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
101126c5:	f3 0f 10 40 60       	movss  xmm0,DWORD PTR [eax+0x60]
101126ca:	0f 5a c0             	cvtps2pd xmm0,xmm0
101126cd:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
101126d2:	e8 c9 50 f0 ff       	call   0x100177a0
101126d7:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
101126da:	f3 0f 10 40 5c       	movss  xmm0,DWORD PTR [eax+0x5c]
101126df:	e9 d4 fe ff ff       	jmp    0x101125b8
101126e4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101126e7:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
101126ee:	74 10                	je     0x10112700
101126f0:	68 dc 39 1e 10       	push   0x101e39dc
101126f5:	6a 01                	push   0x1
101126f7:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
101126fd:	83 c4 08             	add    esp,0x8
10112700:	8b 07                	mov    eax,DWORD PTR [edi]
10112702:	51                   	push   ecx
10112703:	8b cf                	mov    ecx,edi
10112705:	c7 47 78 e0 28 10 10 	mov    DWORD PTR [edi+0x78],0x101028e0
1011270c:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
10112713:	ff 50 08             	call   DWORD PTR [eax+0x8]
10112716:	5f                   	pop    edi
10112717:	5e                   	pop    esi
10112718:	5b                   	pop    ebx
10112719:	8b e5                	mov    esp,ebp
1011271b:	5d                   	pop    ebp
1011271c:	c3                   	ret
