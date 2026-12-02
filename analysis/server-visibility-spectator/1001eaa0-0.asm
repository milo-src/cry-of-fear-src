
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001eaa0 <.text+0x1daa0>:
1001eaa0:	55                   	push   ebp
1001eaa1:	8b ec                	mov    ebp,esp
1001eaa3:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1001eaa6:	83 ec 0c             	sub    esp,0xc
1001eaa9:	56                   	push   esi
1001eaaa:	57                   	push   edi
1001eaab:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1001eaae:	85 ff                	test   edi,edi
1001eab0:	0f 44 f8             	cmove  edi,eax
1001eab3:	f6 80 28 02 00 00 08 	test   BYTE PTR [eax+0x228],0x8
1001eaba:	8b f7                	mov    esi,edi
1001eabc:	0f 84 dc 00 00 00    	je     0x1001eb9e
1001eac2:	8b f0                	mov    esi,eax
1001eac4:	8b 46 7c             	mov    eax,DWORD PTR [esi+0x7c]
1001eac7:	8b f7                	mov    esi,edi
1001eac9:	85 c0                	test   eax,eax
1001eacb:	0f 84 ca 00 00 00    	je     0x1001eb9b
1001ead1:	53                   	push   ebx
1001ead2:	ff 70 04             	push   DWORD PTR [eax+0x4]
1001ead5:	e8 06 3b ff ff       	call   0x100125e0
1001eada:	8b d8                	mov    ebx,eax
1001eadc:	83 c4 04             	add    esp,0x4
1001eadf:	85 db                	test   ebx,ebx
1001eae1:	0f 84 b3 00 00 00    	je     0x1001eb9a
1001eae7:	8d 8b 80 03 00 00    	lea    ecx,[ebx+0x380]
1001eaed:	e8 8e 8c ff ff       	call   0x10017780
1001eaf2:	85 c0                	test   eax,eax
1001eaf4:	75 26                	jne    0x1001eb1c
1001eaf6:	8d 8b 90 03 00 00    	lea    ecx,[ebx+0x390]
1001eafc:	e8 7f 8c ff ff       	call   0x10017780
1001eb01:	85 c0                	test   eax,eax
1001eb03:	75 17                	jne    0x1001eb1c
1001eb05:	8d 8b 88 03 00 00    	lea    ecx,[ebx+0x388]
1001eb0b:	e8 70 8c ff ff       	call   0x10017780
1001eb10:	85 c0                	test   eax,eax
1001eb12:	75 08                	jne    0x1001eb1c
1001eb14:	39 83 ac 05 00 00    	cmp    DWORD PTR [ebx+0x5ac],eax
1001eb1a:	74 7e                	je     0x1001eb9a
1001eb1c:	8d 8b 80 03 00 00    	lea    ecx,[ebx+0x380]
1001eb22:	8b f7                	mov    esi,edi
1001eb24:	e8 57 8c ff ff       	call   0x10017780
1001eb29:	85 c0                	test   eax,eax
1001eb2b:	74 14                	je     0x1001eb41
1001eb2d:	8d 8b 80 03 00 00    	lea    ecx,[ebx+0x380]
1001eb33:	e8 68 8c ff ff       	call   0x100177a0
1001eb38:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1001eb3b:	8b b0 0c 02 00 00    	mov    esi,DWORD PTR [eax+0x20c]
1001eb41:	8d 8b 88 03 00 00    	lea    ecx,[ebx+0x388]
1001eb47:	e8 34 8c ff ff       	call   0x10017780
1001eb4c:	85 c0                	test   eax,eax
1001eb4e:	74 14                	je     0x1001eb64
1001eb50:	8d 8b 88 03 00 00    	lea    ecx,[ebx+0x388]
1001eb56:	e8 45 8c ff ff       	call   0x100177a0
1001eb5b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1001eb5e:	8b b0 0c 02 00 00    	mov    esi,DWORD PTR [eax+0x20c]
1001eb64:	8d 8b 90 03 00 00    	lea    ecx,[ebx+0x390]
1001eb6a:	e8 11 8c ff ff       	call   0x10017780
1001eb6f:	85 c0                	test   eax,eax
1001eb71:	74 14                	je     0x1001eb87
1001eb73:	8d 8b 90 03 00 00    	lea    ecx,[ebx+0x390]
1001eb79:	e8 22 8c ff ff       	call   0x100177a0
1001eb7e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1001eb81:	8b b0 0c 02 00 00    	mov    esi,DWORD PTR [eax+0x20c]
1001eb87:	8b 83 ac 05 00 00    	mov    eax,DWORD PTR [ebx+0x5ac]
1001eb8d:	85 c0                	test   eax,eax
1001eb8f:	74 09                	je     0x1001eb9a
1001eb91:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1001eb94:	8b b0 0c 02 00 00    	mov    esi,DWORD PTR [eax+0x20c]
1001eb9a:	5b                   	pop    ebx
1001eb9b:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1001eb9e:	f7 80 28 02 00 00 00 	test   DWORD PTR [eax+0x228],0x100000
1001eba5:	00 10 00 
1001eba8:	74 18                	je     0x1001ebc2
1001ebaa:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1001ebad:	5f                   	pop    edi
1001ebae:	5e                   	pop    esi
1001ebaf:	c7 00 00 00 00 00    	mov    DWORD PTR [eax],0x0
1001ebb5:	8b 45 14             	mov    eax,DWORD PTR [ebp+0x14]
1001ebb8:	c7 00 00 00 00 00    	mov    DWORD PTR [eax],0x0
1001ebbe:	8b e5                	mov    esp,ebp
1001ebc0:	5d                   	pop    ebp
1001ebc1:	c3                   	ret
1001ebc2:	f3 0f 10 8e f8 01 00 	movss  xmm1,DWORD PTR [esi+0x1f8]
1001ebc9:	00 
1001ebca:	f3 0f 10 96 fc 01 00 	movss  xmm2,DWORD PTR [esi+0x1fc]
1001ebd1:	00 
1001ebd2:	f3 0f 10 9e 00 02 00 	movss  xmm3,DWORD PTR [esi+0x200]
1001ebd9:	00 
1001ebda:	f3 0f 58 8e 88 00 00 	addss  xmm1,DWORD PTR [esi+0x88]
1001ebe1:	00 
1001ebe2:	f3 0f 58 96 8c 00 00 	addss  xmm2,DWORD PTR [esi+0x8c]
1001ebe9:	00 
1001ebea:	f3 0f 58 9e 90 00 00 	addss  xmm3,DWORD PTR [esi+0x90]
1001ebf1:	00 
1001ebf2:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
1001ebf7:	f3 0f 11 55 f8       	movss  DWORD PTR [ebp-0x8],xmm2
1001ebfc:	f3 0f 11 5d fc       	movss  DWORD PTR [ebp-0x4],xmm3
1001ec01:	f7 86 28 02 00 00 00 	test   DWORD PTR [esi+0x228],0x4000
1001ec08:	40 00 00 
1001ec0b:	74 22                	je     0x1001ec2f
1001ec0d:	f3 0f 5c 1d e8 1e 1a 	subss  xmm3,DWORD PTR ds:0x101a1ee8
1001ec14:	10 
1001ec15:	0f 57 c0             	xorps  xmm0,xmm0
1001ec18:	f3 0f 58 c8          	addss  xmm1,xmm0
1001ec1c:	f3 0f 58 d0          	addss  xmm2,xmm0
1001ec20:	f3 0f 11 5d fc       	movss  DWORD PTR [ebp-0x4],xmm3
1001ec25:	f3 0f 11 4d f4       	movss  DWORD PTR [ebp-0xc],xmm1
1001ec2a:	f3 0f 11 55 f8       	movss  DWORD PTR [ebp-0x8],xmm2
1001ec2f:	8d 45 f4             	lea    eax,[ebp-0xc]
1001ec32:	50                   	push   eax
1001ec33:	ff 15 38 31 22 10    	call   DWORD PTR ds:0x10223138
1001ec39:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
1001ec3c:	89 01                	mov    DWORD PTR [ecx],eax
1001ec3e:	8d 45 f4             	lea    eax,[ebp-0xc]
1001ec41:	50                   	push   eax
1001ec42:	ff 15 3c 31 22 10    	call   DWORD PTR ds:0x1022313c
1001ec48:	8b 4d 14             	mov    ecx,DWORD PTR [ebp+0x14]
1001ec4b:	83 c4 08             	add    esp,0x8
1001ec4e:	5f                   	pop    edi
1001ec4f:	89 01                	mov    DWORD PTR [ecx],eax
1001ec51:	5e                   	pop    esi
1001ec52:	8b e5                	mov    esp,ebp
1001ec54:	5d                   	pop    ebp
1001ec55:	c3                   	ret
