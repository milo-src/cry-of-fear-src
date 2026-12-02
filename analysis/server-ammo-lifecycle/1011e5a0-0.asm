
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011e5a0 <.text+0x11d5a0>:
1011e5a0:	55                   	push   ebp
1011e5a1:	8b ec                	mov    ebp,esp
1011e5a3:	83 ec 0c             	sub    esp,0xc
1011e5a6:	56                   	push   esi
1011e5a7:	57                   	push   edi
1011e5a8:	8b f9                	mov    edi,ecx
1011e5aa:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1011e5ad:	81 88 18 01 00 00 80 	or     DWORD PTR [eax+0x118],0x80
1011e5b4:	00 00 00 
1011e5b7:	8b 4f 14             	mov    ecx,DWORD PTR [edi+0x14]
1011e5ba:	c7 47 7c 00 00 00 00 	mov    DWORD PTR [edi+0x7c],0x0
1011e5c1:	c7 87 80 00 00 00 00 	mov    DWORD PTR [edi+0x80],0x0
1011e5c8:	00 00 00 
1011e5cb:	85 c9                	test   ecx,ecx
1011e5cd:	74 0a                	je     0x1011e5d9
1011e5cf:	8b 01                	mov    eax,DWORD PTR [ecx]
1011e5d1:	ff 50 40             	call   DWORD PTR [eax+0x40]
1011e5d4:	83 e0 02             	and    eax,0x2
1011e5d7:	eb 05                	jmp    0x1011e5de
1011e5d9:	b8 02 00 00 00       	mov    eax,0x2
1011e5de:	89 87 dc 00 00 00    	mov    DWORD PTR [edi+0xdc],eax
1011e5e4:	8d 55 f4             	lea    edx,[ebp-0xc]
1011e5e7:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1011e5ed:	57                   	push   edi
1011e5ee:	52                   	push   edx
1011e5ef:	8b 01                	mov    eax,DWORD PTR [ecx]
1011e5f1:	ff 90 b8 00 00 00    	call   DWORD PTR [eax+0xb8]
1011e5f7:	50                   	push   eax
1011e5f8:	57                   	push   edi
1011e5f9:	e8 e2 b9 ff ff       	call   0x10119fe0
1011e5fe:	8b 37                	mov    esi,DWORD PTR [edi]
1011e600:	83 c4 08             	add    esp,0x8
1011e603:	c7 47 78 50 e1 11 10 	mov    DWORD PTR [edi+0x78],0x1011e150
1011e60a:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1011e610:	57                   	push   edi
1011e611:	8b 01                	mov    eax,DWORD PTR [ecx]
1011e613:	8b 80 b4 00 00 00    	mov    eax,DWORD PTR [eax+0xb4]
1011e619:	ff d0                	call   eax
1011e61b:	51                   	push   ecx
1011e61c:	8b cf                	mov    ecx,edi
1011e61e:	d9 1c 24             	fstp   DWORD PTR [esp]
1011e621:	ff 56 10             	call   DWORD PTR [esi+0x10]
1011e624:	8b c7                	mov    eax,edi
1011e626:	5f                   	pop    edi
1011e627:	5e                   	pop    esi
1011e628:	8b e5                	mov    esp,ebp
1011e62a:	5d                   	pop    ebp
1011e62b:	c3                   	ret
