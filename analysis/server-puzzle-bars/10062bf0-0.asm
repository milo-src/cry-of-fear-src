
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10062bf0 <.text+0x61bf0>:
10062bf0:	55                   	push   ebp
10062bf1:	8b ec                	mov    ebp,esp
10062bf3:	83 ec 18             	sub    esp,0x18
10062bf6:	56                   	push   esi
10062bf7:	8b f1                	mov    esi,ecx
10062bf9:	8b 06                	mov    eax,DWORD PTR [esi]
10062bfb:	ff 50 30             	call   DWORD PTR [eax+0x30]
10062bfe:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062c01:	68 c8 63 1b 10       	push   0x101b63c8
10062c06:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10062c0c:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10062c12:	8d 45 f4             	lea    eax,[ebp-0xc]
10062c15:	c7 45 f4 00 00 80 40 	mov    DWORD PTR [ebp-0xc],0x40800000
10062c1c:	50                   	push   eax
10062c1d:	8d 45 e8             	lea    eax,[ebp-0x18]
10062c20:	c7 45 f8 00 00 80 40 	mov    DWORD PTR [ebp-0x8],0x40800000
10062c27:	50                   	push   eax
10062c28:	ff 76 04             	push   DWORD PTR [esi+0x4]
10062c2b:	c7 45 fc 00 00 00 42 	mov    DWORD PTR [ebp-0x4],0x42000000
10062c32:	c7 45 e8 00 00 80 c0 	mov    DWORD PTR [ebp-0x18],0xc0800000
10062c39:	c7 45 ec 00 00 80 c0 	mov    DWORD PTR [ebp-0x14],0xc0800000
10062c40:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
10062c47:	e8 e4 73 0b 00       	call   0x1011a030
10062c4c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062c4f:	83 c4 14             	add    esp,0x14
10062c52:	8b ce                	mov    ecx,esi
10062c54:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
10062c5b:	00 00 00 
10062c5e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062c61:	c7 80 08 01 00 00 08 	mov    DWORD PTR [eax+0x108],0x8
10062c68:	00 00 00 
10062c6b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062c6e:	c7 86 1c 03 00 00 ff 	mov    DWORD PTR [esi+0x31c],0xffffffff
10062c75:	ff ff ff 
10062c78:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
10062c7f:	00 00 00 
10062c82:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10062c89:	00 00 00 
10062c8c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062c8f:	c7 80 4c 02 00 00 00 	mov    DWORD PTR [eax+0x24c],0x0
10062c96:	00 00 00 
10062c99:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062c9c:	83 b8 50 02 00 00 00 	cmp    DWORD PTR [eax+0x250],0x0
10062ca3:	74 19                	je     0x10062cbe
10062ca5:	68 f0 63 1b 10       	push   0x101b63f0
10062caa:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
10062cb1:	00 00 00 
10062cb4:	e8 07 f4 05 00       	call   0x100c20c0
10062cb9:	5e                   	pop    esi
10062cba:	8b e5                	mov    esp,ebp
10062cbc:	5d                   	pop    ebp
10062cbd:	c3                   	ret
10062cbe:	68 f8 63 1b 10       	push   0x101b63f8
10062cc3:	e8 f8 f3 05 00       	call   0x100c20c0
10062cc8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062ccb:	5e                   	pop    esi
10062ccc:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10062cd3:	00 00 00 
10062cd6:	8b e5                	mov    esp,ebp
10062cd8:	5d                   	pop    ebp
10062cd9:	c3                   	ret
