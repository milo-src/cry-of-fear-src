
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101129a0 <.text+0x1119a0>:
101129a0:	56                   	push   esi
101129a1:	8b f1                	mov    esi,ecx
101129a3:	51                   	push   ecx
101129a4:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
101129ab:	8b 06                	mov    eax,DWORD PTR [esi]
101129ad:	ff 50 08             	call   DWORD PTR [eax+0x8]
101129b0:	8b ce                	mov    ecx,esi
101129b2:	e8 79 31 00 00       	call   0x10115b30
101129b7:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
101129ba:	85 c0                	test   eax,eax
101129bc:	74 6d                	je     0x10112a2b
101129be:	f7 81 a4 01 00 00 00 	test   DWORD PTR [ecx+0x1a4],0x8000
101129c5:	80 00 00 
101129c8:	0f 85 c4 00 00 00    	jne    0x10112a92
101129ce:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101129d3:	51                   	push   ecx
101129d4:	8b 89 cc 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1cc]
101129da:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
101129e1:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
101129e7:	6a 03                	push   0x3
101129e9:	56                   	push   esi
101129ea:	56                   	push   esi
101129eb:	51                   	push   ecx
101129ec:	e8 ff f5 fe ff       	call   0x10101ff0
101129f1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
101129f4:	83 c4 10             	add    esp,0x10
101129f7:	8b 88 f0 01 00 00    	mov    ecx,DWORD PTR [eax+0x1f0]
101129fd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10112a02:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10112a09:	6a 01                	push   0x1
10112a0b:	56                   	push   esi
10112a0c:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10112a12:	56                   	push   esi
10112a13:	51                   	push   ecx
10112a14:	e8 d7 f5 fe ff       	call   0x10101ff0
10112a19:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10112a1c:	83 c4 14             	add    esp,0x14
10112a1f:	81 88 a4 01 00 00 00 	or     DWORD PTR [eax+0x1a4],0x8000
10112a26:	80 00 00 
10112a29:	5e                   	pop    esi
10112a2a:	c3                   	ret
10112a2b:	f7 81 a4 01 00 00 00 	test   DWORD PTR [ecx+0x1a4],0x8000
10112a32:	80 00 00 
10112a35:	74 5b                	je     0x10112a92
10112a37:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10112a3c:	51                   	push   ecx
10112a3d:	8b 89 ec 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1ec]
10112a43:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10112a4a:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10112a50:	6a 03                	push   0x3
10112a52:	56                   	push   esi
10112a53:	56                   	push   esi
10112a54:	51                   	push   ecx
10112a55:	e8 96 f5 fe ff       	call   0x10101ff0
10112a5a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10112a5d:	83 c4 10             	add    esp,0x10
10112a60:	8b 88 f0 01 00 00    	mov    ecx,DWORD PTR [eax+0x1f0]
10112a66:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10112a6b:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10112a72:	6a 00                	push   0x0
10112a74:	56                   	push   esi
10112a75:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10112a7b:	56                   	push   esi
10112a7c:	51                   	push   ecx
10112a7d:	e8 6e f5 fe ff       	call   0x10101ff0
10112a82:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10112a85:	83 c4 14             	add    esp,0x14
10112a88:	81 a0 a4 01 00 00 ff 	and    DWORD PTR [eax+0x1a4],0xffff7fff
10112a8f:	7f ff ff 
10112a92:	5e                   	pop    esi
10112a93:	c3                   	ret
