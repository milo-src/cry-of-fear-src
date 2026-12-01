
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10062dd0 <.text+0x61dd0>:
10062dd0:	55                   	push   ebp
10062dd1:	8b ec                	mov    ebp,esp
10062dd3:	83 ec 18             	sub    esp,0x18
10062dd6:	56                   	push   esi
10062dd7:	8b f1                	mov    esi,ecx
10062dd9:	8b 06                	mov    eax,DWORD PTR [esi]
10062ddb:	ff 50 30             	call   DWORD PTR [eax+0x30]
10062dde:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062de1:	68 c8 63 1b 10       	push   0x101b63c8
10062de6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10062dec:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10062df2:	8d 45 f4             	lea    eax,[ebp-0xc]
10062df5:	c7 45 f4 00 00 80 40 	mov    DWORD PTR [ebp-0xc],0x40800000
10062dfc:	50                   	push   eax
10062dfd:	8d 45 e8             	lea    eax,[ebp-0x18]
10062e00:	c7 45 f8 00 00 80 40 	mov    DWORD PTR [ebp-0x8],0x40800000
10062e07:	50                   	push   eax
10062e08:	ff 76 04             	push   DWORD PTR [esi+0x4]
10062e0b:	c7 45 fc 00 00 00 42 	mov    DWORD PTR [ebp-0x4],0x42000000
10062e12:	c7 45 e8 00 00 80 c0 	mov    DWORD PTR [ebp-0x18],0xc0800000
10062e19:	c7 45 ec 00 00 80 c0 	mov    DWORD PTR [ebp-0x14],0xc0800000
10062e20:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
10062e27:	e8 04 72 0b 00       	call   0x1011a030
10062e2c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062e2f:	83 c4 14             	add    esp,0x14
10062e32:	8b ce                	mov    ecx,esi
10062e34:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
10062e3b:	00 00 00 
10062e3e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062e41:	c7 80 08 01 00 00 08 	mov    DWORD PTR [eax+0x108],0x8
10062e48:	00 00 00 
10062e4b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062e4e:	c7 86 1c 03 00 00 ff 	mov    DWORD PTR [esi+0x31c],0xffffffff
10062e55:	ff ff ff 
10062e58:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
10062e5f:	00 00 00 
10062e62:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10062e69:	00 00 00 
10062e6c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062e6f:	c7 80 4c 02 00 00 00 	mov    DWORD PTR [eax+0x24c],0x0
10062e76:	00 00 00 
10062e79:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062e7c:	83 b8 50 02 00 00 00 	cmp    DWORD PTR [eax+0x250],0x0
10062e83:	74 19                	je     0x10062e9e
10062e85:	68 f0 63 1b 10       	push   0x101b63f0
10062e8a:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
10062e91:	00 00 00 
10062e94:	e8 27 f2 05 00       	call   0x100c20c0
10062e99:	5e                   	pop    esi
10062e9a:	8b e5                	mov    esp,ebp
10062e9c:	5d                   	pop    ebp
10062e9d:	c3                   	ret
10062e9e:	68 f8 63 1b 10       	push   0x101b63f8
10062ea3:	e8 18 f2 05 00       	call   0x100c20c0
10062ea8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062eab:	5e                   	pop    esi
10062eac:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10062eb3:	00 00 00 
10062eb6:	8b e5                	mov    esp,ebp
10062eb8:	5d                   	pop    ebp
10062eb9:	c3                   	ret
