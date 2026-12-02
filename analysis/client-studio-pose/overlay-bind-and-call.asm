
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008cd07 <.text+0x8bd07>:
1008cd07:	46                   	inc    esi
1008cd08:	10 50 8d             	adc    BYTE PTR [eax-0x73],dl
1008cd0b:	46                   	inc    esi
1008cd0c:	08 50 8d             	or     BYTE PTR [eax-0x73],dl
1008cd0f:	46                   	inc    esi
1008cd10:	20 50 ff             	and    BYTE PTR [eax-0x1],dl
1008cd13:	15 d8 57 54 10       	adc    eax,0x105457d8
1008cd18:	8d 86 80 40 00 00    	lea    eax,[esi+0x4080]
1008cd1e:	50                   	push   eax
1008cd1f:	8d 86 74 40 00 00    	lea    eax,[esi+0x4074]
1008cd25:	50                   	push   eax
1008cd26:	8d 86 68 40 00 00    	lea    eax,[esi+0x4068]
1008cd2c:	50                   	push   eax
1008cd2d:	8d 86 8c 40 00 00    	lea    eax,[esi+0x408c]
1008cd33:	50                   	push   eax
1008cd34:	ff 15 e0 57 54 10    	call   DWORD PTR ds:0x105457e0
1008cd3a:	8d 86 64 40 00 00    	lea    eax,[esi+0x4064]
1008cd40:	50                   	push   eax
1008cd41:	8d 86 60 40 00 00    	lea    eax,[esi+0x4060]
1008cd47:	50                   	push   eax
1008cd48:	ff 15 ec 57 54 10    	call   DWORD PTR ds:0x105457ec
1008cd4e:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008cd51:	8b 80 94 0b 00 00    	mov    eax,DWORD PTR [eax+0xb94]
1008cd57:	50                   	push   eax
1008cd58:	89 46 34             	mov    DWORD PTR [esi+0x34],eax
1008cd5b:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
1008cd61:	50                   	push   eax
1008cd62:	89 46 44             	mov    DWORD PTR [esi+0x44],eax
1008cd65:	ff 15 3c 58 54 10    	call   DWORD PTR ds:0x1054583c
1008cd6b:	ff 76 34             	push   DWORD PTR [esi+0x34]
1008cd6e:	ff 15 40 58 54 10    	call   DWORD PTR ds:0x10545840
1008cd74:	a1 08 d5 4c 10       	mov    eax,ds:0x104cd508
1008cd79:	83 c4 30             	add    esp,0x30
1008cd7c:	0f 57 c9             	xorps  xmm1,xmm1
1008cd7f:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008cd84:	0f 2e c1             	ucomiss xmm0,xmm1
1008cd87:	9f                   	lahf
1008cd88:	f6 c4 44             	test   ah,0x44
1008cd8b:	7b 1a                	jnp    0x1008cda7
1008cd8d:	a1 38 d5 4c 10       	mov    eax,ds:0x104cd538
1008cd92:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008cd97:	0f 2e c1             	ucomiss xmm0,xmm1
1008cd9a:	9f                   	lahf
1008cd9b:	f6 c4 44             	test   ah,0x44
1008cd9e:	7b 07                	jnp    0x1008cda7
1008cda0:	8b ce                	mov    ecx,esi
1008cda2:	e8 d9 be fd ff       	call   0x10068c80
1008cda7:	8b 06                	mov    eax,DWORD PTR [esi]
1008cda9:	8b ce                	mov    ecx,esi
1008cdab:	6a 00                	push   0x0
1008cdad:	ff 50 14             	call   DWORD PTR [eax+0x14]
1008cdb0:	83 3d b0 58 54 10 03 	cmp    DWORD PTR ds:0x105458b0,0x3
1008cdb7:	75 65                	jne    0x1008ce1e
1008cdb9:	a1 78 d5 18 10       	mov    eax,ds:0x1018d578
1008cdbe:	85 c0                	test   eax,eax
1008cdc0:	74 5c                	je     0x1008ce1e
1008cdc2:	83 b8 9c 00 00 00 0f 	cmp    DWORD PTR [eax+0x9c],0xf
1008cdc9:	75 53                	jne    0x1008ce1e
1008cdcb:	8b 86 a0 40 00 00    	mov    eax,DWORD PTR [esi+0x40a0]
1008cdd1:	f3 0f 10 0d 28 e4 13 	movss  xmm1,DWORD PTR ds:0x1013e428
1008cdd8:	10 
1008cdd9:	6a 01                	push   0x1
1008cddb:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
1008cde0:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008cde4:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1008cde9:	8b 86 a0 40 00 00    	mov    eax,DWORD PTR [esi+0x40a0]
1008cdef:	f3 0f 10 40 14       	movss  xmm0,DWORD PTR [eax+0x14]
1008cdf4:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008cdf8:	f3 0f 11 40 14       	movss  DWORD PTR [eax+0x14],xmm0
1008cdfd:	8b 86 a0 40 00 00    	mov    eax,DWORD PTR [esi+0x40a0]
1008ce03:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
1008ce08:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008ce0c:	f3 0f 11 40 24       	movss  DWORD PTR [eax+0x24],xmm0
1008ce11:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
1008ce16:	8b 40 28             	mov    eax,DWORD PTR [eax+0x28]
1008ce19:	ff d0                	call   eax
1008ce1b:	83 c4 04             	add    esp,0x4
1008ce1e:	8b 8e 9c 40 00 00    	mov    ecx,DWORD PTR [esi+0x409c]
1008ce24:	ff 01                	inc    DWORD PTR [ecx]
1008ce26:	8b 8e 98 40 00 00    	mov    ecx,DWORD PTR [esi+0x4098]
1008ce2c:	ff 01                	inc    DWORD PTR [ecx]
1008ce2e:	8b 4e 44             	mov    ecx,DWORD PTR [esi+0x44]
1008ce31:	83 b9 cc 00 00 00 00 	cmp    DWORD PTR [ecx+0xcc],0x0
1008ce38:	0f 84 86 00 00 00    	je     0x1008cec4
1008ce3e:	8b 06                	mov    eax,DWORD PTR [esi]
1008ce40:	8b ce                	mov    ecx,esi
1008ce42:	ff 50 18             	call   DWORD PTR [eax+0x18]
1008ce45:	8b 06                	mov    eax,DWORD PTR [esi]
1008ce47:	8b ce                	mov    ecx,esi
1008ce49:	ff 50 20             	call   DWORD PTR [eax+0x20]
