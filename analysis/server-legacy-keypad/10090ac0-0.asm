
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10090ac0 <.text+0x8fac0>:
10090ac0:	55                   	push   ebp
10090ac1:	8b ec                	mov    ebp,esp
10090ac3:	56                   	push   esi
10090ac4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10090ac7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10090aca:	85 f6                	test   esi,esi
10090acc:	75 13                	jne    0x10090ae1
10090ace:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10090ad4:	85 c0                	test   eax,eax
10090ad6:	74 06                	je     0x10090ade
10090ad8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10090ade:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10090ae1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10090ae7:	85 c9                	test   ecx,ecx
10090ae9:	74 07                	je     0x10090af2
10090aeb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10090aee:	85 c0                	test   eax,eax
10090af0:	75 27                	jne    0x10090b19
10090af2:	68 68 03 00 00       	push   0x368
10090af7:	51                   	push   ecx
10090af8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10090afe:	83 c4 08             	add    esp,0x8
10090b01:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10090b04:	85 c0                	test   eax,eax
10090b06:	74 0c                	je     0x10090b14
10090b08:	c7 00 a8 4d 1c 10    	mov    DWORD PTR [eax],0x101c4da8
10090b0e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10090b11:	5e                   	pop    esi
10090b12:	5d                   	pop    ebp
10090b13:	c3                   	ret
10090b14:	33 c0                	xor    eax,eax
10090b16:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10090b19:	5e                   	pop    esi
10090b1a:	5d                   	pop    ebp
10090b1b:	c3                   	ret
