
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002e940 <.text+0x2d940>:
1002e940:	55                   	push   ebp
1002e941:	8b ec                	mov    ebp,esp
1002e943:	83 ec 18             	sub    esp,0x18
1002e946:	56                   	push   esi
1002e947:	8b f1                	mov    esi,ecx
1002e949:	8b 06                	mov    eax,DWORD PTR [esi]
1002e94b:	c6 86 a4 03 00 00 00 	mov    BYTE PTR [esi+0x3a4],0x0
1002e952:	ff 50 30             	call   DWORD PTR [eax+0x30]
1002e955:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002e958:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
1002e95e:	85 d2                	test   edx,edx
1002e960:	74 10                	je     0x1002e972
1002e962:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002e967:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1002e96d:	03 c2                	add    eax,edx
1002e96f:	50                   	push   eax
1002e970:	eb 05                	jmp    0x1002e977
1002e972:	68 54 d0 1a 10       	push   0x101ad054
1002e977:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1002e97d:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1002e983:	83 c4 08             	add    esp,0x8
1002e986:	c7 45 f4 00 00 80 41 	mov    DWORD PTR [ebp-0xc],0x41800000
1002e98d:	8d 45 f4             	lea    eax,[ebp-0xc]
1002e990:	c7 45 f8 00 00 80 41 	mov    DWORD PTR [ebp-0x8],0x41800000
1002e997:	c7 45 fc 00 00 10 42 	mov    DWORD PTR [ebp-0x4],0x42100000
1002e99e:	c7 45 e8 00 00 80 c1 	mov    DWORD PTR [ebp-0x18],0xc1800000
1002e9a5:	50                   	push   eax
1002e9a6:	8d 45 e8             	lea    eax,[ebp-0x18]
1002e9a9:	c7 45 ec 00 00 80 c1 	mov    DWORD PTR [ebp-0x14],0xc1800000
1002e9b0:	50                   	push   eax
1002e9b1:	ff 76 04             	push   DWORD PTR [esi+0x4]
1002e9b4:	c7 45 f0 00 00 10 c2 	mov    DWORD PTR [ebp-0x10],0xc2100000
1002e9bb:	e8 70 b6 0e 00       	call   0x1011a030
1002e9c0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002e9c3:	83 c4 0c             	add    esp,0xc
1002e9c6:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1002e9cd:	00 00 00 
1002e9d0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002e9d3:	c7 80 08 01 00 00 04 	mov    DWORD PTR [eax+0x108],0x4
1002e9da:	00 00 00 
1002e9dd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002e9e0:	c7 86 1c 03 00 00 ff 	mov    DWORD PTR [esi+0x31c],0xffffffff
1002e9e7:	ff ff ff 
1002e9ea:	f3 0f 10 05 d0 67 22 	movss  xmm0,DWORD PTR ds:0x102267d0
1002e9f1:	10 
1002e9f2:	f3 0f 11 80 64 01 00 	movss  DWORD PTR [eax+0x164],xmm0
1002e9f9:	00 
1002e9fa:	83 be 68 03 00 00 00 	cmp    DWORD PTR [esi+0x368],0x0
1002ea01:	c7 86 08 02 00 00 00 	mov    DWORD PTR [esi+0x208],0x3f000000
1002ea08:	00 00 3f 
1002ea0b:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
1002ea12:	00 00 00 
1002ea15:	c7 86 70 03 00 00 02 	mov    DWORD PTR [esi+0x370],0x2
1002ea1c:	00 00 00 
1002ea1f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002ea24:	8b 00                	mov    eax,DWORD PTR [eax]
1002ea26:	89 86 80 03 00 00    	mov    DWORD PTR [esi+0x380],eax
1002ea2c:	75 3a                	jne    0x1002ea68
1002ea2e:	57                   	push   edi
1002ea2f:	68 30 21 1a 10       	push   0x101a2130
1002ea34:	6a 00                	push   0x0
1002ea36:	e8 25 9a 0e 00       	call   0x10118460
1002ea3b:	8b f8                	mov    edi,eax
1002ea3d:	83 c4 08             	add    esp,0x8
1002ea40:	85 ff                	test   edi,edi
1002ea42:	74 23                	je     0x1002ea67
1002ea44:	8b 17                	mov    edx,DWORD PTR [edi]
1002ea46:	8b cf                	mov    ecx,edi
1002ea48:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
1002ea4e:	85 c0                	test   eax,eax
1002ea50:	74 15                	je     0x1002ea67
1002ea52:	ff 77 04             	push   DWORD PTR [edi+0x4]
1002ea55:	e8 86 3b fe ff       	call   0x100125e0
1002ea5a:	83 c4 04             	add    esp,0x4
1002ea5d:	85 c0                	test   eax,eax
1002ea5f:	74 06                	je     0x1002ea67
1002ea61:	89 86 68 03 00 00    	mov    DWORD PTR [esi+0x368],eax
1002ea67:	5f                   	pop    edi
1002ea68:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002ea6b:	8b ce                	mov    ecx,esi
1002ea6d:	c7 80 a4 01 00 00 80 	mov    DWORD PTR [eax+0x1a4],0x80
1002ea74:	00 00 00 
1002ea77:	8b 06                	mov    eax,DWORD PTR [esi]
1002ea79:	ff 90 3c 01 00 00    	call   DWORD PTR [eax+0x13c]
1002ea7f:	5e                   	pop    esi
1002ea80:	8b e5                	mov    esp,ebp
1002ea82:	5d                   	pop    ebp
1002ea83:	c3                   	ret
