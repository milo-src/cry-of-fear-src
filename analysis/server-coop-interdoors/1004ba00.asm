
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1004ba00 <.text+0x4aa00>:
1004ba00:	56                   	push   esi
1004ba01:	8b f1                	mov    esi,ecx
1004ba03:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004ba06:	f6 80 a4 01 00 00 04 	test   BYTE PTR [eax+0x1a4],0x4
1004ba0d:	74 07                	je     0x1004ba16
1004ba0f:	c6 86 00 01 00 00 01 	mov    BYTE PTR [esi+0x100],0x1
1004ba16:	8b 06                	mov    eax,DWORD PTR [esi]
1004ba18:	ff 50 30             	call   DWORD PTR [eax+0x30]
1004ba1b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004ba1e:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
1004ba25:	00 00 00 
1004ba28:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004ba2b:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1004ba30:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1004ba37:	10 
1004ba38:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
1004ba3d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004ba40:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1004ba46:	ff 15 b0 2f 22 10    	call   DWORD PTR ds:0x10222fb0
1004ba4c:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004ba4f:	83 c4 04             	add    esp,0x4
1004ba52:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
1004ba58:	85 d2                	test   edx,edx
1004ba5a:	74 10                	je     0x1004ba6c
1004ba5c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004ba61:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004ba67:	03 c2                	add    eax,edx
1004ba69:	50                   	push   eax
1004ba6a:	eb 05                	jmp    0x1004ba71
1004ba6c:	68 90 11 1b 10       	push   0x101b1190
1004ba71:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1004ba77:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1004ba7d:	83 c4 08             	add    esp,0x8
1004ba80:	8b ce                	mov    ecx,esi
1004ba82:	e8 e9 fc ff ff       	call   0x1004b770
1004ba87:	f3 0f 10 86 30 01 00 	movss  xmm0,DWORD PTR [esi+0x130]
1004ba8e:	00 
1004ba8f:	0f 57 c9             	xorps  xmm1,xmm1
1004ba92:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004ba97:	0f 2e c1             	ucomiss xmm0,xmm1
1004ba9a:	8b 00                	mov    eax,DWORD PTR [eax]
1004ba9c:	89 86 28 01 00 00    	mov    DWORD PTR [esi+0x128],eax
1004baa2:	9f                   	lahf
1004baa3:	f6 c4 44             	test   ah,0x44
1004baa6:	7a 0a                	jp     0x1004bab2
1004baa8:	c7 86 30 01 00 00 00 	mov    DWORD PTR [esi+0x130],0x40400000
1004baaf:	00 40 40 
1004bab2:	f3 0f 10 86 2c 01 00 	movss  xmm0,DWORD PTR [esi+0x12c]
1004bab9:	00 
1004baba:	0f 2e c1             	ucomiss xmm0,xmm1
1004babd:	9f                   	lahf
1004babe:	f6 c4 44             	test   ah,0x44
1004bac1:	7a 0a                	jp     0x1004bacd
1004bac3:	c7 86 2c 01 00 00 00 	mov    DWORD PTR [esi+0x12c],0x40400000
1004baca:	00 40 40 
1004bacd:	5e                   	pop    esi
1004bace:	c3                   	ret
