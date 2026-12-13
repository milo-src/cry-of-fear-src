
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100399f0 <.text+0x389f0>:
100399f0:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
100399f3:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
100399f9:	85 c9                	test   ecx,ecx
100399fb:	74 0f                	je     0x10039a0c
100399fd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10039a02:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10039a08:	03 c1                	add    eax,ecx
10039a0a:	eb 05                	jmp    0x10039a11
10039a0c:	b8 d0 e5 1a 10       	mov    eax,0x101ae5d0
10039a11:	56                   	push   esi
10039a12:	50                   	push   eax
10039a13:	e8 78 cf 0d 00       	call   0x10116990
10039a18:	83 c4 04             	add    esp,0x4
10039a1b:	33 f6                	xor    esi,esi
10039a1d:	0f 1f 00             	nop    DWORD PTR [eax]
10039a20:	ff b6 64 22 21 10    	push   DWORD PTR [esi+0x10212264]
10039a26:	e8 05 d0 0d 00       	call   0x10116a30
10039a2b:	83 c6 04             	add    esi,0x4
10039a2e:	83 c4 04             	add    esp,0x4
10039a31:	83 fe 0c             	cmp    esi,0xc
10039a34:	72 ea                	jb     0x10039a20
10039a36:	33 f6                	xor    esi,esi
10039a38:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
10039a3f:	00 
10039a40:	ff b6 70 22 21 10    	push   DWORD PTR [esi+0x10212270]
10039a46:	e8 e5 cf 0d 00       	call   0x10116a30
10039a4b:	83 c6 04             	add    esi,0x4
10039a4e:	83 c4 04             	add    esp,0x4
10039a51:	83 fe 08             	cmp    esi,0x8
10039a54:	72 ea                	jb     0x10039a40
10039a56:	33 f6                	xor    esi,esi
10039a58:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
10039a5f:	00 
10039a60:	ff b6 48 22 21 10    	push   DWORD PTR [esi+0x10212248]
10039a66:	e8 c5 cf 0d 00       	call   0x10116a30
10039a6b:	83 c6 04             	add    esi,0x4
10039a6e:	83 c4 04             	add    esp,0x4
10039a71:	83 fe 08             	cmp    esi,0x8
10039a74:	72 ea                	jb     0x10039a60
10039a76:	33 f6                	xor    esi,esi
10039a78:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
10039a7f:	00 
10039a80:	ff b6 50 22 21 10    	push   DWORD PTR [esi+0x10212250]
10039a86:	e8 a5 cf 0d 00       	call   0x10116a30
10039a8b:	83 c6 04             	add    esi,0x4
10039a8e:	83 c4 04             	add    esp,0x4
10039a91:	83 fe 0c             	cmp    esi,0xc
10039a94:	72 ea                	jb     0x10039a80
10039a96:	33 f6                	xor    esi,esi
10039a98:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
10039a9f:	00 
10039aa0:	ff b6 5c 22 21 10    	push   DWORD PTR [esi+0x1021225c]
10039aa6:	e8 85 cf 0d 00       	call   0x10116a30
10039aab:	83 c6 04             	add    esi,0x4
10039aae:	83 c4 04             	add    esp,0x4
10039ab1:	83 fe 08             	cmp    esi,0x8
10039ab4:	72 ea                	jb     0x10039aa0
10039ab6:	5e                   	pop    esi
10039ab7:	c3                   	ret
