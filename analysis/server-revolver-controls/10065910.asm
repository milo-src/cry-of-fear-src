
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10065910 <.text+0x64910>:
10065910:	55                   	push   ebp
10065911:	8b ec                	mov    ebp,esp
10065913:	83 ec 0c             	sub    esp,0xc
10065916:	56                   	push   esi
10065917:	8b f1                	mov    esi,ecx
10065919:	51                   	push   ecx
1006591a:	c7 04 24 00 00 80 40 	mov    DWORD PTR [esp],0x40800000
10065921:	8b 06                	mov    eax,DWORD PTR [esi]
10065923:	ff 50 08             	call   DWORD PTR [eax+0x8]
10065926:	8b 06                	mov    eax,DWORD PTR [esi]
10065928:	8b ce                	mov    ecx,esi
1006592a:	6a 00                	push   0x0
1006592c:	6a 01                	push   0x1
1006592e:	6a 15                	push   0x15
10065930:	c7 46 78 80 5b 06 10 	mov    DWORD PTR [esi+0x78],0x10065b80
10065937:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1006593d:	6a 0f                	push   0xf
1006593f:	6a 0a                	push   0xa
10065941:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
10065948:	00 00 00 
1006594b:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10065951:	89 86 44 01 00 00    	mov    DWORD PTR [esi+0x144],eax
10065957:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006595d:	c7 44 24 04 00 00 7a 	mov    DWORD PTR [esp+0x4],0x447a0000
10065964:	44 
10065965:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1006596c:	83 ec 08             	sub    esp,0x8
1006596f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10065972:	83 c0 08             	add    eax,0x8
10065975:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x42c80000
1006597c:	42 
1006597d:	c7 04 24 00 00 40 41 	mov    DWORD PTR [esp],0x41400000
10065984:	50                   	push   eax
10065985:	e8 56 44 0b 00       	call   0x10119de0
1006598a:	83 c4 14             	add    esp,0x14
1006598d:	c7 45 f4 00 00 7f 43 	mov    DWORD PTR [ebp-0xc],0x437f0000
10065994:	8d 45 f4             	lea    eax,[ebp-0xc]
10065997:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
1006599e:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
100659a5:	6a 00                	push   0x0
100659a7:	6a 7d                	push   0x7d
100659a9:	83 ec 08             	sub    esp,0x8
100659ac:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
100659b3:	00 
100659b4:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100659bb:	50                   	push   eax
100659bc:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
100659c2:	e8 39 42 0b 00       	call   0x10119c00
100659c7:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100659cd:	83 c4 18             	add    esp,0x18
100659d0:	b9 b4 ea 1a 10       	mov    ecx,0x101aeab4
100659d5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100659d8:	6a 00                	push   0x0
100659da:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x41200000
100659e1:	00 20 41 
100659e4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100659e9:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100659ef:	51                   	push   ecx
100659f0:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100659f6:	e8 95 e3 08 00       	call   0x100f3d90
100659fb:	6a 02                	push   0x2
100659fd:	6a 00                	push   0x0
100659ff:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10065a05:	83 c4 08             	add    esp,0x8
10065a08:	83 e8 00             	sub    eax,0x0
10065a0b:	74 43                	je     0x10065a50
10065a0d:	83 e8 01             	sub    eax,0x1
10065a10:	74 21                	je     0x10065a33
10065a12:	83 e8 01             	sub    eax,0x1
10065a15:	75 6d                	jne    0x10065a84
10065a17:	6a 64                	push   0x64
10065a19:	50                   	push   eax
10065a1a:	83 ec 08             	sub    esp,0x8
10065a1d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10065a24:	3f 
10065a25:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10065a2c:	68 0c eb 1a 10       	push   0x101aeb0c
10065a31:	eb 38                	jmp    0x10065a6b
10065a33:	6a 64                	push   0x64
10065a35:	6a 00                	push   0x0
10065a37:	83 ec 08             	sub    esp,0x8
10065a3a:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10065a41:	3f 
10065a42:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10065a49:	68 e4 ea 1a 10       	push   0x101aeae4
10065a4e:	eb 1b                	jmp    0x10065a6b
10065a50:	6a 64                	push   0x64
10065a52:	6a 00                	push   0x0
10065a54:	83 ec 08             	sub    esp,0x8
10065a57:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10065a5e:	3f 
10065a5f:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10065a66:	68 bc ea 1a 10       	push   0x101aeabc
10065a6b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10065a71:	6a 02                	push   0x2
10065a73:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10065a76:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10065a7c:	e8 6f 6f 09 00       	call   0x100fc9f0
10065a81:	83 c4 1c             	add    esp,0x1c
10065a84:	5e                   	pop    esi
10065a85:	8b e5                	mov    esp,ebp
10065a87:	5d                   	pop    ebp
10065a88:	c3                   	ret
