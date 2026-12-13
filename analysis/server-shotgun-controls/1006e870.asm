
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006e870 <.text+0x6d870>:
1006e870:	55                   	push   ebp
1006e871:	8b ec                	mov    ebp,esp
1006e873:	83 ec 0c             	sub    esp,0xc
1006e876:	56                   	push   esi
1006e877:	8b f1                	mov    esi,ecx
1006e879:	51                   	push   ecx
1006e87a:	c7 04 24 00 00 80 40 	mov    DWORD PTR [esp],0x40800000
1006e881:	8b 06                	mov    eax,DWORD PTR [esi]
1006e883:	ff 50 08             	call   DWORD PTR [eax+0x8]
1006e886:	8b 06                	mov    eax,DWORD PTR [esi]
1006e888:	8b ce                	mov    ecx,esi
1006e88a:	6a 00                	push   0x0
1006e88c:	6a 01                	push   0x1
1006e88e:	6a 13                	push   0x13
1006e890:	c7 46 78 e0 ea 06 10 	mov    DWORD PTR [esi+0x78],0x1006eae0
1006e897:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006e89d:	6a 0f                	push   0xf
1006e89f:	6a 0a                	push   0xa
1006e8a1:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
1006e8a8:	00 00 00 
1006e8ab:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1006e8b1:	89 86 44 01 00 00    	mov    DWORD PTR [esi+0x144],eax
1006e8b7:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006e8bd:	c7 44 24 04 00 00 7a 	mov    DWORD PTR [esp+0x4],0x447a0000
1006e8c4:	44 
1006e8c5:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1006e8cc:	83 ec 08             	sub    esp,0x8
1006e8cf:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006e8d2:	83 c0 08             	add    eax,0x8
1006e8d5:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x42c80000
1006e8dc:	42 
1006e8dd:	c7 04 24 00 00 40 41 	mov    DWORD PTR [esp],0x41400000
1006e8e4:	50                   	push   eax
1006e8e5:	e8 f6 b4 0a 00       	call   0x10119de0
1006e8ea:	83 c4 14             	add    esp,0x14
1006e8ed:	c7 45 f4 00 00 7f 43 	mov    DWORD PTR [ebp-0xc],0x437f0000
1006e8f4:	8d 45 f4             	lea    eax,[ebp-0xc]
1006e8f7:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
1006e8fe:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
1006e905:	6a 00                	push   0x0
1006e907:	6a 7d                	push   0x7d
1006e909:	83 ec 08             	sub    esp,0x8
1006e90c:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1006e913:	00 
1006e914:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1006e91b:	50                   	push   eax
1006e91c:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1006e922:	e8 d9 b2 0a 00       	call   0x10119c00
1006e927:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006e92d:	83 c4 18             	add    esp,0x18
1006e930:	b9 b4 ea 1a 10       	mov    ecx,0x101aeab4
1006e935:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006e938:	6a 00                	push   0x0
1006e93a:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x41200000
1006e941:	00 20 41 
1006e944:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006e949:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1006e94f:	51                   	push   ecx
1006e950:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1006e956:	e8 35 54 08 00       	call   0x100f3d90
1006e95b:	6a 02                	push   0x2
1006e95d:	6a 00                	push   0x0
1006e95f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1006e965:	83 c4 08             	add    esp,0x8
1006e968:	83 e8 00             	sub    eax,0x0
1006e96b:	74 43                	je     0x1006e9b0
1006e96d:	83 e8 01             	sub    eax,0x1
1006e970:	74 21                	je     0x1006e993
1006e972:	83 e8 01             	sub    eax,0x1
1006e975:	75 6d                	jne    0x1006e9e4
1006e977:	6a 64                	push   0x64
1006e979:	50                   	push   eax
1006e97a:	83 ec 08             	sub    esp,0x8
1006e97d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1006e984:	3f 
1006e985:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1006e98c:	68 0c eb 1a 10       	push   0x101aeb0c
1006e991:	eb 38                	jmp    0x1006e9cb
1006e993:	6a 64                	push   0x64
1006e995:	6a 00                	push   0x0
1006e997:	83 ec 08             	sub    esp,0x8
1006e99a:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1006e9a1:	3f 
1006e9a2:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1006e9a9:	68 e4 ea 1a 10       	push   0x101aeae4
1006e9ae:	eb 1b                	jmp    0x1006e9cb
1006e9b0:	6a 64                	push   0x64
1006e9b2:	6a 00                	push   0x0
1006e9b4:	83 ec 08             	sub    esp,0x8
1006e9b7:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1006e9be:	3f 
1006e9bf:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1006e9c6:	68 bc ea 1a 10       	push   0x101aeabc
1006e9cb:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006e9d1:	6a 02                	push   0x2
1006e9d3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006e9d6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006e9dc:	e8 0f e0 08 00       	call   0x100fc9f0
1006e9e1:	83 c4 1c             	add    esp,0x1c
1006e9e4:	5e                   	pop    esi
1006e9e5:	8b e5                	mov    esp,ebp
1006e9e7:	5d                   	pop    ebp
1006e9e8:	c3                   	ret
