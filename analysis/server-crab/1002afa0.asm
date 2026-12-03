
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002afa0 <.text+0x29fa0>:
1002afa0:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1002afa3:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
1002afa9:	85 c9                	test   ecx,ecx
1002afab:	74 0f                	je     0x1002afbc
1002afad:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002afb2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1002afb8:	03 c1                	add    eax,ecx
1002afba:	eb 05                	jmp    0x1002afc1
1002afbc:	b8 e4 c7 1a 10       	mov    eax,0x101ac7e4
1002afc1:	56                   	push   esi
1002afc2:	50                   	push   eax
1002afc3:	e8 c8 b9 0e 00       	call   0x10116990
1002afc8:	83 c4 04             	add    esp,0x4
1002afcb:	33 f6                	xor    esi,esi
1002afcd:	0f 1f 00             	nop    DWORD PTR [eax]
1002afd0:	ff b6 b8 20 21 10    	push   DWORD PTR [esi+0x102120b8]
1002afd6:	e8 55 ba 0e 00       	call   0x10116a30
1002afdb:	83 c6 04             	add    esi,0x4
1002afde:	83 c4 04             	add    esp,0x4
1002afe1:	83 fe 0c             	cmp    esi,0xc
1002afe4:	72 ea                	jb     0x1002afd0
1002afe6:	33 f6                	xor    esi,esi
1002afe8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
1002afef:	00 
1002aff0:	ff b6 c4 20 21 10    	push   DWORD PTR [esi+0x102120c4]
1002aff6:	e8 35 ba 0e 00       	call   0x10116a30
1002affb:	83 c6 04             	add    esi,0x4
1002affe:	83 c4 04             	add    esp,0x4
1002b001:	83 fe 0c             	cmp    esi,0xc
1002b004:	72 ea                	jb     0x1002aff0
1002b006:	33 f6                	xor    esi,esi
1002b008:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
1002b00f:	00 
1002b010:	ff b6 d0 20 21 10    	push   DWORD PTR [esi+0x102120d0]
1002b016:	e8 15 ba 0e 00       	call   0x10116a30
1002b01b:	83 c6 04             	add    esi,0x4
1002b01e:	83 c4 04             	add    esp,0x4
1002b021:	83 fe 08             	cmp    esi,0x8
1002b024:	72 ea                	jb     0x1002b010
1002b026:	33 f6                	xor    esi,esi
1002b028:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
1002b02f:	00 
1002b030:	ff b6 9c 20 21 10    	push   DWORD PTR [esi+0x1021209c]
1002b036:	e8 f5 b9 0e 00       	call   0x10116a30
1002b03b:	83 c6 04             	add    esi,0x4
1002b03e:	83 c4 04             	add    esp,0x4
1002b041:	83 fe 08             	cmp    esi,0x8
1002b044:	72 ea                	jb     0x1002b030
1002b046:	33 f6                	xor    esi,esi
1002b048:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
1002b04f:	00 
1002b050:	ff b6 a4 20 21 10    	push   DWORD PTR [esi+0x102120a4]
1002b056:	e8 d5 b9 0e 00       	call   0x10116a30
1002b05b:	83 c6 04             	add    esi,0x4
1002b05e:	83 c4 04             	add    esp,0x4
1002b061:	83 fe 0c             	cmp    esi,0xc
1002b064:	72 ea                	jb     0x1002b050
1002b066:	33 f6                	xor    esi,esi
1002b068:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
1002b06f:	00 
1002b070:	ff b6 b0 20 21 10    	push   DWORD PTR [esi+0x102120b0]
1002b076:	e8 b5 b9 0e 00       	call   0x10116a30
1002b07b:	83 c6 04             	add    esi,0x4
1002b07e:	83 c4 04             	add    esp,0x4
1002b081:	83 fe 08             	cmp    esi,0x8
1002b084:	72 ea                	jb     0x1002b070
1002b086:	68 f8 c7 1a 10       	push   0x101ac7f8
1002b08b:	e8 00 b9 0e 00       	call   0x10116990
1002b090:	68 14 c8 1a 10       	push   0x101ac814
1002b095:	e8 f6 b8 0e 00       	call   0x10116990
1002b09a:	83 c4 08             	add    esp,0x8
1002b09d:	5e                   	pop    esi
1002b09e:	c3                   	ret
