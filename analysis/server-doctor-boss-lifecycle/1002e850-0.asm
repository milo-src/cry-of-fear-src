
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002e850 <.text+0x2d850>:
1002e850:	56                   	push   esi
1002e851:	8b f1                	mov    esi,ecx
1002e853:	83 be 68 03 00 00 00 	cmp    DWORD PTR [esi+0x368],0x0
1002e85a:	c7 86 70 03 00 00 02 	mov    DWORD PTR [esi+0x370],0x2
1002e861:	00 00 00 
1002e864:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002e869:	8b 00                	mov    eax,DWORD PTR [eax]
1002e86b:	89 86 80 03 00 00    	mov    DWORD PTR [esi+0x380],eax
1002e871:	75 3a                	jne    0x1002e8ad
1002e873:	57                   	push   edi
1002e874:	68 30 21 1a 10       	push   0x101a2130
1002e879:	6a 00                	push   0x0
1002e87b:	e8 e0 9b 0e 00       	call   0x10118460
1002e880:	8b f8                	mov    edi,eax
1002e882:	83 c4 08             	add    esp,0x8
1002e885:	85 ff                	test   edi,edi
1002e887:	74 23                	je     0x1002e8ac
1002e889:	8b 17                	mov    edx,DWORD PTR [edi]
1002e88b:	8b cf                	mov    ecx,edi
1002e88d:	ff 92 d0 00 00 00    	call   DWORD PTR [edx+0xd0]
1002e893:	85 c0                	test   eax,eax
1002e895:	74 15                	je     0x1002e8ac
1002e897:	ff 77 04             	push   DWORD PTR [edi+0x4]
1002e89a:	e8 41 3d fe ff       	call   0x100125e0
1002e89f:	83 c4 04             	add    esp,0x4
1002e8a2:	85 c0                	test   eax,eax
1002e8a4:	74 06                	je     0x1002e8ac
1002e8a6:	89 86 68 03 00 00    	mov    DWORD PTR [esi+0x368],eax
1002e8ac:	5f                   	pop    edi
1002e8ad:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002e8b0:	5e                   	pop    esi
1002e8b1:	c7 80 a4 01 00 00 80 	mov    DWORD PTR [eax+0x1a4],0x80
1002e8b8:	00 00 00 
1002e8bb:	c2 04 00             	ret    0x4
