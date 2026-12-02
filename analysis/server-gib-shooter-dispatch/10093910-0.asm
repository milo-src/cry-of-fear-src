
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10093910 <.text+0x92910>:
10093910:	55                   	push   ebp
10093911:	8b ec                	mov    ebp,esp
10093913:	83 ec 20             	sub    esp,0x20
10093916:	56                   	push   esi
10093917:	57                   	push   edi
10093918:	8b f9                	mov    edi,ecx
1009391a:	6a 00                	push   0x0
1009391c:	83 bf 24 01 00 00 01 	cmp    DWORD PTR [edi+0x124],0x1
10093923:	0f 8f 1d 02 00 00    	jg     0x10093b46
10093929:	e8 b2 6f f9 ff       	call   0x1002a8e0
1009392e:	f3 0f 7e 45 08       	movq   xmm0,QWORD PTR [ebp+0x8]
10093933:	8b f0                	mov    esi,eax
10093935:	83 c4 04             	add    esp,0x4
10093938:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1009393b:	66 0f d6 42 08       	movq   QWORD PTR [edx+0x8],xmm0
10093940:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
10093943:	89 4a 10             	mov    DWORD PTR [edx+0x10],ecx
10093946:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093949:	f3 0f 7e 45 14       	movq   xmm0,QWORD PTR [ebp+0x14]
1009394e:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
10093953:	8b 45 1c             	mov    eax,DWORD PTR [ebp+0x1c]
10093956:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10093959:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1009395c:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
10093962:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10093967:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1009396d:	51                   	push   ecx
1009396e:	8b ce                	mov    ecx,esi
10093970:	e8 0b 73 ff ff       	call   0x1008ac80
10093975:	83 bf 24 01 00 00 00 	cmp    DWORD PTR [edi+0x124],0x0
1009397c:	74 5e                	je     0x100939dc
1009397e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10093981:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
10093988:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
1009398f:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
10093996:	c7 80 08 01 00 00 06 	mov    DWORD PTR [eax+0x108],0x6
1009399d:	00 00 00 
100939a0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100939a3:	c7 45 e0 00 00 00 00 	mov    DWORD PTR [ebp-0x20],0x0
100939aa:	c7 45 e4 00 00 00 00 	mov    DWORD PTR [ebp-0x1c],0x0
100939b1:	c7 45 e8 00 00 00 00 	mov    DWORD PTR [ebp-0x18],0x0
100939b8:	c7 80 0c 01 00 00 02 	mov    DWORD PTR [eax+0x10c],0x2
100939bf:	00 00 00 
100939c2:	8d 45 ec             	lea    eax,[ebp-0x14]
100939c5:	50                   	push   eax
100939c6:	8d 45 e0             	lea    eax,[ebp-0x20]
100939c9:	50                   	push   eax
100939ca:	ff 76 04             	push   DWORD PTR [esi+0x4]
100939cd:	e8 5e 66 08 00       	call   0x1011a030
100939d2:	83 c4 0c             	add    esp,0xc
100939d5:	c7 46 7c c0 ba 08 10 	mov    DWORD PTR [esi+0x7c],0x1008bac0
100939dc:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100939df:	8b 80 14 01 00 00    	mov    eax,DWORD PTR [eax+0x114]
100939e5:	85 c0                	test   eax,eax
100939e7:	7e 16                	jle    0x100939ff
100939e9:	48                   	dec    eax
100939ea:	50                   	push   eax
100939eb:	6a 00                	push   0x0
100939ed:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100939f3:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100939f6:	83 c4 08             	add    esp,0x8
100939f9:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
100939ff:	8b 87 18 01 00 00    	mov    eax,DWORD PTR [edi+0x118]
10093a05:	83 c9 ff             	or     ecx,0xffffffff
10093a08:	85 c0                	test   eax,eax
10093a0a:	0f 45 c8             	cmovne ecx,eax
10093a0d:	83 ec 08             	sub    esp,0x8
10093a10:	89 8e dc 00 00 00    	mov    DWORD PTR [esi+0xdc],ecx
10093a16:	8b 87 f4 00 00 00    	mov    eax,DWORD PTR [edi+0xf4]
10093a1c:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093a1f:	89 86 e4 00 00 00    	mov    DWORD PTR [esi+0xe4],eax
10093a25:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093a28:	c7 44 24 04 66 66 86 	mov    DWORD PTR [esp+0x4],0x3f866666
10093a2f:	3f 
10093a30:	c7 04 24 33 33 73 3f 	mov    DWORD PTR [esp],0x3f733333
10093a37:	8b 80 4c 01 00 00    	mov    eax,DWORD PTR [eax+0x14c]
10093a3d:	89 81 4c 01 00 00    	mov    DWORD PTR [ecx+0x14c],eax
10093a43:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093a46:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093a49:	8b 80 50 01 00 00    	mov    eax,DWORD PTR [eax+0x150]
10093a4f:	89 81 50 01 00 00    	mov    DWORD PTR [ecx+0x150],eax
10093a55:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093a58:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093a5b:	f3 0f 7e 80 54 01 00 	movq   xmm0,QWORD PTR [eax+0x154]
10093a62:	00 
10093a63:	66 0f d6 81 54 01 00 	movq   QWORD PTR [ecx+0x154],xmm0
10093a6a:	00 
10093a6b:	8b 80 5c 01 00 00    	mov    eax,DWORD PTR [eax+0x15c]
10093a71:	89 81 5c 01 00 00    	mov    DWORD PTR [ecx+0x15c],eax
10093a77:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093a7a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093a7d:	8b 80 60 01 00 00    	mov    eax,DWORD PTR [eax+0x160]
10093a83:	89 81 60 01 00 00    	mov    DWORD PTR [ecx+0x160],eax
10093a89:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093a8c:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093a8f:	8b 80 48 01 00 00    	mov    eax,DWORD PTR [eax+0x148]
10093a95:	89 81 48 01 00 00    	mov    DWORD PTR [ecx+0x148],eax
10093a9b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093a9e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093aa1:	8b 80 10 01 00 00    	mov    eax,DWORD PTR [eax+0x110]
10093aa7:	89 81 10 01 00 00    	mov    DWORD PTR [ecx+0x110],eax
10093aad:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10093ab2:	f3 0f 10 46 58       	movss  xmm0,DWORD PTR [esi+0x58]
10093ab7:	f3 0f 5c 00          	subss  xmm0,DWORD PTR [eax]
10093abb:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
10093ac0:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10093ac6:	d8 8f 00 01 00 00    	fmul   DWORD PTR [edi+0x100]
10093acc:	83 c4 08             	add    esp,0x8
10093acf:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
10093ad4:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10093ad7:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
10093adc:	0f 2f c1             	comiss xmm0,xmm1
10093adf:	f3 0f 11 8e e8 00 00 	movss  DWORD PTR [esi+0xe8],xmm1
10093ae6:	00 
10093ae7:	76 17                	jbe    0x10093b00
10093ae9:	8b 06                	mov    eax,DWORD PTR [esi]
10093aeb:	51                   	push   ecx
10093aec:	8b ce                	mov    ecx,esi
10093aee:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
10093af3:	ff 50 08             	call   DWORD PTR [eax+0x8]
10093af6:	c7 86 e8 00 00 00 00 	mov    DWORD PTR [esi+0xe8],0x0
10093afd:	00 00 00 
10093b00:	83 ec 08             	sub    esp,0x8
10093b03:	c7 44 24 04 00 00 48 	mov    DWORD PTR [esp+0x4],0x43480000
10093b0a:	43 
10093b0b:	c7 04 24 00 00 c8 42 	mov    DWORD PTR [esp],0x42c80000
10093b12:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10093b18:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10093b1b:	c7 44 24 04 00 00 96 	mov    DWORD PTR [esp+0x4],0x43960000
10093b22:	43 
10093b23:	c7 04 24 00 00 c8 42 	mov    DWORD PTR [esp],0x42c80000
10093b2a:	d9 58 5c             	fstp   DWORD PTR [eax+0x5c]
10093b2d:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
10093b33:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10093b36:	83 c4 08             	add    esp,0x8
10093b39:	d9 58 60             	fstp   DWORD PTR [eax+0x60]
10093b3c:	5f                   	pop    edi
10093b3d:	8b c6                	mov    eax,esi
10093b3f:	5e                   	pop    esi
10093b40:	8b e5                	mov    esp,ebp
10093b42:	5d                   	pop    ebp
10093b43:	c2 18 00             	ret    0x18
10093b46:	e8 55 e6 ff ff       	call   0x100921a0
10093b4b:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10093b51:	8b f0                	mov    esi,eax
10093b53:	ba 34 ef 1b 10       	mov    edx,0x101bef34
10093b58:	2b 91 98 00 00 00    	sub    edx,DWORD PTR [ecx+0x98]
10093b5e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093b61:	89 11                	mov    DWORD PTR [ecx],edx
10093b63:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093b66:	c7 81 0c 01 00 00 03 	mov    DWORD PTR [ecx+0x10c],0x3
10093b6d:	00 00 00 
10093b70:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093b73:	f3 0f 7e 45 08       	movq   xmm0,QWORD PTR [ebp+0x8]
10093b78:	66 0f d6 41 08       	movq   QWORD PTR [ecx+0x8],xmm0
10093b7d:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
10093b80:	89 41 10             	mov    DWORD PTR [ecx+0x10],eax
10093b83:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093b86:	f3 0f 7e 45 14       	movq   xmm0,QWORD PTR [ebp+0x14]
10093b8b:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
10093b90:	8b 45 1c             	mov    eax,DWORD PTR [ebp+0x1c]
10093b93:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10093b96:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093b99:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
10093b9f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10093ba4:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10093baa:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10093bad:	51                   	push   ecx
10093bae:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10093bb4:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10093bba:	f3 0f 10 87 2c 01 00 	movss  xmm0,DWORD PTR [edi+0x12c]
10093bc1:	00 
10093bc2:	8d 87 2c 01 00 00    	lea    eax,[edi+0x12c]
10093bc8:	f3 0f 10 0d e0 13 1a 	movss  xmm1,DWORD PTR ds:0x101a13e0
10093bcf:	10 
10093bd0:	0f 57 c1             	xorps  xmm0,xmm1
10093bd3:	f3 0f 11 45 e0       	movss  DWORD PTR [ebp-0x20],xmm0
10093bd8:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
10093bdd:	0f 57 c1             	xorps  xmm0,xmm1
10093be0:	f3 0f 11 45 e4       	movss  DWORD PTR [ebp-0x1c],xmm0
10093be5:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
10093bea:	50                   	push   eax
10093beb:	8d 45 e0             	lea    eax,[ebp-0x20]
10093bee:	0f 57 c1             	xorps  xmm0,xmm1
10093bf1:	50                   	push   eax
10093bf2:	ff 76 04             	push   DWORD PTR [esi+0x4]
10093bf5:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
10093bfa:	e8 31 64 08 00       	call   0x1011a030
10093bff:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093c02:	83 c4 18             	add    esp,0x18
10093c05:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093c08:	8b 80 50 01 00 00    	mov    eax,DWORD PTR [eax+0x150]
10093c0e:	89 81 50 01 00 00    	mov    DWORD PTR [ecx+0x150],eax
10093c14:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093c17:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093c1a:	8b 80 4c 01 00 00    	mov    eax,DWORD PTR [eax+0x14c]
10093c20:	89 81 4c 01 00 00    	mov    DWORD PTR [ecx+0x14c],eax
10093c26:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093c29:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093c2c:	f3 0f 7e 80 54 01 00 	movq   xmm0,QWORD PTR [eax+0x154]
10093c33:	00 
10093c34:	66 0f d6 81 54 01 00 	movq   QWORD PTR [ecx+0x154],xmm0
10093c3b:	00 
10093c3c:	8b 80 5c 01 00 00    	mov    eax,DWORD PTR [eax+0x15c]
10093c42:	89 81 5c 01 00 00    	mov    DWORD PTR [ecx+0x15c],eax
10093c48:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093c4b:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093c4e:	8b 80 60 01 00 00    	mov    eax,DWORD PTR [eax+0x160]
10093c54:	89 81 60 01 00 00    	mov    DWORD PTR [ecx+0x160],eax
10093c5a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093c5d:	8b 87 1c 01 00 00    	mov    eax,DWORD PTR [edi+0x11c]
10093c63:	89 81 d4 01 00 00    	mov    DWORD PTR [ecx+0x1d4],eax
10093c69:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093c6c:	8b 87 20 01 00 00    	mov    eax,DWORD PTR [edi+0x120]
10093c72:	89 81 d8 01 00 00    	mov    DWORD PTR [ecx+0x1d8],eax
10093c78:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093c7b:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093c7e:	8b 80 10 01 00 00    	mov    eax,DWORD PTR [eax+0x110]
10093c84:	89 81 10 01 00 00    	mov    DWORD PTR [ecx+0x110],eax
10093c8a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093c8d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093c90:	8b 80 14 01 00 00    	mov    eax,DWORD PTR [eax+0x114]
10093c96:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
10093c9c:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093c9f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093ca2:	8b 80 48 01 00 00    	mov    eax,DWORD PTR [eax+0x148]
10093ca8:	89 81 48 01 00 00    	mov    DWORD PTR [ecx+0x148],eax
10093cae:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093cb1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093cb4:	8b 80 34 01 00 00    	mov    eax,DWORD PTR [eax+0x134]
10093cba:	89 81 34 01 00 00    	mov    DWORD PTR [ecx+0x134],eax
10093cc0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10093cc3:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093cc6:	8b 80 3c 01 00 00    	mov    eax,DWORD PTR [eax+0x13c]
10093ccc:	89 81 3c 01 00 00    	mov    DWORD PTR [ecx+0x13c],eax
10093cd2:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093cd5:	8b 87 28 01 00 00    	mov    eax,DWORD PTR [edi+0x128]
10093cdb:	89 81 20 01 00 00    	mov    DWORD PTR [ecx+0x120],eax
10093ce1:	8b 87 24 01 00 00    	mov    eax,DWORD PTR [edi+0x124]
10093ce7:	83 c0 fe             	add    eax,0xfffffffe
10093cea:	83 f8 04             	cmp    eax,0x4
10093ced:	77 5d                	ja     0x10093d4c
10093cef:	ff 24 85 2c 3e 09 10 	jmp    DWORD PTR [eax*4+0x10093e2c]
10093cf6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10093cf9:	c7 80 08 01 00 00 08 	mov    DWORD PTR [eax+0x108],0x8
10093d00:	00 00 00 
10093d03:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10093d06:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
10093d0d:	00 00 00 
10093d10:	eb 3a                	jmp    0x10093d4c
10093d12:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10093d15:	c7 80 08 01 00 00 09 	mov    DWORD PTR [eax+0x108],0x9
10093d1c:	00 00 00 
10093d1f:	eb 2b                	jmp    0x10093d4c
10093d21:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10093d24:	c7 80 08 01 00 00 0b 	mov    DWORD PTR [eax+0x108],0xb
10093d2b:	00 00 00 
10093d2e:	eb 1c                	jmp    0x10093d4c
10093d30:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10093d33:	c7 80 08 01 00 00 06 	mov    DWORD PTR [eax+0x108],0x6
10093d3a:	00 00 00 
10093d3d:	eb 0d                	jmp    0x10093d4c
10093d3f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10093d42:	c7 80 08 01 00 00 0a 	mov    DWORD PTR [eax+0x108],0xa
10093d49:	00 00 00 
10093d4c:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10093d4f:	0f 57 c9             	xorps  xmm1,xmm1
10093d52:	f3 0f 10 81 3c 01 00 	movss  xmm0,DWORD PTR [ecx+0x13c]
10093d59:	00 
10093d5a:	0f 2e c1             	ucomiss xmm0,xmm1
10093d5d:	9f                   	lahf
10093d5e:	f6 c4 44             	test   ah,0x44
10093d61:	0f 8b 8c 00 00 00    	jnp    0x10093df3
10093d67:	ff b1 b4 00 00 00    	push   DWORD PTR [ecx+0xb4]
10093d6d:	ff 15 58 2f 22 10    	call   DWORD PTR ds:0x10222f58
10093d73:	83 c4 04             	add    esp,0x4
10093d76:	66 0f 6e c8          	movd   xmm1,eax
10093d7a:	0f 5b c9             	cvtdq2ps xmm1,xmm1
10093d7d:	f3 0f 5c 0d 90 13 1a 	subss  xmm1,DWORD PTR ds:0x101a1390
10093d84:	10 
10093d85:	0f 2f 0d 90 13 1a 10 	comiss xmm1,DWORD PTR ds:0x101a1390
10093d8c:	f3 0f 11 8e e0 00 00 	movss  DWORD PTR [esi+0xe0],xmm1
10093d93:	00 
10093d94:	0f 57 c9             	xorps  xmm1,xmm1
10093d97:	76 5a                	jbe    0x10093df3
10093d99:	f3 0f 10 87 00 01 00 	movss  xmm0,DWORD PTR [edi+0x100]
10093da0:	00 
10093da1:	0f 2e c1             	ucomiss xmm0,xmm1
10093da4:	9f                   	lahf
10093da5:	f6 c4 44             	test   ah,0x44
10093da8:	7b 1b                	jnp    0x10093dc5
10093daa:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10093daf:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
10093db3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10093db6:	f3 0f 11 80 e8 01 00 	movss  DWORD PTR [eax+0x1e8],xmm0
10093dbd:	00 
10093dbe:	b8 60 26 09 10       	mov    eax,0x10092660
10093dc3:	eb 05                	jmp    0x10093dca
10093dc5:	b8 10 26 09 10       	mov    eax,0x10092610
10093dca:	89 46 78             	mov    DWORD PTR [esi+0x78],eax
10093dcd:	8b 06                	mov    eax,DWORD PTR [esi]
10093dcf:	51                   	push   ecx
10093dd0:	8b ce                	mov    ecx,esi
10093dd2:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10093dd9:	ff 50 08             	call   DWORD PTR [eax+0x8]
10093ddc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10093de1:	5f                   	pop    edi
10093de2:	8b 00                	mov    eax,DWORD PTR [eax]
10093de4:	89 86 dc 00 00 00    	mov    DWORD PTR [esi+0xdc],eax
10093dea:	8b c6                	mov    eax,esi
10093dec:	5e                   	pop    esi
10093ded:	8b e5                	mov    esp,ebp
10093def:	5d                   	pop    ebp
10093df0:	c2 18 00             	ret    0x18
10093df3:	f3 0f 10 87 00 01 00 	movss  xmm0,DWORD PTR [edi+0x100]
10093dfa:	00 
10093dfb:	0f 2e c1             	ucomiss xmm0,xmm1
10093dfe:	9f                   	lahf
10093dff:	f6 c4 44             	test   ah,0x44
10093e02:	7b 1c                	jnp    0x10093e20
10093e04:	8b 06                	mov    eax,DWORD PTR [esi]
10093e06:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
10093e0d:	f3 0f 10 87 00 01 00 	movss  xmm0,DWORD PTR [edi+0x100]
10093e14:	00 
10093e15:	51                   	push   ecx
10093e16:	8b ce                	mov    ecx,esi
10093e18:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10093e1d:	ff 50 08             	call   DWORD PTR [eax+0x8]
10093e20:	5f                   	pop    edi
10093e21:	8b c6                	mov    eax,esi
10093e23:	5e                   	pop    esi
10093e24:	8b e5                	mov    esp,ebp
10093e26:	5d                   	pop    ebp
10093e27:	c2 18 00             	ret    0x18
