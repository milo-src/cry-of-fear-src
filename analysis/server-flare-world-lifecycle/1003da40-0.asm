
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003da40 <.text+0x3ca40>:
1003da40:	56                   	push   esi
1003da41:	8b f1                	mov    esi,ecx
1003da43:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003da46:	83 b8 9c 01 00 00 00 	cmp    DWORD PTR [eax+0x19c],0x0
1003da4d:	74 2d                	je     0x1003da7c
1003da4f:	6a 64                	push   0x64
1003da51:	6a 20                	push   0x20
1003da53:	83 ec 08             	sub    esp,0x8
1003da56:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1003da5d:	00 
1003da5e:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1003da65:	68 c8 8a 1a 10       	push   0x101a8ac8
1003da6a:	6a 01                	push   0x1
1003da6c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003da72:	e8 79 ef 0b 00       	call   0x100fc9f0
1003da77:	83 c4 1c             	add    esp,0x1c
1003da7a:	5e                   	pop    esi
1003da7b:	c3                   	ret
1003da7c:	8b 06                	mov    eax,DWORD PTR [esi]
1003da7e:	51                   	push   ecx
1003da7f:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1003da86:	ff 50 08             	call   DWORD PTR [eax+0x8]
1003da89:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003da8e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1003da91:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003da95:	0f 2f 81 08 02 00 00 	comiss xmm0,DWORD PTR [ecx+0x208]
1003da9c:	76 64                	jbe    0x1003db02
1003da9e:	83 b9 48 02 00 00 01 	cmp    DWORD PTR [ecx+0x248],0x1
1003daa5:	75 5b                	jne    0x1003db02
1003daa7:	c7 81 60 01 00 00 00 	mov    DWORD PTR [ecx+0x160],0x0
1003daae:	00 00 00 
1003dab1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003dab4:	6a 64                	push   0x64
1003dab6:	6a 20                	push   0x20
1003dab8:	83 ec 08             	sub    esp,0x8
1003dabb:	c7 80 48 02 00 00 02 	mov    DWORD PTR [eax+0x248],0x2
1003dac2:	00 00 00 
1003dac5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003dac8:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1003dacf:	00 
1003dad0:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1003dad7:	c7 80 14 01 00 00 00 	mov    DWORD PTR [eax+0x114],0x0
1003dade:	00 00 00 
1003dae1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003dae4:	68 c8 8a 1a 10       	push   0x101a8ac8
1003dae9:	6a 01                	push   0x1
1003daeb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003daf1:	e8 fa ee 0b 00       	call   0x100fc9f0
1003daf6:	83 c4 1c             	add    esp,0x1c
1003daf9:	c7 46 78 00 00 00 00 	mov    DWORD PTR [esi+0x78],0x0
1003db00:	5e                   	pop    esi
1003db01:	c3                   	ret
1003db02:	0f 2f 81 b8 01 00 00 	comiss xmm0,DWORD PTR [ecx+0x1b8]
1003db09:	76 51                	jbe    0x1003db5c
1003db0b:	6a 64                	push   0x64
1003db0d:	6a 00                	push   0x0
1003db0f:	83 ec 08             	sub    esp,0x8
1003db12:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003db19:	3f 
1003db1a:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
1003db21:	68 c8 8a 1a 10       	push   0x101a8ac8
1003db26:	6a 01                	push   0x1
1003db28:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1003db2e:	e8 bd ee 0b 00       	call   0x100fc9f0
1003db33:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003db38:	83 c4 1c             	add    esp,0x1c
1003db3b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003db3f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003db42:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003db45:	f2 0f 58 05 18 b0 1a 	addsd  xmm0,QWORD PTR ds:0x101ab018
1003db4c:	10 
1003db4d:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003db51:	f3 0f 11 80 b8 01 00 	movss  DWORD PTR [eax+0x1b8],xmm0
1003db58:	00 
1003db59:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1003db5c:	f7 81 a8 01 00 00 00 	test   DWORD PTR [ecx+0x1a8],0x200
1003db63:	02 00 00 
1003db66:	0f 84 8d 00 00 00    	je     0x1003dbf9
1003db6c:	c7 41 50 00 00 00 00 	mov    DWORD PTR [ecx+0x50],0x0
1003db73:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003db76:	c7 40 58 00 00 00 00 	mov    DWORD PTR [eax+0x58],0x0
1003db7d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003db80:	8b 88 18 01 00 00    	mov    ecx,DWORD PTR [eax+0x118]
1003db86:	84 c9                	test   cl,cl
1003db88:	79 19                	jns    0x1003dba3
1003db8a:	81 e1 7f ff ff ff    	and    ecx,0xffffff7f
1003db90:	89 88 18 01 00 00    	mov    DWORD PTR [eax+0x118],ecx
1003db96:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003db99:	83 88 18 01 00 00 02 	or     DWORD PTR [eax+0x118],0x2
1003dba0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003dba3:	c7 80 0c 01 00 00 01 	mov    DWORD PTR [eax+0x10c],0x1
1003dbaa:	00 00 00 
1003dbad:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003dbb0:	83 c0 08             	add    eax,0x8
1003dbb3:	50                   	push   eax
1003dbb4:	56                   	push   esi
1003dbb5:	e8 26 c4 0d 00       	call   0x10119fe0
1003dbba:	8b 4e 14             	mov    ecx,DWORD PTR [esi+0x14]
1003dbbd:	83 c4 08             	add    esp,0x8
1003dbc0:	c7 86 80 00 00 00 c0 	mov    DWORD PTR [esi+0x80],0x10017ac0
1003dbc7:	7a 01 10 
1003dbca:	85 c9                	test   ecx,ecx
1003dbcc:	74 0a                	je     0x1003dbd8
1003dbce:	8b 01                	mov    eax,DWORD PTR [ecx]
1003dbd0:	ff 50 40             	call   DWORD PTR [eax+0x40]
1003dbd3:	83 e0 02             	and    eax,0x2
1003dbd6:	eb 05                	jmp    0x1003dbdd
1003dbd8:	b8 02 00 00 00       	mov    eax,0x2
1003dbdd:	83 c8 08             	or     eax,0x8
1003dbe0:	89 86 08 01 00 00    	mov    DWORD PTR [esi+0x108],eax
1003dbe6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003dbe9:	83 b8 54 02 00 00 01 	cmp    DWORD PTR [eax+0x254],0x1
1003dbf0:	75 07                	jne    0x1003dbf9
1003dbf2:	c7 46 7c d0 c7 11 10 	mov    DWORD PTR [esi+0x7c],0x1011c7d0
1003dbf9:	5e                   	pop    esi
1003dbfa:	c3                   	ret
