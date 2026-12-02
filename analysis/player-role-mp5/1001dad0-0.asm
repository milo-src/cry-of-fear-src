
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001dad0 <.text+0x1cad0>:
1001dad0:	55                   	push   ebp
1001dad1:	8b ec                	mov    ebp,esp
1001dad3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1001dad6:	8b 80 8c 02 00 00    	mov    eax,DWORD PTR [eax+0x28c]
1001dadc:	85 c0                	test   eax,eax
1001dade:	75 0e                	jne    0x1001daee
1001dae0:	50                   	push   eax
1001dae1:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1001dae7:	83 c4 04             	add    esp,0x4
1001daea:	85 c0                	test   eax,eax
1001daec:	74 4d                	je     0x1001db3b
1001daee:	56                   	push   esi
1001daef:	8b 70 7c             	mov    esi,DWORD PTR [eax+0x7c]
1001daf2:	85 f6                	test   esi,esi
1001daf4:	74 44                	je     0x1001db3a
1001daf6:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
1001daf9:	8b 41 34             	mov    eax,DWORD PTR [ecx+0x34]
1001dafc:	89 86 c4 00 00 00    	mov    DWORD PTR [esi+0xc4],eax
1001db02:	33 c0                	xor    eax,eax
1001db04:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
1001db09:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
1001db10:	0f 97 c0             	seta   al
1001db13:	89 86 3c 23 00 00    	mov    DWORD PTR [esi+0x233c],eax
1001db19:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1001db1c:	8b 80 44 02 00 00    	mov    eax,DWORD PTR [eax+0x244]
1001db22:	85 c0                	test   eax,eax
1001db24:	74 0b                	je     0x1001db31
1001db26:	6a 00                	push   0x0
1001db28:	50                   	push   eax
1001db29:	e8 82 c4 0f 00       	call   0x10119fb0
1001db2e:	83 c4 08             	add    esp,0x8
1001db31:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1001db34:	89 86 88 22 00 00    	mov    DWORD PTR [esi+0x2288],eax
1001db3a:	5e                   	pop    esi
1001db3b:	5d                   	pop    ebp
1001db3c:	c3                   	ret
