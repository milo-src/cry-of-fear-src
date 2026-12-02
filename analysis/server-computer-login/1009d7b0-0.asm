
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009d7b0 <.text+0x9c7b0>:
1009d7b0:	56                   	push   esi
1009d7b1:	8b f1                	mov    esi,ecx
1009d7b3:	8b 06                	mov    eax,DWORD PTR [esi]
1009d7b5:	ff 50 30             	call   DWORD PTR [eax+0x30]
1009d7b8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d7bb:	68 f8 63 1c 10       	push   0x101c63f8
1009d7c0:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009d7c7:	00 00 00 
1009d7ca:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d7cd:	c7 80 08 01 00 00 00 	mov    DWORD PTR [eax+0x108],0x0
1009d7d4:	00 00 00 
1009d7d7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d7da:	c7 80 18 01 00 00 00 	mov    DWORD PTR [eax+0x118],0x0
1009d7e1:	00 00 00 
1009d7e4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d7e7:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
1009d7ee:	00 00 00 
1009d7f1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d7f4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1009d7fa:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1009d800:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009d803:	33 c0                	xor    eax,eax
1009d805:	6a 08                	push   0x8
1009d807:	6a 01                	push   0x1
1009d809:	39 81 48 02 00 00    	cmp    DWORD PTR [ecx+0x248],eax
1009d80f:	0f 95 c0             	setne  al
1009d812:	40                   	inc    eax
1009d813:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
1009d819:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d81c:	c7 80 60 01 00 00 64 	mov    DWORD PTR [eax+0x160],0x64
1009d823:	00 00 00 
1009d826:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1009d82c:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009d82f:	6a 08                	push   0x8
1009d831:	6a 01                	push   0x1
1009d833:	89 81 4c 02 00 00    	mov    DWORD PTR [ecx+0x24c],eax
1009d839:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1009d83f:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009d842:	6a 40                	push   0x40
1009d844:	89 81 50 02 00 00    	mov    DWORD PTR [ecx+0x250],eax
1009d84a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d84d:	c7 80 58 02 00 00 00 	mov    DWORD PTR [eax+0x258],0x0
1009d854:	00 00 00 
1009d857:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d85a:	8b 80 4c 02 00 00    	mov    eax,DWORD PTR [eax+0x24c]
1009d860:	ff 34 85 14 3f 21 10 	push   DWORD PTR [eax*4+0x10213f14]
1009d867:	8d 86 dc 00 00 00    	lea    eax,[esi+0xdc]
1009d86d:	50                   	push   eax
1009d86e:	e8 8d 1e 0d 00       	call   0x1016f700
1009d873:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d876:	6a 40                	push   0x40
1009d878:	8b 80 50 02 00 00    	mov    eax,DWORD PTR [eax+0x250]
1009d87e:	ff 34 85 e8 41 21 10 	push   DWORD PTR [eax*4+0x102141e8]
1009d885:	8d 86 1c 01 00 00    	lea    eax,[esi+0x11c]
1009d88b:	50                   	push   eax
1009d88c:	e8 6f 1e 0d 00       	call   0x1016f700
1009d891:	83 c4 30             	add    esp,0x30
1009d894:	5e                   	pop    esi
1009d895:	c3                   	ret
