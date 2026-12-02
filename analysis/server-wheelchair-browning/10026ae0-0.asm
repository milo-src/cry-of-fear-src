
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10026ae0 <.text+0x25ae0>:
10026ae0:	55                   	push   ebp
10026ae1:	8b ec                	mov    ebp,esp
10026ae3:	83 ec 0c             	sub    esp,0xc
10026ae6:	8d 45 f4             	lea    eax,[ebp-0xc]
10026ae9:	56                   	push   esi
10026aea:	8b f1                	mov    esi,ecx
10026aec:	51                   	push   ecx
10026aed:	c7 04 24 b6 7e b2 3d 	mov    DWORD PTR [esp],0x3db27eb6
10026af4:	50                   	push   eax
10026af5:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10026afb:	e8 a0 93 0b 00       	call   0x100dfea0
10026b00:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10026b05:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
10026b0c:	00 
10026b0d:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10026b10:	77 62                	ja     0x10026b74
10026b12:	80 be f8 01 00 00 00 	cmp    BYTE PTR [esi+0x1f8],0x0
10026b19:	75 59                	jne    0x10026b74
10026b1b:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10026b22:	75 50                	jne    0x10026b74
10026b24:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10026b2b:	75 47                	jne    0x10026b74
10026b2d:	8b 06                	mov    eax,DWORD PTR [esi]
10026b2f:	8b ce                	mov    ecx,esi
10026b31:	6a 00                	push   0x0
10026b33:	6a 01                	push   0x1
10026b35:	6a 01                	push   0x1
10026b37:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10026b3d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10026b43:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10026b46:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10026b4c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10026b4f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10026b55:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10026b5b:	83 c4 04             	add    esp,0x4
10026b5e:	50                   	push   eax
10026b5f:	e8 2c 88 fe ff       	call   0x1000f390
10026b64:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10026b69:	83 c4 08             	add    esp,0x8
10026b6c:	d8 00                	fadd   DWORD PTR [eax]
10026b6e:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
10026b74:	5e                   	pop    esi
10026b75:	8b e5                	mov    esp,ebp
10026b77:	5d                   	pop    ebp
10026b78:	c3                   	ret
