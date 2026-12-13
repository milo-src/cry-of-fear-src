
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10065ce0 <.text+0x64ce0>:
10065ce0:	55                   	push   ebp
10065ce1:	8b ec                	mov    ebp,esp
10065ce3:	83 ec 0c             	sub    esp,0xc
10065ce6:	8d 45 f4             	lea    eax,[ebp-0xc]
10065ce9:	56                   	push   esi
10065cea:	8b f1                	mov    esi,ecx
10065cec:	51                   	push   ecx
10065ced:	c7 04 24 b6 7e b2 3d 	mov    DWORD PTR [esp],0x3db27eb6
10065cf4:	50                   	push   eax
10065cf5:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10065cfb:	e8 a0 a1 07 00       	call   0x100dfea0
10065d00:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10065d05:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
10065d0c:	00 
10065d0d:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10065d10:	77 66                	ja     0x10065d78
10065d12:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10065d19:	75 5d                	jne    0x10065d78
10065d1b:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10065d22:	75 54                	jne    0x10065d78
10065d24:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
10065d2b:	8b ce                	mov    ecx,esi
10065d2d:	8b 06                	mov    eax,DWORD PTR [esi]
10065d2f:	6a 00                	push   0x0
10065d31:	6a 01                	push   0x1
10065d33:	74 04                	je     0x10065d39
10065d35:	6a 10                	push   0x10
10065d37:	eb 02                	jmp    0x10065d3b
10065d39:	6a 00                	push   0x0
10065d3b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10065d41:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10065d47:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10065d4a:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10065d50:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10065d53:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10065d59:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10065d5f:	83 c4 04             	add    esp,0x4
10065d62:	50                   	push   eax
10065d63:	e8 28 96 fa ff       	call   0x1000f390
10065d68:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10065d6d:	83 c4 08             	add    esp,0x8
10065d70:	d8 00                	fadd   DWORD PTR [eax]
10065d72:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
10065d78:	5e                   	pop    esi
10065d79:	8b e5                	mov    esp,ebp
10065d7b:	5d                   	pop    ebp
10065d7c:	c3                   	ret
