
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10094ac0 <.text+0x93ac0>:
10094ac0:	56                   	push   esi
10094ac1:	8b f1                	mov    esi,ecx
10094ac3:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10094ac6:	8b 82 4c 01 00 00    	mov    eax,DWORD PTR [edx+0x14c]
10094acc:	83 e0 0f             	and    eax,0xf
10094acf:	74 2d                	je     0x10094afe
10094ad1:	83 f8 03             	cmp    eax,0x3
10094ad4:	74 28                	je     0x10094afe
10094ad6:	8b 82 10 01 00 00    	mov    eax,DWORD PTR [edx+0x110]
10094adc:	25 ff 0f 00 00       	and    eax,0xfff
10094ae1:	50                   	push   eax
10094ae2:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
10094ae8:	83 c4 04             	add    esp,0x4
10094aeb:	85 c0                	test   eax,eax
10094aed:	74 07                	je     0x10094af6
10094aef:	05 88 00 00 00       	add    eax,0x88
10094af4:	5e                   	pop    esi
10094af5:	c3                   	ret
10094af6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10094af9:	83 c0 50             	add    eax,0x50
10094afc:	5e                   	pop    esi
10094afd:	c3                   	ret
10094afe:	8d 42 50             	lea    eax,[edx+0x50]
10094b01:	5e                   	pop    esi
10094b02:	c3                   	ret
