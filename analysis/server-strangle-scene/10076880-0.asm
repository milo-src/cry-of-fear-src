
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10076880 <.text+0x75880>:
10076880:	55                   	push   ebp
10076881:	8b ec                	mov    ebp,esp
10076883:	51                   	push   ecx
10076884:	56                   	push   esi
10076885:	8b f1                	mov    esi,ecx
10076887:	57                   	push   edi
10076888:	8b 3d 88 31 22 10    	mov    edi,DWORD PTR ds:0x10223188
1007688e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10076891:	f3 0f 10 07          	movss  xmm0,DWORD PTR [edi]
10076895:	0f 2f 80 b8 01 00 00 	comiss xmm0,DWORD PTR [eax+0x1b8]
1007689c:	0f 86 4d 04 00 00    	jbe    0x10076cef
100768a2:	8b 96 dc 00 00 00    	mov    edx,DWORD PTR [esi+0xdc]
100768a8:	85 d2                	test   edx,edx
100768aa:	0f 84 84 00 00 00    	je     0x10076934
100768b0:	8b 8a ac 05 00 00    	mov    ecx,DWORD PTR [edx+0x5ac]
100768b6:	85 c9                	test   ecx,ecx
100768b8:	74 7a                	je     0x10076934
100768ba:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
100768c1:	75 71                	jne    0x10076934
100768c3:	68 f4 af 1b 10       	push   0x101baff4
100768c8:	e8 f3 b7 04 00       	call   0x100c20c0
100768cd:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
100768d3:	68 f4 af 1b 10       	push   0x101baff4
100768d8:	8b 80 ac 05 00 00    	mov    eax,DWORD PTR [eax+0x5ac]
100768de:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100768e1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100768e7:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100768ed:	83 c4 04             	add    esp,0x4
100768f0:	50                   	push   eax
100768f1:	e8 ea 8a f9 ff       	call   0x1000f3e0
100768f6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100768fb:	83 c4 04             	add    esp,0x4
100768fe:	8b ce                	mov    ecx,esi
10076900:	d8 00                	fadd   DWORD PTR [eax]
10076902:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10076905:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1007690c:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1007690f:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10076914:	f3 0f 11 80 b8 01 00 	movss  DWORD PTR [eax+0x1b8],xmm0
1007691b:	00 
1007691c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007691f:	c7 80 48 02 00 00 02 	mov    DWORD PTR [eax+0x248],0x2
10076926:	00 00 00 
10076929:	8b 06                	mov    eax,DWORD PTR [esi]
1007692b:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007692e:	5f                   	pop    edi
1007692f:	5e                   	pop    esi
10076930:	8b e5                	mov    esp,ebp
10076932:	5d                   	pop    ebp
10076933:	c3                   	ret
10076934:	8b c8                	mov    ecx,eax
10076936:	85 d2                	test   edx,edx
10076938:	74 73                	je     0x100769ad
1007693a:	83 b8 48 02 00 00 02 	cmp    DWORD PTR [eax+0x248],0x2
10076941:	75 6a                	jne    0x100769ad
10076943:	c7 82 0c 06 00 00 00 	mov    DWORD PTR [edx+0x60c],0x0
1007694a:	00 00 00 
1007694d:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
10076953:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10076956:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007695c:	6a 00                	push   0x0
1007695e:	ff 35 1c 66 22 10    	push   DWORD PTR ds:0x1022661c
10076964:	6a 01                	push   0x1
10076966:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007696c:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
10076972:	ff b0 0c 06 00 00    	push   DWORD PTR [eax+0x60c]
10076978:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007697e:	83 c4 14             	add    esp,0x14
10076981:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10076987:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
1007698d:	c7 80 d4 21 00 00 64 	mov    DWORD PTR [eax+0x21d4],0x64
10076994:	00 00 00 
10076997:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007699a:	c7 80 48 02 00 00 03 	mov    DWORD PTR [eax+0x248],0x3
100769a1:	00 00 00 
100769a4:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100769a7:	8b 3d 88 31 22 10    	mov    edi,DWORD PTR ds:0x10223188
100769ad:	83 b9 48 02 00 00 03 	cmp    DWORD PTR [ecx+0x248],0x3
100769b4:	0f 85 35 03 00 00    	jne    0x10076cef
100769ba:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
100769c0:	85 c0                	test   eax,eax
100769c2:	0f 84 27 03 00 00    	je     0x10076cef
100769c8:	8b 90 ac 05 00 00    	mov    edx,DWORD PTR [eax+0x5ac]
100769ce:	85 d2                	test   edx,edx
100769d0:	0f 84 19 03 00 00    	je     0x10076cef
100769d6:	f3 0f 10 07          	movss  xmm0,DWORD PTR [edi]
100769da:	0f 2f 81 b8 01 00 00 	comiss xmm0,DWORD PTR [ecx+0x1b8]
100769e1:	76 12                	jbe    0x100769f5
100769e3:	68 04 b0 1b 10       	push   0x101bb004
100769e8:	8b ca                	mov    ecx,edx
100769ea:	e8 d1 b6 04 00       	call   0x100c20c0
100769ef:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
100769f5:	8b 80 ac 05 00 00    	mov    eax,DWORD PTR [eax+0x5ac]
100769fb:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100769fe:	f7 80 84 01 00 00 01 	test   DWORD PTR [eax+0x184],0x801
10076a05:	08 00 00 
10076a08:	0f 84 e1 02 00 00    	je     0x10076cef
10076a0e:	6a 02                	push   0x2
10076a10:	6a 00                	push   0x0
10076a12:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10076a18:	83 c4 08             	add    esp,0x8
10076a1b:	83 e8 00             	sub    eax,0x0
10076a1e:	0f 84 1a 01 00 00    	je     0x10076b3e
10076a24:	83 e8 01             	sub    eax,0x1
10076a27:	0f 84 8a 00 00 00    	je     0x10076ab7
10076a2d:	83 e8 01             	sub    eax,0x1
10076a30:	0f 85 98 01 00 00    	jne    0x10076bce
10076a36:	6a 64                	push   0x64
10076a38:	50                   	push   eax
10076a39:	83 ec 08             	sub    esp,0x8
10076a3c:	89 44 24 04          	mov    DWORD PTR [esp+0x4],eax
10076a40:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10076a47:	68 7c b0 1b 10       	push   0x101bb07c
10076a4c:	50                   	push   eax
10076a4d:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
10076a53:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10076a56:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10076a5c:	e8 8f 5f 08 00       	call   0x100fc9f0
10076a61:	8b 8e dc 00 00 00    	mov    ecx,DWORD PTR [esi+0xdc]
10076a67:	83 c4 1c             	add    esp,0x1c
10076a6a:	8b 89 ac 05 00 00    	mov    ecx,DWORD PTR [ecx+0x5ac]
10076a70:	68 9c b0 1b 10       	push   0x101bb09c
10076a75:	e8 46 b6 04 00       	call   0x100c20c0
10076a7a:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
10076a80:	68 9c b0 1b 10       	push   0x101bb09c
10076a85:	8b 80 ac 05 00 00    	mov    eax,DWORD PTR [eax+0x5ac]
10076a8b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10076a8e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10076a94:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10076a9a:	83 c4 04             	add    esp,0x4
10076a9d:	50                   	push   eax
10076a9e:	e8 3d 89 f9 ff       	call   0x1000f3e0
10076aa3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10076aa8:	d8 00                	fadd   DWORD PTR [eax]
10076aaa:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10076aad:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10076ab2:	e9 09 01 00 00       	jmp    0x10076bc0
10076ab7:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
10076abd:	6a 64                	push   0x64
10076abf:	6a 00                	push   0x0
10076ac1:	83 ec 08             	sub    esp,0x8
10076ac4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10076ac7:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10076ace:	00 
10076acf:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10076ad6:	68 48 b0 1b 10       	push   0x101bb048
10076adb:	6a 00                	push   0x0
10076add:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10076ae3:	e8 08 5f 08 00       	call   0x100fc9f0
10076ae8:	8b 8e dc 00 00 00    	mov    ecx,DWORD PTR [esi+0xdc]
10076aee:	83 c4 1c             	add    esp,0x1c
10076af1:	8b 89 ac 05 00 00    	mov    ecx,DWORD PTR [ecx+0x5ac]
10076af7:	68 68 b0 1b 10       	push   0x101bb068
10076afc:	e8 bf b5 04 00       	call   0x100c20c0
10076b01:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
10076b07:	68 68 b0 1b 10       	push   0x101bb068
10076b0c:	8b 80 ac 05 00 00    	mov    eax,DWORD PTR [eax+0x5ac]
10076b12:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10076b15:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10076b1b:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10076b21:	83 c4 04             	add    esp,0x4
10076b24:	50                   	push   eax
10076b25:	e8 b6 88 f9 ff       	call   0x1000f3e0
10076b2a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10076b2f:	d8 00                	fadd   DWORD PTR [eax]
10076b31:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10076b34:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10076b39:	e9 82 00 00 00       	jmp    0x10076bc0
10076b3e:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
10076b44:	6a 64                	push   0x64
10076b46:	6a 00                	push   0x0
10076b48:	83 ec 08             	sub    esp,0x8
10076b4b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10076b4e:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10076b55:	00 
10076b56:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10076b5d:	68 14 b0 1b 10       	push   0x101bb014
10076b62:	6a 00                	push   0x0
10076b64:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10076b6a:	e8 81 5e 08 00       	call   0x100fc9f0
10076b6f:	8b 8e dc 00 00 00    	mov    ecx,DWORD PTR [esi+0xdc]
10076b75:	83 c4 1c             	add    esp,0x1c
10076b78:	8b 89 ac 05 00 00    	mov    ecx,DWORD PTR [ecx+0x5ac]
10076b7e:	68 34 b0 1b 10       	push   0x101bb034
10076b83:	e8 38 b5 04 00       	call   0x100c20c0
10076b88:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
10076b8e:	68 34 b0 1b 10       	push   0x101bb034
10076b93:	8b 80 ac 05 00 00    	mov    eax,DWORD PTR [eax+0x5ac]
10076b99:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10076b9c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10076ba2:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10076ba8:	83 c4 04             	add    esp,0x4
10076bab:	50                   	push   eax
10076bac:	e8 2f 88 f9 ff       	call   0x1000f3e0
10076bb1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10076bb6:	d8 00                	fadd   DWORD PTR [eax]
10076bb8:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10076bbb:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10076bc0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10076bc3:	83 c4 08             	add    esp,0x8
10076bc6:	f3 0f 11 80 b8 01 00 	movss  DWORD PTR [eax+0x1b8],xmm0
10076bcd:	00 
10076bce:	8d 8e e0 00 00 00    	lea    ecx,[esi+0xe0]
10076bd4:	e8 a7 0b fa ff       	call   0x10017780
10076bd9:	85 c0                	test   eax,eax
10076bdb:	0f 84 0e 01 00 00    	je     0x10076cef
10076be1:	8d 8e e0 00 00 00    	lea    ecx,[esi+0xe0]
10076be7:	e8 b4 0b fa ff       	call   0x100177a0
10076bec:	8b 8e dc 00 00 00    	mov    ecx,DWORD PTR [esi+0xdc]
10076bf2:	6a 00                	push   0x0
10076bf4:	8b 10                	mov    edx,DWORD PTR [eax]
10076bf6:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
10076bf9:	51                   	push   ecx
10076bfa:	c7 04 24 00 00 c8 41 	mov    DWORD PTR [esp],0x41c80000
10076c01:	51                   	push   ecx
10076c02:	51                   	push   ecx
10076c03:	8b c8                	mov    ecx,eax
10076c05:	ff 52 64             	call   DWORD PTR [edx+0x64]
10076c08:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
10076c0e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10076c11:	f3 0f 10 80 64 01 00 	movss  xmm0,DWORD PTR [eax+0x164]
10076c18:	00 
10076c19:	f3 0f 5c 05 30 b1 1b 	subss  xmm0,DWORD PTR ds:0x101bb130
10076c20:	10 
10076c21:	f3 0f 11 80 64 01 00 	movss  DWORD PTR [eax+0x164],xmm0
10076c28:	00 
10076c29:	8b 8e dc 00 00 00    	mov    ecx,DWORD PTR [esi+0xdc]
10076c2f:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
10076c36:	10 
10076c37:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10076c3a:	0f 2f 80 64 01 00 00 	comiss xmm0,DWORD PTR [eax+0x164]
10076c41:	0f 82 a8 00 00 00    	jb     0x10076cef
10076c47:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10076c4a:	83 b8 cc 01 00 00 00 	cmp    DWORD PTR [eax+0x1cc],0x0
10076c51:	0f 84 98 00 00 00    	je     0x10076cef
10076c57:	8b 89 ac 05 00 00    	mov    ecx,DWORD PTR [ecx+0x5ac]
10076c5d:	68 b0 b0 1b 10       	push   0x101bb0b0
10076c62:	e8 59 b4 04 00       	call   0x100c20c0
10076c67:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
10076c6d:	6a 64                	push   0x64
10076c6f:	6a 00                	push   0x0
10076c71:	83 ec 08             	sub    esp,0x8
10076c74:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10076c77:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10076c7e:	00 
10076c7f:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x3f800000
10076c86:	00 80 3f 
10076c89:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
10076c8f:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10076c96:	68 c0 b0 1b 10       	push   0x101bb0c0
10076c9b:	6a 00                	push   0x0
10076c9d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10076ca0:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10076ca6:	e8 45 5d 08 00       	call   0x100fc9f0
10076cab:	8b 86 dc 00 00 00    	mov    eax,DWORD PTR [esi+0xdc]
10076cb1:	83 c4 18             	add    esp,0x18
10076cb4:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10076cb7:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10076cbe:	6a 03                	push   0x3
10076cc0:	50                   	push   eax
10076cc1:	50                   	push   eax
10076cc2:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10076cc7:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10076ccd:	03 81 cc 01 00 00    	add    eax,DWORD PTR [ecx+0x1cc]
10076cd3:	50                   	push   eax
10076cd4:	e8 17 b3 08 00       	call   0x10101ff0
10076cd9:	56                   	push   esi
10076cda:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
10076ce1:	e8 1a 2c 0a 00       	call   0x10119900
10076ce6:	83 c4 18             	add    esp,0x18
10076ce9:	5f                   	pop    edi
10076cea:	5e                   	pop    esi
10076ceb:	8b e5                	mov    esp,ebp
10076ced:	5d                   	pop    ebp
10076cee:	c3                   	ret
10076cef:	8b 06                	mov    eax,DWORD PTR [esi]
10076cf1:	51                   	push   ecx
10076cf2:	8b ce                	mov    ecx,esi
10076cf4:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10076cfb:	ff 50 08             	call   DWORD PTR [eax+0x8]
10076cfe:	5f                   	pop    edi
10076cff:	5e                   	pop    esi
10076d00:	8b e5                	mov    esp,ebp
10076d02:	5d                   	pop    ebp
10076d03:	c3                   	ret
