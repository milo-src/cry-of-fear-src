
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f4a90 <.text+0xf3a90>:
100f4a90:	56                   	push   esi
100f4a91:	68 64 84 1a 10       	push   0x101a8464
100f4a96:	8b f1                	mov    esi,ecx
100f4a98:	e8 f3 1e 02 00       	call   0x10116990
100f4a9d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f4aa0:	68 64 84 1a 10       	push   0x101a8464
100f4aa5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100f4aab:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100f4ab1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f4ab4:	83 c4 0c             	add    esp,0xc
100f4ab7:	8b ce                	mov    ecx,esi
100f4ab9:	c7 80 18 01 00 00 00 	mov    DWORD PTR [eax+0x118],0x0
100f4ac0:	00 00 00 
100f4ac3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f4ac6:	c7 80 b0 00 00 00 00 	mov    DWORD PTR [eax+0xb0],0x41000000
100f4acd:	00 00 41 
100f4ad0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f4ad3:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
100f4ada:	00 00 00 
100f4add:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f4ae0:	c7 80 14 01 00 00 01 	mov    DWORD PTR [eax+0x114],0x1
100f4ae7:	00 00 00 
100f4aea:	8b 86 68 03 00 00    	mov    eax,DWORD PTR [esi+0x368]
100f4af0:	c7 86 1c 03 00 00 f7 	mov    DWORD PTR [esi+0x31c],0xf7
100f4af7:	00 00 00 
100f4afa:	ff 34 85 d8 8c 21 10 	push   DWORD PTR [eax*4+0x10218cd8]
100f4b01:	e8 aa 9e f1 ff       	call   0x1000e9b0
100f4b06:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100f4b09:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
100f4b0f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f4b12:	83 b8 2c 01 00 00 ff 	cmp    DWORD PTR [eax+0x12c],0xffffffff
100f4b19:	75 20                	jne    0x100f4b3b
100f4b1b:	68 b4 bf 1d 10       	push   0x101dbfb4
100f4b20:	6a 01                	push   0x1
100f4b22:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100f4b28:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f4b2b:	83 c4 08             	add    esp,0x8
100f4b2e:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
100f4b35:	00 00 00 
100f4b38:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100f4b3b:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x41000000
100f4b42:	00 00 41 
100f4b45:	8b ce                	mov    ecx,esi
100f4b47:	8b 06                	mov    eax,DWORD PTR [esi]
100f4b49:	5e                   	pop    esi
100f4b4a:	ff a0 40 01 00 00    	jmp    DWORD PTR [eax+0x140]
