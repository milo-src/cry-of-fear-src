
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10078ae0 <.text+0x77ae0>:
10078ae0:	55                   	push   ebp
10078ae1:	8b ec                	mov    ebp,esp
10078ae3:	81 ec 9c 00 00 00    	sub    esp,0x9c
10078ae9:	a1 00 06 19 10       	mov    eax,ds:0x10190600
10078aee:	33 c5                	xor    eax,ebp
10078af0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10078af3:	80 3d 40 33 54 10 00 	cmp    BYTE PTR ds:0x10543340,0x0
10078afa:	74 1c                	je     0x10078b18
10078afc:	68 74 f8 14 10       	push   0x1014f874
10078b01:	ff 15 54 26 1b 10    	call   DWORD PTR ds:0x101b2654
10078b07:	83 c4 04             	add    esp,0x4
10078b0a:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10078b0d:	33 cd                	xor    ecx,ebp
10078b0f:	e8 ac b7 03 00       	call   0x100b42c0
10078b14:	8b e5                	mov    esp,ebp
10078b16:	5d                   	pop    ebp
10078b17:	c3                   	ret
10078b18:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
10078b1d:	85 c0                	test   eax,eax
10078b1f:	0f 84 9e 00 00 00    	je     0x10078bc3
10078b25:	8b 88 2c 14 00 00    	mov    ecx,DWORD PTR [eax+0x142c]
10078b2b:	85 c9                	test   ecx,ecx
10078b2d:	74 25                	je     0x10078b54
10078b2f:	80 b9 9c 03 00 00 00 	cmp    BYTE PTR [ecx+0x39c],0x0
10078b36:	74 1c                	je     0x10078b54
10078b38:	68 84 f8 14 10       	push   0x1014f884
10078b3d:	ff 15 54 26 1b 10    	call   DWORD PTR ds:0x101b2654
10078b43:	83 c4 04             	add    esp,0x4
10078b46:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10078b49:	33 cd                	xor    ecx,ebp
10078b4b:	e8 70 b7 03 00       	call   0x100b42c0
10078b50:	8b e5                	mov    esp,ebp
10078b52:	5d                   	pop    ebp
10078b53:	c3                   	ret
10078b54:	8b 88 88 14 00 00    	mov    ecx,DWORD PTR [eax+0x1488]
10078b5a:	85 c9                	test   ecx,ecx
10078b5c:	74 65                	je     0x10078bc3
10078b5e:	80 b9 bc 00 00 00 00 	cmp    BYTE PTR [ecx+0xbc],0x0
10078b65:	74 5c                	je     0x10078bc3
10078b67:	80 b9 bd 00 00 00 00 	cmp    BYTE PTR [ecx+0xbd],0x0
10078b6e:	75 53                	jne    0x10078bc3
10078b70:	c6 05 b8 27 1b 10 00 	mov    BYTE PTR ds:0x101b27b8,0x0
10078b77:	8b 80 88 14 00 00    	mov    eax,DWORD PTR [eax+0x1488]
10078b7d:	68 ff 00 00 00       	push   0xff
10078b82:	68 ff 00 00 00       	push   0xff
10078b87:	68 ff 00 00 00       	push   0xff
10078b8c:	c6 80 be 00 00 00 01 	mov    BYTE PTR [eax+0xbe],0x1
10078b93:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
10078b98:	68 ff 00 00 00       	push   0xff
10078b9d:	8b 80 88 14 00 00    	mov    eax,DWORD PTR [eax+0x1488]
10078ba3:	c6 80 cc 00 00 00 00 	mov    BYTE PTR [eax+0xcc],0x0
10078baa:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
10078baf:	8b 80 88 14 00 00    	mov    eax,DWORD PTR [eax+0x1488]
10078bb5:	8b 88 b4 02 00 00    	mov    ecx,DWORD PTR [eax+0x2b4]
10078bbb:	8b 01                	mov    eax,DWORD PTR [ecx]
10078bbd:	ff 90 20 01 00 00    	call   DWORD PTR [eax+0x120]
10078bc3:	83 3d c0 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bc0,0x0
10078bca:	74 0e                	je     0x10078bda
10078bcc:	68 90 f8 14 10       	push   0x1014f890
10078bd1:	ff 15 54 26 1b 10    	call   DWORD PTR ds:0x101b2654
10078bd7:	83 c4 04             	add    esp,0x4
10078bda:	a1 10 2f 1b 10       	mov    eax,ds:0x101b2f10
10078bdf:	85 c0                	test   eax,eax
10078be1:	7e 09                	jle    0x10078bec
10078be3:	83 f8 05             	cmp    eax,0x5
10078be6:	0f 8e 05 01 00 00    	jle    0x10078cf1
10078bec:	83 3d b8 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bb8,0x0
10078bf3:	0f 84 c8 00 00 00    	je     0x10078cc1
10078bf9:	53                   	push   ebx
10078bfa:	f3 0f 2c 1d dc 58 54 	cvttss2si ebx,DWORD PTR ds:0x105458dc
10078c01:	10 
10078c02:	56                   	push   esi
10078c03:	57                   	push   edi
10078c04:	6a 00                	push   0x0
10078c06:	8d 85 64 ff ff ff    	lea    eax,[ebp-0x9c]
10078c0c:	50                   	push   eax
10078c0d:	8d 85 70 ff ff ff    	lea    eax,[ebp-0x90]
10078c13:	50                   	push   eax
10078c14:	f3 0f 2c 3d e0 58 54 	cvttss2si edi,DWORD PTR ds:0x105458e0
10078c1b:	10 
10078c1c:	68 c0 95 55 10       	push   0x105595c0
10078c21:	f3 0f 2c 35 e4 58 54 	cvttss2si esi,DWORD PTR ds:0x105458e4
10078c28:	10 
10078c29:	ff 15 68 26 1b 10    	call   DWORD PTR ds:0x101b2668
10078c2f:	f3 0f 10 0d a0 de 14 	movss  xmm1,DWORD PTR ds:0x1014dea0
10078c36:	10 
10078c37:	f3 0f 10 85 78 ff ff 	movss  xmm0,DWORD PTR [ebp-0x88]
10078c3e:	ff 
10078c3f:	f3 0f 59 c1          	mulss  xmm0,xmm1
10078c43:	f3 0f 58 05 e4 58 54 	addss  xmm0,DWORD PTR ds:0x105458e4
10078c4a:	10 
10078c4b:	f3 0f 2c c0          	cvttss2si eax,xmm0
10078c4f:	f3 0f 10 85 74 ff ff 	movss  xmm0,DWORD PTR [ebp-0x8c]
10078c56:	ff 
10078c57:	f3 0f 59 c1          	mulss  xmm0,xmm1
10078c5b:	50                   	push   eax
10078c5c:	f3 0f 58 05 e0 58 54 	addss  xmm0,DWORD PTR ds:0x105458e0
10078c63:	10 
10078c64:	f3 0f 2c c0          	cvttss2si eax,xmm0
10078c68:	f3 0f 10 85 70 ff ff 	movss  xmm0,DWORD PTR [ebp-0x90]
10078c6f:	ff 
10078c70:	f3 0f 59 c1          	mulss  xmm0,xmm1
10078c74:	50                   	push   eax
10078c75:	f3 0f 58 05 dc 58 54 	addss  xmm0,DWORD PTR ds:0x105458dc
10078c7c:	10 
10078c7d:	f3 0f 2c c0          	cvttss2si eax,xmm0
10078c81:	50                   	push   eax
10078c82:	8d 45 bc             	lea    eax,[ebp-0x44]
10078c85:	68 a0 f8 14 10       	push   0x1014f8a0
10078c8a:	50                   	push   eax
10078c8b:	e8 70 3c f9 ff       	call   0x1000c900
10078c90:	8d 45 bc             	lea    eax,[ebp-0x44]
10078c93:	50                   	push   eax
10078c94:	ff 15 54 26 1b 10    	call   DWORD PTR ds:0x101b2654
10078c9a:	56                   	push   esi
10078c9b:	57                   	push   edi
10078c9c:	53                   	push   ebx
10078c9d:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
10078ca3:	68 bc f8 14 10       	push   0x1014f8bc
10078ca8:	50                   	push   eax
10078ca9:	e8 52 3c f9 ff       	call   0x1000c900
10078cae:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
10078cb4:	50                   	push   eax
10078cb5:	ff 15 54 26 1b 10    	call   DWORD PTR ds:0x101b2654
10078cbb:	83 c4 40             	add    esp,0x40
10078cbe:	5f                   	pop    edi
10078cbf:	5e                   	pop    esi
10078cc0:	5b                   	pop    ebx
10078cc1:	83 3d d8 36 54 10 00 	cmp    DWORD PTR ds:0x105436d8,0x0
10078cc8:	74 0e                	je     0x10078cd8
10078cca:	68 24 f8 14 10       	push   0x1014f824
10078ccf:	ff 15 54 26 1b 10    	call   DWORD PTR ds:0x101b2654
10078cd5:	83 c4 04             	add    esp,0x4
10078cd8:	68 98 34 54 10       	push   0x10543498
10078cdd:	e8 9e 1a 00 00       	call   0x1007a780
10078ce2:	83 c4 04             	add    esp,0x4
10078ce5:	b9 88 da 18 10       	mov    ecx,0x1018da88
10078cea:	6a 01                	push   0x1
10078cec:	e8 2f dd ff ff       	call   0x10076a20
10078cf1:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10078cf4:	33 cd                	xor    ecx,ebp
10078cf6:	e8 c5 b5 03 00       	call   0x100b42c0
10078cfb:	8b e5                	mov    esp,ebp
10078cfd:	5d                   	pop    ebp
10078cfe:	c3                   	ret
