
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10062ec0 <.text+0x61ec0>:
10062ec0:	55                   	push   ebp
10062ec1:	8b ec                	mov    ebp,esp
10062ec3:	83 ec 18             	sub    esp,0x18
10062ec6:	56                   	push   esi
10062ec7:	8b f1                	mov    esi,ecx
10062ec9:	8b 06                	mov    eax,DWORD PTR [esi]
10062ecb:	ff 50 30             	call   DWORD PTR [eax+0x30]
10062ece:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062ed1:	68 c8 63 1b 10       	push   0x101b63c8
10062ed6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10062edc:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10062ee2:	8d 45 f4             	lea    eax,[ebp-0xc]
10062ee5:	c7 45 f4 00 00 80 40 	mov    DWORD PTR [ebp-0xc],0x40800000
10062eec:	50                   	push   eax
10062eed:	8d 45 e8             	lea    eax,[ebp-0x18]
10062ef0:	c7 45 f8 00 00 80 40 	mov    DWORD PTR [ebp-0x8],0x40800000
10062ef7:	50                   	push   eax
10062ef8:	ff 76 04             	push   DWORD PTR [esi+0x4]
10062efb:	c7 45 fc 00 00 00 42 	mov    DWORD PTR [ebp-0x4],0x42000000
10062f02:	c7 45 e8 00 00 80 c0 	mov    DWORD PTR [ebp-0x18],0xc0800000
10062f09:	c7 45 ec 00 00 80 c0 	mov    DWORD PTR [ebp-0x14],0xc0800000
10062f10:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
10062f17:	e8 14 71 0b 00       	call   0x1011a030
10062f1c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062f1f:	83 c4 14             	add    esp,0x14
10062f22:	8b ce                	mov    ecx,esi
10062f24:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
10062f2b:	00 00 00 
10062f2e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062f31:	c7 80 08 01 00 00 08 	mov    DWORD PTR [eax+0x108],0x8
10062f38:	00 00 00 
10062f3b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062f3e:	c7 86 1c 03 00 00 ff 	mov    DWORD PTR [esi+0x31c],0xffffffff
10062f45:	ff ff ff 
10062f48:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
10062f4f:	00 00 00 
10062f52:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10062f59:	00 00 00 
10062f5c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062f5f:	c7 80 4c 02 00 00 00 	mov    DWORD PTR [eax+0x24c],0x0
10062f66:	00 00 00 
10062f69:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062f6c:	83 b8 50 02 00 00 00 	cmp    DWORD PTR [eax+0x250],0x0
10062f73:	74 19                	je     0x10062f8e
10062f75:	68 f0 63 1b 10       	push   0x101b63f0
10062f7a:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
10062f81:	00 00 00 
10062f84:	e8 37 f1 05 00       	call   0x100c20c0
10062f89:	5e                   	pop    esi
10062f8a:	8b e5                	mov    esp,ebp
10062f8c:	5d                   	pop    ebp
10062f8d:	c3                   	ret
10062f8e:	68 f8 63 1b 10       	push   0x101b63f8
10062f93:	e8 28 f1 05 00       	call   0x100c20c0
10062f98:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062f9b:	5e                   	pop    esi
10062f9c:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10062fa3:	00 00 00 
10062fa6:	8b e5                	mov    esp,ebp
10062fa8:	5d                   	pop    ebp
10062fa9:	c3                   	ret
