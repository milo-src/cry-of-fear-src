
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100afaf5 <.text+0xaeaf5>:
100afaf5:	ff 15 d8 26 1b 10    	call   DWORD PTR ds:0x101b26d8
100afafb:	8b f8                	mov    edi,eax
100afafd:	8b 44 24 3c          	mov    eax,DWORD PTR [esp+0x3c]
100afb01:	89 7c 24 38          	mov    DWORD PTR [esp+0x38],edi
100afb05:	0f b6 88 00 03 00 00 	movzx  ecx,BYTE PTR [eax+0x300]
100afb0c:	88 8f 00 03 00 00    	mov    BYTE PTR [edi+0x300],cl
100afb12:	0f b6 88 01 03 00 00 	movzx  ecx,BYTE PTR [eax+0x301]
100afb19:	88 8f 01 03 00 00    	mov    BYTE PTR [edi+0x301],cl
100afb1f:	0f b6 88 02 03 00 00 	movzx  ecx,BYTE PTR [eax+0x302]
100afb26:	88 8f 02 03 00 00    	mov    BYTE PTR [edi+0x302],cl
100afb2c:	8b 80 fc 02 00 00    	mov    eax,DWORD PTR [eax+0x2fc]
100afb32:	89 87 fc 02 00 00    	mov    DWORD PTR [edi+0x2fc],eax
100afb38:	83 3d 20 d2 18 10 01 	cmp    DWORD PTR ds:0x1018d220,0x1
100afb3f:	75 15                	jne    0x100afb56
100afb41:	8b 87 94 0b 00 00    	mov    eax,DWORD PTR [edi+0xb94]
100afb47:	a3 a8 9e 55 10       	mov    ds:0x10559ea8,eax
100afb4c:	c7 87 94 0b 00 00 00 	mov    DWORD PTR [edi+0xb94],0x0
100afb53:	00 00 00 
100afb56:	8d 87 48 0b 00 00    	lea    eax,[edi+0xb48]
100afb5c:	6a 00                	push   0x0
100afb5e:	50                   	push   eax
100afb5f:	ff 15 ec 26 1b 10    	call   DWORD PTR ds:0x101b26ec
100afb65:	83 c4 08             	add    esp,0x8
100afb68:	83 f8 fd             	cmp    eax,0xfffffffd
100afb6b:	75 2c                	jne    0x100afb99
100afb6d:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
100afb73:	d9 1d a0 95 55 10    	fstp   DWORD PTR ds:0x105595a0
100afb79:	c7 05 a4 95 55 10 00 	mov    DWORD PTR ds:0x105595a4,0x41200000
100afb80:	00 20 41 
100afb83:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
100afb89:	d9 1d a8 95 55 10    	fstp   DWORD PTR ds:0x105595a8
100afb8f:	c7 05 ac 95 55 10 00 	mov    DWORD PTR ds:0x105595ac,0x0
100afb96:	00 00 00 
