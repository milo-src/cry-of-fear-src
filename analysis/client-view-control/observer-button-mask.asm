
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10076a20 <.text+0x75a20>:
10076a20:	55                   	push   ebp
10076a21:	8b ec                	mov    ebp,esp
10076a23:	83 ec 08             	sub    esp,0x8
10076a26:	53                   	push   ebx
10076a27:	56                   	push   esi
10076a28:	57                   	push   edi
10076a29:	8b f1                	mov    esi,ecx
10076a2b:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
10076a31:	83 3d 00 26 1b 10 00 	cmp    DWORD PTR ds:0x101b2600,0x0
10076a38:	8b 86 10 0f 00 00    	mov    eax,DWORD PTR [esi+0xf10]
10076a3e:	8b 1d b8 93 55 10    	mov    ebx,DWORD PTR ds:0x105593b8
10076a44:	dd 5d f8             	fstp   QWORD PTR [ebp-0x8]
10076a47:	f3 0f 2c 78 0c       	cvttss2si edi,DWORD PTR [eax+0xc]
10076a4c:	0f 84 64 01 00 00    	je     0x10076bb6
10076a52:	83 3d 48 f6 18 10 00 	cmp    DWORD PTR ds:0x1018f648,0x0
10076a59:	0f 85 57 01 00 00    	jne    0x10076bb6
10076a5f:	85 db                	test   ebx,ebx
10076a61:	0f 84 4f 01 00 00    	je     0x10076bb6
10076a67:	a1 5c 27 1b 10       	mov    eax,ds:0x101b275c
10076a6c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10076a6f:	ff d0                	call   eax
10076a71:	85 c0                	test   eax,eax
10076a73:	74 0e                	je     0x10076a83
10076a75:	ff 15 68 27 1b 10    	call   DWORD PTR ds:0x101b2768
10076a7b:	85 c0                	test   eax,eax
10076a7d:	0f 84 33 01 00 00    	je     0x10076bb6
10076a83:	f3 0f 10 86 68 12 00 	movss  xmm0,DWORD PTR [esi+0x1268]
10076a8a:	00 
10076a8b:	0f 5a c0             	cvtps2pd xmm0,xmm0
10076a8e:	66 0f 2f 45 f8       	comisd xmm0,QWORD PTR [ebp-0x8]
10076a93:	0f 87 1d 01 00 00    	ja     0x10076bb6
10076a99:	f6 45 08 20          	test   BYTE PTR [ebp+0x8],0x20
10076a9d:	74 0b                	je     0x10076aaa
10076a9f:	6a 01                	push   0x1
10076aa1:	8b ce                	mov    ecx,esi
10076aa3:	e8 98 10 00 00       	call   0x10077b40
10076aa8:	8b f8                	mov    edi,eax
10076aaa:	ff 15 68 27 1b 10    	call   DWORD PTR ds:0x101b2768
10076ab0:	85 c0                	test   eax,eax
10076ab2:	0f 84 92 00 00 00    	je     0x10076b4a
10076ab8:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10076abb:	a8 02                	test   al,0x2
10076abd:	74 3d                	je     0x10076afc
10076abf:	8b 0d b8 93 55 10    	mov    ecx,DWORD PTR ds:0x105593b8
10076ac5:	83 f9 01             	cmp    ecx,0x1
10076ac8:	75 05                	jne    0x10076acf
10076aca:	8d 59 01             	lea    ebx,[ecx+0x1]
10076acd:	eb 2d                	jmp    0x10076afc
10076acf:	83 f9 02             	cmp    ecx,0x2
10076ad2:	75 05                	jne    0x10076ad9
10076ad4:	8d 59 02             	lea    ebx,[ecx+0x2]
10076ad7:	eb 23                	jmp    0x10076afc
10076ad9:	83 f9 04             	cmp    ecx,0x4
10076adc:	75 05                	jne    0x10076ae3
10076ade:	8d 59 ff             	lea    ebx,[ecx-0x1]
10076ae1:	eb 19                	jmp    0x10076afc
10076ae3:	83 f9 03             	cmp    ecx,0x3
10076ae6:	75 05                	jne    0x10076aed
10076ae8:	8d 59 02             	lea    ebx,[ecx+0x2]
10076aeb:	eb 0f                	jmp    0x10076afc
10076aed:	33 db                	xor    ebx,ebx
10076aef:	83 f9 05             	cmp    ecx,0x5
10076af2:	0f 94 c3             	sete   bl
10076af5:	8d 1c 9d 02 00 00 00 	lea    ebx,[ebx*4+0x2]
10076afc:	a9 01 08 00 00       	test   eax,0x801
10076b01:	74 47                	je     0x10076b4a
10076b03:	c1 e8 0b             	shr    eax,0xb
10076b06:	8b ce                	mov    ecx,esi
10076b08:	24 01                	and    al,0x1
10076b0a:	0f b6 c0             	movzx  eax,al
10076b0d:	50                   	push   eax
10076b0e:	e8 4d fd ff ff       	call   0x10076860
10076b13:	83 3d b8 93 55 10 03 	cmp    DWORD PTR ds:0x105593b8,0x3
10076b1a:	75 21                	jne    0x10076b3d
10076b1c:	80 3d 7c d2 18 10 00 	cmp    BYTE PTR ds:0x1018d27c,0x0
10076b23:	75 0e                	jne    0x10076b33
10076b25:	68 4c 95 55 10       	push   0x1055954c
10076b2a:	ff 15 94 26 1b 10    	call   DWORD PTR ds:0x101b2694
10076b30:	83 c4 04             	add    esp,0x4
10076b33:	c7 05 d4 b5 55 10 01 	mov    DWORD PTR ds:0x1055b5d4,0x1
10076b3a:	00 00 00 
10076b3d:	8b 86 0c 0f 00 00    	mov    eax,DWORD PTR [esi+0xf0c]
10076b43:	c7 40 0c 00 00 00 00 	mov    DWORD PTR [eax+0xc],0x0
10076b4a:	57                   	push   edi
10076b4b:	53                   	push   ebx
10076b4c:	8b ce                	mov    ecx,esi
10076b4e:	e8 ed 09 00 00       	call   0x10077540
10076b53:	83 3d b8 93 55 10 05 	cmp    DWORD PTR ds:0x105593b8,0x5
10076b5a:	75 41                	jne    0x10076b9d
10076b5c:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10076b5f:	a8 08                	test   al,0x8
10076b61:	74 0a                	je     0x10076b6d
10076b63:	c7 86 6c 12 00 00 0a 	mov    DWORD PTR [esi+0x126c],0x3c23d70a
10076b6a:	d7 23 3c 
10076b6d:	a8 10                	test   al,0x10
10076b6f:	74 0a                	je     0x10076b7b
10076b71:	c7 86 6c 12 00 00 0a 	mov    DWORD PTR [esi+0x126c],0xbc23d70a
10076b78:	d7 23 bc 
10076b7b:	a9 00 02 00 00       	test   eax,0x200
10076b80:	74 0a                	je     0x10076b8c
10076b82:	c7 86 70 12 00 00 00 	mov    DWORD PTR [esi+0x1270],0xc1400000
10076b89:	00 40 c1 
10076b8c:	a9 00 04 00 00       	test   eax,0x400
10076b91:	74 0a                	je     0x10076b9d
10076b93:	c7 86 70 12 00 00 00 	mov    DWORD PTR [esi+0x1270],0x41400000
10076b9a:	00 40 41 
10076b9d:	f2 0f 10 45 f8       	movsd  xmm0,QWORD PTR [ebp-0x8]
10076ba2:	f2 0f 58 05 60 ee 13 	addsd  xmm0,QWORD PTR ds:0x1013ee60
10076ba9:	10 
10076baa:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10076bae:	f3 0f 11 86 68 12 00 	movss  DWORD PTR [esi+0x1268],xmm0
10076bb5:	00 
10076bb6:	5f                   	pop    edi
10076bb7:	5e                   	pop    esi
10076bb8:	5b                   	pop    ebx
10076bb9:	8b e5                	mov    esp,ebp
10076bbb:	5d                   	pop    ebp
10076bbc:	c2 04 00             	ret    0x4
