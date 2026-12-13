
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002c850 <.text+0x2b850>:
1002c850:	55                   	push   ebp
1002c851:	8b ec                	mov    ebp,esp
1002c853:	83 ec 18             	sub    esp,0x18
1002c856:	56                   	push   esi
1002c857:	8b f1                	mov    esi,ecx
1002c859:	8b 06                	mov    eax,DWORD PTR [esi]
1002c85b:	ff 50 30             	call   DWORD PTR [eax+0x30]
1002c85e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002c861:	8b 91 b8 00 00 00    	mov    edx,DWORD PTR [ecx+0xb8]
1002c867:	85 d2                	test   edx,edx
1002c869:	74 10                	je     0x1002c87b
1002c86b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002c870:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1002c876:	03 c2                	add    eax,edx
1002c878:	50                   	push   eax
1002c879:	eb 05                	jmp    0x1002c880
1002c87b:	68 64 cb 1a 10       	push   0x101acb64
1002c880:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1002c886:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1002c88c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c88f:	83 c4 08             	add    esp,0x8
1002c892:	83 c0 08             	add    eax,0x8
1002c895:	50                   	push   eax
1002c896:	56                   	push   esi
1002c897:	e8 44 d7 0e 00       	call   0x10119fe0
1002c89c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c89f:	c7 45 f4 00 00 50 41 	mov    DWORD PTR [ebp-0xc],0x41500000
1002c8a6:	c7 45 f8 00 00 50 41 	mov    DWORD PTR [ebp-0x8],0x41500000
1002c8ad:	c7 45 fc 00 00 98 41 	mov    DWORD PTR [ebp-0x4],0x41980000
1002c8b4:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1002c8bb:	00 00 00 
1002c8be:	8d 45 f4             	lea    eax,[ebp-0xc]
1002c8c1:	50                   	push   eax
1002c8c2:	8d 45 e8             	lea    eax,[ebp-0x18]
1002c8c5:	c7 45 e8 00 00 50 c1 	mov    DWORD PTR [ebp-0x18],0xc1500000
1002c8cc:	50                   	push   eax
1002c8cd:	ff 76 04             	push   DWORD PTR [esi+0x4]
1002c8d0:	c7 45 ec 00 00 50 c1 	mov    DWORD PTR [ebp-0x14],0xc1500000
1002c8d7:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
1002c8de:	e8 4d d7 0e 00       	call   0x1011a030
1002c8e3:	8b 06                	mov    eax,DWORD PTR [esi]
1002c8e5:	83 c4 10             	add    esp,0x10
1002c8e8:	8b ce                	mov    ecx,esi
1002c8ea:	c7 46 78 a0 c2 02 10 	mov    DWORD PTR [esi+0x78],0x1002c2a0
1002c8f1:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1002c8f8:	ff 50 08             	call   DWORD PTR [eax+0x8]
1002c8fb:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1002c8fe:	c7 86 80 00 00 00 b0 	mov    DWORD PTR [esi+0x80],0x1002c4b0
1002c905:	c4 02 10 
1002c908:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002c90d:	8b 00                	mov    eax,DWORD PTR [eax]
1002c90f:	89 81 64 02 00 00    	mov    DWORD PTR [ecx+0x264],eax
1002c915:	8b ce                	mov    ecx,esi
1002c917:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c91a:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
1002c921:	00 00 00 
1002c924:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002c927:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
1002c92e:	00 00 00 
1002c931:	e8 aa 20 fe ff       	call   0x1000e9e0
1002c936:	5e                   	pop    esi
1002c937:	8b e5                	mov    esp,ebp
1002c939:	5d                   	pop    ebp
1002c93a:	c3                   	ret
