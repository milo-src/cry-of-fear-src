
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005bf40 <.text+0x5af40>:
1005bf40:	55                   	push   ebp
1005bf41:	8b ec                	mov    ebp,esp
1005bf43:	83 ec 0c             	sub    esp,0xc
1005bf46:	56                   	push   esi
1005bf47:	8b f1                	mov    esi,ecx
1005bf49:	51                   	push   ecx
1005bf4a:	c7 04 24 00 00 80 40 	mov    DWORD PTR [esp],0x40800000
1005bf51:	8b 06                	mov    eax,DWORD PTR [esi]
1005bf53:	ff 50 08             	call   DWORD PTR [eax+0x8]
1005bf56:	8b 06                	mov    eax,DWORD PTR [esi]
1005bf58:	8b ce                	mov    ecx,esi
1005bf5a:	6a 00                	push   0x0
1005bf5c:	6a 01                	push   0x1
1005bf5e:	6a 0c                	push   0xc
1005bf60:	c7 46 78 b0 c1 05 10 	mov    DWORD PTR [esi+0x78],0x1005c1b0
1005bf67:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005bf6d:	6a 0f                	push   0xf
1005bf6f:	6a 0a                	push   0xa
1005bf71:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
1005bf78:	00 00 00 
1005bf7b:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1005bf81:	89 86 44 01 00 00    	mov    DWORD PTR [esi+0x144],eax
1005bf87:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005bf8d:	c7 44 24 04 00 00 7a 	mov    DWORD PTR [esp+0x4],0x447a0000
1005bf94:	44 
1005bf95:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1005bf9c:	83 ec 08             	sub    esp,0x8
1005bf9f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005bfa2:	83 c0 08             	add    eax,0x8
1005bfa5:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x42c80000
1005bfac:	42 
1005bfad:	c7 04 24 00 00 40 41 	mov    DWORD PTR [esp],0x41400000
1005bfb4:	50                   	push   eax
1005bfb5:	e8 26 de 0b 00       	call   0x10119de0
1005bfba:	83 c4 14             	add    esp,0x14
1005bfbd:	c7 45 f4 00 00 7f 43 	mov    DWORD PTR [ebp-0xc],0x437f0000
1005bfc4:	8d 45 f4             	lea    eax,[ebp-0xc]
1005bfc7:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
1005bfce:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
1005bfd5:	6a 00                	push   0x0
1005bfd7:	6a 7d                	push   0x7d
1005bfd9:	83 ec 08             	sub    esp,0x8
1005bfdc:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1005bfe3:	00 
1005bfe4:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1005bfeb:	50                   	push   eax
1005bfec:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1005bff2:	e8 09 dc 0b 00       	call   0x10119c00
1005bff7:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005bffd:	83 c4 18             	add    esp,0x18
1005c000:	b9 b4 ea 1a 10       	mov    ecx,0x101aeab4
1005c005:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005c008:	6a 00                	push   0x0
1005c00a:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x41200000
1005c011:	00 20 41 
1005c014:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005c019:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1005c01f:	51                   	push   ecx
1005c020:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1005c026:	e8 65 7d 09 00       	call   0x100f3d90
1005c02b:	6a 02                	push   0x2
1005c02d:	6a 00                	push   0x0
1005c02f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1005c035:	83 c4 08             	add    esp,0x8
1005c038:	83 e8 00             	sub    eax,0x0
1005c03b:	74 43                	je     0x1005c080
1005c03d:	83 e8 01             	sub    eax,0x1
1005c040:	74 21                	je     0x1005c063
1005c042:	83 e8 01             	sub    eax,0x1
1005c045:	75 6d                	jne    0x1005c0b4
1005c047:	6a 64                	push   0x64
1005c049:	50                   	push   eax
1005c04a:	83 ec 08             	sub    esp,0x8
1005c04d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1005c054:	3f 
1005c055:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1005c05c:	68 0c eb 1a 10       	push   0x101aeb0c
1005c061:	eb 38                	jmp    0x1005c09b
1005c063:	6a 64                	push   0x64
1005c065:	6a 00                	push   0x0
1005c067:	83 ec 08             	sub    esp,0x8
1005c06a:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1005c071:	3f 
1005c072:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1005c079:	68 e4 ea 1a 10       	push   0x101aeae4
1005c07e:	eb 1b                	jmp    0x1005c09b
1005c080:	6a 64                	push   0x64
1005c082:	6a 00                	push   0x0
1005c084:	83 ec 08             	sub    esp,0x8
1005c087:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1005c08e:	3f 
1005c08f:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1005c096:	68 bc ea 1a 10       	push   0x101aeabc
1005c09b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005c0a1:	6a 02                	push   0x2
1005c0a3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1005c0a6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005c0ac:	e8 3f 09 0a 00       	call   0x100fc9f0
1005c0b1:	83 c4 1c             	add    esp,0x1c
1005c0b4:	5e                   	pop    esi
1005c0b5:	8b e5                	mov    esp,ebp
1005c0b7:	5d                   	pop    ebp
1005c0b8:	c3                   	ret
