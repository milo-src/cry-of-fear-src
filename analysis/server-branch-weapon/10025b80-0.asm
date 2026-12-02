
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10025b80 <.text+0x24b80>:
10025b80:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025b85:	56                   	push   esi
10025b86:	8b f1                	mov    esi,ecx
10025b88:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10025b8f:	00 
10025b90:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10025b93:	0f 87 1c 01 00 00    	ja     0x10025cb5
10025b99:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10025ba0:	0f 85 0f 01 00 00    	jne    0x10025cb5
10025ba6:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10025bad:	0f 85 02 01 00 00    	jne    0x10025cb5
10025bb3:	6a 01                	push   0x1
10025bb5:	6a 00                	push   0x0
10025bb7:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10025bbd:	83 c4 08             	add    esp,0x8
10025bc0:	83 e8 00             	sub    eax,0x0
10025bc3:	74 0c                	je     0x10025bd1
10025bc5:	83 e8 01             	sub    eax,0x1
10025bc8:	75 6e                	jne    0x10025c38
10025bca:	50                   	push   eax
10025bcb:	6a 01                	push   0x1
10025bcd:	6a 04                	push   0x4
10025bcf:	eb 06                	jmp    0x10025bd7
10025bd1:	6a 00                	push   0x0
10025bd3:	6a 01                	push   0x1
10025bd5:	6a 03                	push   0x3
10025bd7:	8b 06                	mov    eax,DWORD PTR [esi]
10025bd9:	8b ce                	mov    ecx,esi
10025bdb:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10025be1:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10025be7:	51                   	push   ecx
10025be8:	c7 04 24 a4 70 bd 3e 	mov    DWORD PTR [esp],0x3ebd70a4
10025bef:	8b 01                	mov    eax,DWORD PTR [ecx]
10025bf1:	ff 50 08             	call   DWORD PTR [eax+0x8]
10025bf4:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10025bfa:	c7 40 78 90 6e 0e 10 	mov    DWORD PTR [eax+0x78],0x100e6e90
10025c01:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10025c07:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10025c0a:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10025c10:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10025c13:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10025c19:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10025c1f:	83 c4 04             	add    esp,0x4
10025c22:	50                   	push   eax
10025c23:	e8 68 97 fe ff       	call   0x1000f390
10025c28:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025c2d:	83 c4 08             	add    esp,0x8
10025c30:	d8 00                	fadd   DWORD PTR [eax]
10025c32:	d9 9e cc 01 00 00    	fstp   DWORD PTR [esi+0x1cc]
10025c38:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10025c3e:	6a 00                	push   0x0
10025c40:	68 80 b4 1a 10       	push   0x101ab480
10025c45:	e8 f6 45 0c 00       	call   0x100ea240
10025c4a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10025c50:	6a 64                	push   0x64
10025c52:	6a 00                	push   0x0
10025c54:	83 ec 08             	sub    esp,0x8
10025c57:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10025c5a:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10025c61:	3f 
10025c62:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10025c69:	68 f0 b3 1a 10       	push   0x101ab3f0
10025c6e:	6a 01                	push   0x1
10025c70:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10025c76:	e8 75 6d 0d 00       	call   0x100fc9f0
10025c7b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10025c81:	83 c4 1c             	add    esp,0x1c
10025c84:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10025c87:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10025c8d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10025c90:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10025c96:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10025c9c:	83 c4 04             	add    esp,0x4
10025c9f:	50                   	push   eax
10025ca0:	e8 eb 96 fe ff       	call   0x1000f390
10025ca5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10025caa:	83 c4 08             	add    esp,0x8
10025cad:	d8 00                	fadd   DWORD PTR [eax]
10025caf:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
10025cb5:	5e                   	pop    esi
10025cb6:	c3                   	ret
