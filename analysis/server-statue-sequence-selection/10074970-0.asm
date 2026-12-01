
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074970 <.text+0x73970>:
10074970:	56                   	push   esi
10074971:	8b f1                	mov    esi,ecx
10074973:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
10074979:	83 f8 02             	cmp    eax,0x2
1007497c:	0f 84 b0 00 00 00    	je     0x10074a32
10074982:	83 f8 03             	cmp    eax,0x3
10074985:	0f 84 a7 00 00 00    	je     0x10074a32
1007498b:	83 f8 04             	cmp    eax,0x4
1007498e:	0f 84 9e 00 00 00    	je     0x10074a32
10074994:	83 e8 00             	sub    eax,0x0
10074997:	74 51                	je     0x100749ea
10074999:	83 e8 01             	sub    eax,0x1
1007499c:	0f 85 8a 00 00 00    	jne    0x10074a2c
100749a2:	68 80 a9 1b 10       	push   0x101ba980
100749a7:	e8 84 09 00 00       	call   0x10075330
100749ac:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100749af:	6a 64                	push   0x64
100749b1:	6a 00                	push   0x0
100749b3:	83 ec 08             	sub    esp,0x8
100749b6:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100749bd:	3f 
100749be:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100749c5:	68 10 a9 1b 10       	push   0x101ba910
100749ca:	6a 04                	push   0x4
100749cc:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100749d2:	e8 19 80 08 00       	call   0x100fc9f0
100749d7:	83 c4 1c             	add    esp,0x1c
100749da:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
100749e1:	00 00 00 
100749e4:	5e                   	pop    esi
100749e5:	e9 46 f6 ff ff       	jmp    0x10074030
100749ea:	68 50 a9 1b 10       	push   0x101ba950
100749ef:	e8 3c 09 00 00       	call   0x10075330
100749f4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100749f7:	6a 64                	push   0x64
100749f9:	6a 00                	push   0x0
100749fb:	83 ec 08             	sub    esp,0x8
100749fe:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074a05:	3f 
10074a06:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074a0d:	68 10 a9 1b 10       	push   0x101ba910
10074a12:	6a 04                	push   0x4
10074a14:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074a1a:	e8 d1 7f 08 00       	call   0x100fc9f0
10074a1f:	c7 86 00 01 00 00 03 	mov    DWORD PTR [esi+0x100],0x3
10074a26:	00 00 00 
10074a29:	83 c4 1c             	add    esp,0x1c
10074a2c:	5e                   	pop    esi
10074a2d:	e9 fe f5 ff ff       	jmp    0x10074030
10074a32:	5e                   	pop    esi
10074a33:	c3                   	ret
