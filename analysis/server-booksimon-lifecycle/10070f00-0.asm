
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10070f00 <.text+0x6ff00>:
10070f00:	55                   	push   ebp
10070f01:	8b ec                	mov    ebp,esp
10070f03:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
10070f07:	56                   	push   esi
10070f08:	8b f1                	mov    esi,ecx
10070f0a:	0f 84 b9 01 00 00    	je     0x100710c9
10070f10:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10070f13:	81 a0 18 01 00 00 7f 	and    DWORD PTR [eax+0x118],0xffffff7f
10070f1a:	ff ff ff 
10070f1d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10070f20:	c7 86 80 03 00 00 02 	mov    DWORD PTR [esi+0x380],0x2
10070f27:	00 00 00 
10070f2a:	f3 0f 10 80 68 01 00 	movss  xmm0,DWORD PTR [eax+0x168]
10070f31:	00 
10070f32:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
10070f39:	9f                   	lahf
10070f3a:	f6 c4 44             	test   ah,0x44
10070f3d:	0f 8a 1d 01 00 00    	jp     0x10071060
10070f43:	57                   	push   edi
10070f44:	68 30 21 1a 10       	push   0x101a2130
10070f49:	6a 00                	push   0x0
10070f4b:	c6 46 0a 01          	mov    BYTE PTR [esi+0xa],0x1
10070f4f:	e8 0c 75 0a 00       	call   0x10118460
10070f54:	8b f8                	mov    edi,eax
10070f56:	83 c4 08             	add    esp,0x8
10070f59:	85 ff                	test   edi,edi
10070f5b:	0f 84 fe 00 00 00    	je     0x1007105f
10070f61:	8b 17                	mov    edx,DWORD PTR [edi]
10070f63:	8b cf                	mov    ecx,edi
10070f65:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
10070f6b:	85 c0                	test   eax,eax
10070f6d:	0f 84 ec 00 00 00    	je     0x1007105f
10070f73:	ff 77 04             	push   DWORD PTR [edi+0x4]
10070f76:	e8 65 16 fa ff       	call   0x100125e0
10070f7b:	8b f8                	mov    edi,eax
10070f7d:	83 c4 04             	add    esp,0x4
10070f80:	85 ff                	test   edi,edi
10070f82:	0f 84 d7 00 00 00    	je     0x1007105f
10070f88:	c6 87 f4 05 00 00 01 	mov    BYTE PTR [edi+0x5f4],0x1
10070f8f:	ba dc 96 1b 10       	mov    edx,0x101b96dc
10070f94:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10070f9a:	2b 91 98 00 00 00    	sub    edx,DWORD PTR [ecx+0x98]
10070fa0:	b9 04 97 1b 10       	mov    ecx,0x101b9704
10070fa5:	89 97 f8 05 00 00    	mov    DWORD PTR [edi+0x5f8],edx
10070fab:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10070fb0:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10070fb6:	89 8f fc 05 00 00    	mov    DWORD PTR [edi+0x5fc],ecx
10070fbc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10070fbf:	f3 0f 2c 80 b4 01 00 	cvttss2si eax,DWORD PTR [eax+0x1b4]
10070fc6:	00 
10070fc7:	89 87 00 06 00 00    	mov    DWORD PTR [edi+0x600],eax
10070fcd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10070fd0:	f3 0f 2c 80 64 01 00 	cvttss2si eax,DWORD PTR [eax+0x164]
10070fd7:	00 
10070fd8:	89 87 04 06 00 00    	mov    DWORD PTR [edi+0x604],eax
10070fde:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10070fe1:	8b 80 d0 01 00 00    	mov    eax,DWORD PTR [eax+0x1d0]
10070fe7:	89 87 08 06 00 00    	mov    DWORD PTR [edi+0x608],eax
10070fed:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10070ff0:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10070ff6:	6a 00                	push   0x0
10070ff8:	ff 35 20 66 22 10    	push   DWORD PTR ds:0x10226620
10070ffe:	6a 01                	push   0x1
10071000:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10071006:	6a 01                	push   0x1
10071008:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007100e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10071013:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10071019:	03 87 f8 05 00 00    	add    eax,DWORD PTR [edi+0x5f8]
1007101f:	50                   	push   eax
10071020:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10071026:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007102b:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10071031:	03 87 fc 05 00 00    	add    eax,DWORD PTR [edi+0x5fc]
10071037:	50                   	push   eax
10071038:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1007103e:	ff b7 04 06 00 00    	push   DWORD PTR [edi+0x604]
10071044:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1007104a:	ff b7 00 06 00 00    	push   DWORD PTR [edi+0x600]
10071050:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10071056:	83 c4 24             	add    esp,0x24
10071059:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1007105f:	5f                   	pop    edi
10071060:	8b 86 84 03 00 00    	mov    eax,DWORD PTR [esi+0x384]
10071066:	83 e8 00             	sub    eax,0x0
10071069:	74 18                	je     0x10071083
1007106b:	83 e8 01             	sub    eax,0x1
1007106e:	74 0c                	je     0x1007107c
10071070:	83 e8 01             	sub    eax,0x1
10071073:	75 1a                	jne    0x1007108f
10071075:	68 64 97 1b 10       	push   0x101b9764
1007107a:	eb 0c                	jmp    0x10071088
1007107c:	68 48 97 1b 10       	push   0x101b9748
10071081:	eb 05                	jmp    0x10071088
10071083:	68 28 97 1b 10       	push   0x101b9728
10071088:	8b ce                	mov    ecx,esi
1007108a:	e8 31 10 05 00       	call   0x100c20c0
1007108f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10071092:	ff b0 2c 01 00 00    	push   DWORD PTR [eax+0x12c]
10071098:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007109e:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100710a4:	83 c4 04             	add    esp,0x4
100710a7:	50                   	push   eax
100710a8:	e8 e3 e2 f9 ff       	call   0x1000f390
100710ad:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100710b2:	83 c4 08             	add    esp,0x8
100710b5:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
100710b8:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100710bc:	f3 0f 58 45 08       	addss  xmm0,DWORD PTR [ebp+0x8]
100710c1:	f3 0f 11 86 74 03 00 	movss  DWORD PTR [esi+0x374],xmm0
100710c8:	00 
100710c9:	5e                   	pop    esi
100710ca:	5d                   	pop    ebp
100710cb:	c2 10 00             	ret    0x10
