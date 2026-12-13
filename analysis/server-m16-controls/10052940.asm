
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10052940 <.text+0x51940>:
10052940:	55                   	push   ebp
10052941:	8b ec                	mov    ebp,esp
10052943:	83 ec 0c             	sub    esp,0xc
10052946:	56                   	push   esi
10052947:	8b f1                	mov    esi,ecx
10052949:	51                   	push   ecx
1005294a:	c7 04 24 00 00 80 40 	mov    DWORD PTR [esp],0x40800000
10052951:	8b 06                	mov    eax,DWORD PTR [esi]
10052953:	ff 50 08             	call   DWORD PTR [eax+0x8]
10052956:	8b 06                	mov    eax,DWORD PTR [esi]
10052958:	8b ce                	mov    ecx,esi
1005295a:	6a 00                	push   0x0
1005295c:	6a 01                	push   0x1
1005295e:	6a 11                	push   0x11
10052960:	c7 46 78 c0 2b 05 10 	mov    DWORD PTR [esi+0x78],0x10052bc0
10052967:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005296d:	6a 0f                	push   0xf
1005296f:	6a 0a                	push   0xa
10052971:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
10052978:	00 00 00 
1005297b:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10052981:	89 86 44 01 00 00    	mov    DWORD PTR [esi+0x144],eax
10052987:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1005298d:	c7 44 24 04 00 00 7a 	mov    DWORD PTR [esp+0x4],0x447a0000
10052994:	44 
10052995:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1005299c:	83 ec 08             	sub    esp,0x8
1005299f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100529a2:	83 c0 08             	add    eax,0x8
100529a5:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x42c80000
100529ac:	42 
100529ad:	c7 04 24 00 00 40 41 	mov    DWORD PTR [esp],0x41400000
100529b4:	50                   	push   eax
100529b5:	e8 26 74 0c 00       	call   0x10119de0
100529ba:	83 c4 14             	add    esp,0x14
100529bd:	c7 45 f4 00 00 7f 43 	mov    DWORD PTR [ebp-0xc],0x437f0000
100529c4:	8d 45 f4             	lea    eax,[ebp-0xc]
100529c7:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
100529ce:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
100529d5:	6a 00                	push   0x0
100529d7:	6a 7d                	push   0x7d
100529d9:	83 ec 08             	sub    esp,0x8
100529dc:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100529e3:	00 
100529e4:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100529eb:	50                   	push   eax
100529ec:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
100529f2:	e8 09 72 0c 00       	call   0x10119c00
100529f7:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100529fd:	83 c4 18             	add    esp,0x18
10052a00:	b9 b4 ea 1a 10       	mov    ecx,0x101aeab4
10052a05:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10052a08:	6a 00                	push   0x0
10052a0a:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x41200000
10052a11:	00 20 41 
10052a14:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10052a19:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10052a1f:	51                   	push   ecx
10052a20:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10052a26:	e8 65 13 0a 00       	call   0x100f3d90
10052a2b:	6a 02                	push   0x2
10052a2d:	6a 00                	push   0x0
10052a2f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10052a35:	83 c4 08             	add    esp,0x8
10052a38:	83 e8 00             	sub    eax,0x0
10052a3b:	74 43                	je     0x10052a80
10052a3d:	83 e8 01             	sub    eax,0x1
10052a40:	74 21                	je     0x10052a63
10052a42:	83 e8 01             	sub    eax,0x1
10052a45:	75 6d                	jne    0x10052ab4
10052a47:	6a 64                	push   0x64
10052a49:	50                   	push   eax
10052a4a:	83 ec 08             	sub    esp,0x8
10052a4d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10052a54:	3f 
10052a55:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10052a5c:	68 0c eb 1a 10       	push   0x101aeb0c
10052a61:	eb 38                	jmp    0x10052a9b
10052a63:	6a 64                	push   0x64
10052a65:	6a 00                	push   0x0
10052a67:	83 ec 08             	sub    esp,0x8
10052a6a:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10052a71:	3f 
10052a72:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10052a79:	68 e4 ea 1a 10       	push   0x101aeae4
10052a7e:	eb 1b                	jmp    0x10052a9b
10052a80:	6a 64                	push   0x64
10052a82:	6a 00                	push   0x0
10052a84:	83 ec 08             	sub    esp,0x8
10052a87:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10052a8e:	3f 
10052a8f:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10052a96:	68 bc ea 1a 10       	push   0x101aeabc
10052a9b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10052aa1:	6a 02                	push   0x2
10052aa3:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10052aa6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10052aac:	e8 3f 9f 0a 00       	call   0x100fc9f0
10052ab1:	83 c4 1c             	add    esp,0x1c
10052ab4:	5e                   	pop    esi
10052ab5:	8b e5                	mov    esp,ebp
10052ab7:	5d                   	pop    ebp
10052ab8:	c3                   	ret
