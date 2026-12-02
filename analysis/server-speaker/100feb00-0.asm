
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100feb00 <.text+0xfdb00>:
100feb00:	55                   	push   ebp
100feb01:	8b ec                	mov    ebp,esp
100feb03:	51                   	push   ecx
100feb04:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100feb0a:	56                   	push   esi
100feb0b:	57                   	push   edi
100feb0c:	8b f9                	mov    edi,ecx
100feb0e:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100feb11:	f3 0f 10 81 64 01 00 	movss  xmm0,DWORD PTR [ecx+0x164]
100feb18:	00 
100feb19:	0f 5a c0             	cvtps2pd xmm0,xmm0
100feb1c:	f2 0f 59 05 f8 1d 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1df8
100feb23:	10 
100feb24:	66 0f 5a c8          	cvtpd2ps xmm1,xmm0
100feb28:	f3 0f 10 05 78 0d 23 	movss  xmm0,DWORD PTR ds:0x10230d78
100feb2f:	10 
100feb30:	0f 2f 02             	comiss xmm0,DWORD PTR [edx]
100feb33:	72 31                	jb     0x100feb66
100feb35:	8b 37                	mov    esi,DWORD PTR [edi]
100feb37:	83 ec 08             	sub    esp,0x8
100feb3a:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
100feb41:	41 
100feb42:	c7 04 24 00 00 a0 40 	mov    DWORD PTR [esp],0x40a00000
100feb49:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100feb4f:	d8 05 78 0d 23 10    	fadd   DWORD PTR ds:0x10230d78
100feb55:	83 c4 04             	add    esp,0x4
100feb58:	8b cf                	mov    ecx,edi
100feb5a:	d9 1c 24             	fstp   DWORD PTR [esp]
100feb5d:	ff 56 10             	call   DWORD PTR [esi+0x10]
100feb60:	5f                   	pop    edi
100feb61:	5e                   	pop    esi
100feb62:	8b e5                	mov    esp,ebp
100feb64:	5d                   	pop    ebp
100feb65:	c3                   	ret
100feb66:	8b 87 dc 00 00 00    	mov    eax,DWORD PTR [edi+0xdc]
100feb6c:	85 c0                	test   eax,eax
100feb6e:	0f 84 07 01 00 00    	je     0x100fec7b
100feb74:	48                   	dec    eax
100feb75:	83 f8 0b             	cmp    eax,0xb
100feb78:	0f 87 f8 00 00 00    	ja     0x100fec76
100feb7e:	ff 24 85 c4 ec 0f 10 	jmp    DWORD PTR [eax*4+0x100fecc4]
100feb85:	be c4 eb 1d 10       	mov    esi,0x101debc4
100feb8a:	6a ff                	push   0xffffffff
100feb8c:	6a 64                	push   0x64
100feb8e:	6a 00                	push   0x0
100feb90:	83 ec 08             	sub    esp,0x8
100feb93:	c7 44 24 04 9a 99 99 	mov    DWORD PTR [esp+0x4],0x3e99999a
100feb9a:	3e 
100feb9b:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
100feba0:	56                   	push   esi
100feba1:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100feba7:	e8 a4 f8 ff ff       	call   0x100fe450
100febac:	83 c4 1c             	add    esp,0x1c
100febaf:	85 c0                	test   eax,eax
100febb1:	79 11                	jns    0x100febc4
100febb3:	56                   	push   esi
100febb4:	68 24 ec 1d 10       	push   0x101dec24
100febb9:	6a 01                	push   0x1
100febbb:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100febc1:	83 c4 0c             	add    esp,0xc
100febc4:	8b 37                	mov    esi,DWORD PTR [edi]
100febc6:	83 ec 08             	sub    esp,0x8
100febc9:	c7 44 24 04 00 00 07 	mov    DWORD PTR [esp+0x4],0x43070000
100febd0:	43 
100febd1:	c7 04 24 00 00 70 41 	mov    DWORD PTR [esp],0x41700000
100febd8:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100febde:	83 c4 04             	add    esp,0x4
100febe1:	8b cf                	mov    ecx,edi
100febe3:	d9 1c 24             	fstp   DWORD PTR [esp]
100febe6:	ff 56 08             	call   DWORD PTR [esi+0x8]
100febe9:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100febee:	5f                   	pop    edi
100febef:	5e                   	pop    esi
100febf0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100febf4:	f3 0f 58 05 24 97 1a 	addss  xmm0,DWORD PTR ds:0x101a9724
100febfb:	10 
100febfc:	f3 0f 11 05 78 0d 23 	movss  DWORD PTR ds:0x10230d78,xmm0
100fec03:	10 
100fec04:	8b e5                	mov    esp,ebp
100fec06:	5d                   	pop    ebp
100fec07:	c3                   	ret
100fec08:	be cc eb 1d 10       	mov    esi,0x101debcc
100fec0d:	e9 78 ff ff ff       	jmp    0x100feb8a
100fec12:	be d4 eb 1d 10       	mov    esi,0x101debd4
100fec17:	e9 6e ff ff ff       	jmp    0x100feb8a
100fec1c:	be dc eb 1d 10       	mov    esi,0x101debdc
100fec21:	e9 64 ff ff ff       	jmp    0x100feb8a
100fec26:	be e4 eb 1d 10       	mov    esi,0x101debe4
100fec2b:	e9 5a ff ff ff       	jmp    0x100feb8a
100fec30:	be ec eb 1d 10       	mov    esi,0x101debec
100fec35:	e9 50 ff ff ff       	jmp    0x100feb8a
100fec3a:	be f4 eb 1d 10       	mov    esi,0x101debf4
100fec3f:	e9 46 ff ff ff       	jmp    0x100feb8a
100fec44:	be fc eb 1d 10       	mov    esi,0x101debfc
100fec49:	e9 3c ff ff ff       	jmp    0x100feb8a
100fec4e:	be 04 ec 1d 10       	mov    esi,0x101dec04
100fec53:	e9 32 ff ff ff       	jmp    0x100feb8a
100fec58:	be 0c ec 1d 10       	mov    esi,0x101dec0c
100fec5d:	e9 28 ff ff ff       	jmp    0x100feb8a
100fec62:	be 14 ec 1d 10       	mov    esi,0x101dec14
100fec67:	e9 1e ff ff ff       	jmp    0x100feb8a
100fec6c:	be 1c ec 1d 10       	mov    esi,0x101dec1c
100fec71:	e9 14 ff ff ff       	jmp    0x100feb8a
100fec76:	8b 75 fc             	mov    esi,DWORD PTR [ebp-0x4]
100fec79:	eb 0c                	jmp    0x100fec87
100fec7b:	8b b1 d8 01 00 00    	mov    esi,DWORD PTR [ecx+0x1d8]
100fec81:	03 b2 98 00 00 00    	add    esi,DWORD PTR [edx+0x98]
100fec87:	80 3e 21             	cmp    BYTE PTR [esi],0x21
100fec8a:	0f 85 fa fe ff ff    	jne    0x100feb8a
100fec90:	6a 64                	push   0x64
100fec92:	6a 00                	push   0x0
100fec94:	83 ec 08             	sub    esp,0x8
100fec97:	8d 41 08             	lea    eax,[ecx+0x8]
100fec9a:	c7 44 24 04 9a 99 99 	mov    DWORD PTR [esp+0x4],0x3e99999a
100feca1:	3e 
100feca2:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
100feca7:	56                   	push   esi
100feca8:	50                   	push   eax
100feca9:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100fecaf:	e8 fc 95 01 00       	call   0x101182b0
100fecb4:	83 c4 1c             	add    esp,0x1c
100fecb7:	8b cf                	mov    ecx,edi
100fecb9:	e8 12 8e f1 ff       	call   0x10017ad0
100fecbe:	5f                   	pop    edi
100fecbf:	5e                   	pop    esi
100fecc0:	8b e5                	mov    esp,ebp
100fecc2:	5d                   	pop    ebp
100fecc3:	c3                   	ret
