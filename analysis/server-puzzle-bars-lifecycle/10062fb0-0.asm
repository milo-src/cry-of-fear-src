
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10062fb0 <.text+0x61fb0>:
10062fb0:	55                   	push   ebp
10062fb1:	8b ec                	mov    ebp,esp
10062fb3:	83 ec 18             	sub    esp,0x18
10062fb6:	56                   	push   esi
10062fb7:	8b f1                	mov    esi,ecx
10062fb9:	8b 06                	mov    eax,DWORD PTR [esi]
10062fbb:	ff 50 30             	call   DWORD PTR [eax+0x30]
10062fbe:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062fc1:	68 c8 63 1b 10       	push   0x101b63c8
10062fc6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10062fcc:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10062fd2:	8d 45 f4             	lea    eax,[ebp-0xc]
10062fd5:	c7 45 f4 00 00 80 40 	mov    DWORD PTR [ebp-0xc],0x40800000
10062fdc:	50                   	push   eax
10062fdd:	8d 45 e8             	lea    eax,[ebp-0x18]
10062fe0:	c7 45 f8 00 00 80 40 	mov    DWORD PTR [ebp-0x8],0x40800000
10062fe7:	50                   	push   eax
10062fe8:	ff 76 04             	push   DWORD PTR [esi+0x4]
10062feb:	c7 45 fc 00 00 00 42 	mov    DWORD PTR [ebp-0x4],0x42000000
10062ff2:	c7 45 e8 00 00 80 c0 	mov    DWORD PTR [ebp-0x18],0xc0800000
10062ff9:	c7 45 ec 00 00 80 c0 	mov    DWORD PTR [ebp-0x14],0xc0800000
10063000:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
10063007:	e8 24 70 0b 00       	call   0x1011a030
1006300c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006300f:	83 c4 14             	add    esp,0x14
10063012:	8b ce                	mov    ecx,esi
10063014:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1006301b:	00 00 00 
1006301e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10063021:	c7 80 08 01 00 00 08 	mov    DWORD PTR [eax+0x108],0x8
10063028:	00 00 00 
1006302b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006302e:	c7 86 1c 03 00 00 ff 	mov    DWORD PTR [esi+0x31c],0xffffffff
10063035:	ff ff ff 
10063038:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
1006303f:	00 00 00 
10063042:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10063049:	00 00 00 
1006304c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006304f:	c7 80 4c 02 00 00 00 	mov    DWORD PTR [eax+0x24c],0x0
10063056:	00 00 00 
10063059:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006305c:	83 b8 50 02 00 00 00 	cmp    DWORD PTR [eax+0x250],0x0
10063063:	74 19                	je     0x1006307e
10063065:	68 f0 63 1b 10       	push   0x101b63f0
1006306a:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
10063071:	00 00 00 
10063074:	e8 47 f0 05 00       	call   0x100c20c0
10063079:	5e                   	pop    esi
1006307a:	8b e5                	mov    esp,ebp
1006307c:	5d                   	pop    ebp
1006307d:	c3                   	ret
1006307e:	68 f8 63 1b 10       	push   0x101b63f8
10063083:	e8 38 f0 05 00       	call   0x100c20c0
10063088:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006308b:	5e                   	pop    esi
1006308c:	c7 80 48 02 00 00 00 	mov    DWORD PTR [eax+0x248],0x0
10063093:	00 00 00 
10063096:	8b e5                	mov    esp,ebp
10063098:	5d                   	pop    ebp
10063099:	c3                   	ret
