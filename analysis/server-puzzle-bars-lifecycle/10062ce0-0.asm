
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10062ce0 <.text+0x61ce0>:
10062ce0:	55                   	push   ebp
10062ce1:	8b ec                	mov    ebp,esp
10062ce3:	83 ec 18             	sub    esp,0x18
10062ce6:	56                   	push   esi
10062ce7:	8b f1                	mov    esi,ecx
10062ce9:	8b 06                	mov    eax,DWORD PTR [esi]
10062ceb:	ff 50 30             	call   DWORD PTR [eax+0x30]
10062cee:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062cf1:	68 c8 63 1b 10       	push   0x101b63c8
10062cf6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10062cfc:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10062d02:	8d 45 f4             	lea    eax,[ebp-0xc]
10062d05:	c7 45 f4 00 00 80 40 	mov    DWORD PTR [ebp-0xc],0x40800000
10062d0c:	50                   	push   eax
10062d0d:	8d 45 e8             	lea    eax,[ebp-0x18]
10062d10:	c7 45 f8 00 00 80 40 	mov    DWORD PTR [ebp-0x8],0x40800000
10062d17:	50                   	push   eax
10062d18:	ff 76 04             	push   DWORD PTR [esi+0x4]
10062d1b:	c7 45 fc 00 00 00 42 	mov    DWORD PTR [ebp-0x4],0x42000000
10062d22:	c7 45 e8 00 00 80 c0 	mov    DWORD PTR [ebp-0x18],0xc0800000
10062d29:	c7 45 ec 00 00 80 c0 	mov    DWORD PTR [ebp-0x14],0xc0800000
10062d30:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
10062d37:	e8 f4 72 0b 00       	call   0x1011a030
10062d3c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062d3f:	83 c4 14             	add    esp,0x14
10062d42:	8b ce                	mov    ecx,esi
10062d44:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
10062d4b:	00 00 00 
10062d4e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062d51:	c7 80 08 01 00 00 08 	mov    DWORD PTR [eax+0x108],0x8
10062d58:	00 00 00 
10062d5b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062d5e:	c7 86 1c 03 00 00 ff 	mov    DWORD PTR [esi+0x31c],0xffffffff
10062d65:	ff ff ff 
10062d68:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
10062d6f:	00 00 00 
10062d72:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10062d79:	00 00 00 
10062d7c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062d7f:	c7 80 4c 02 00 00 00 	mov    DWORD PTR [eax+0x24c],0x0
10062d86:	00 00 00 
10062d89:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062d8c:	83 b8 50 02 00 00 00 	cmp    DWORD PTR [eax+0x250],0x0
10062d93:	74 19                	je     0x10062dae
10062d95:	68 f0 63 1b 10       	push   0x101b63f0
10062d9a:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
10062da1:	00 00 00 
10062da4:	e8 17 f3 05 00       	call   0x100c20c0
10062da9:	5e                   	pop    esi
10062daa:	8b e5                	mov    esp,ebp
10062dac:	5d                   	pop    ebp
10062dad:	c3                   	ret
10062dae:	68 f8 63 1b 10       	push   0x101b63f8
10062db3:	e8 08 f3 05 00       	call   0x100c20c0
10062db8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062dbb:	5e                   	pop    esi
10062dbc:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10062dc3:	00 00 00 
10062dc6:	8b e5                	mov    esp,ebp
10062dc8:	5d                   	pop    ebp
10062dc9:	c3                   	ret
