
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003d170 <.text+0x3c170>:
1003d170:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1003d173:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
1003d179:	85 c9                	test   ecx,ecx
1003d17b:	74 0f                	je     0x1003d18c
1003d17d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003d182:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1003d188:	03 c1                	add    eax,ecx
1003d18a:	eb 05                	jmp    0x1003d191
1003d18c:	b8 4c f0 1a 10       	mov    eax,0x101af04c
1003d191:	56                   	push   esi
1003d192:	50                   	push   eax
1003d193:	e8 f8 97 0d 00       	call   0x10116990
1003d198:	83 c4 04             	add    esp,0x4
1003d19b:	33 f6                	xor    esi,esi
1003d19d:	0f 1f 00             	nop    DWORD PTR [eax]
1003d1a0:	ff b6 bc 22 21 10    	push   DWORD PTR [esi+0x102122bc]
1003d1a6:	e8 85 98 0d 00       	call   0x10116a30
1003d1ab:	83 c6 04             	add    esi,0x4
1003d1ae:	83 c4 04             	add    esp,0x4
1003d1b1:	83 fe 10             	cmp    esi,0x10
1003d1b4:	72 ea                	jb     0x1003d1a0
1003d1b6:	ff 35 cc 22 21 10    	push   DWORD PTR ds:0x102122cc
1003d1bc:	e8 6f 98 0d 00       	call   0x10116a30
1003d1c1:	ff 35 a8 22 21 10    	push   DWORD PTR ds:0x102122a8
1003d1c7:	e8 64 98 0d 00       	call   0x10116a30
1003d1cc:	ff 35 b4 22 21 10    	push   DWORD PTR ds:0x102122b4
1003d1d2:	e8 59 98 0d 00       	call   0x10116a30
1003d1d7:	83 c4 0c             	add    esp,0xc
1003d1da:	33 f6                	xor    esi,esi
1003d1dc:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
1003d1e0:	ff b6 ac 22 21 10    	push   DWORD PTR [esi+0x102122ac]
1003d1e6:	e8 45 98 0d 00       	call   0x10116a30
1003d1eb:	83 c6 04             	add    esi,0x4
1003d1ee:	83 c4 04             	add    esp,0x4
1003d1f1:	83 fe 08             	cmp    esi,0x8
1003d1f4:	72 ea                	jb     0x1003d1e0
1003d1f6:	ff 35 b4 22 21 10    	push   DWORD PTR ds:0x102122b4
1003d1fc:	e8 2f 98 0d 00       	call   0x10116a30
1003d201:	ff 35 b8 22 21 10    	push   DWORD PTR ds:0x102122b8
1003d207:	e8 24 98 0d 00       	call   0x10116a30
1003d20c:	83 c4 08             	add    esp,0x8
1003d20f:	33 f6                	xor    esi,esi
1003d211:	ff b6 d0 22 21 10    	push   DWORD PTR [esi+0x102122d0]
1003d217:	e8 14 98 0d 00       	call   0x10116a30
1003d21c:	83 c6 04             	add    esi,0x4
1003d21f:	83 c4 04             	add    esp,0x4
1003d222:	83 fe 08             	cmp    esi,0x8
1003d225:	72 ea                	jb     0x1003d211
1003d227:	68 40 e8 1a 10       	push   0x101ae840
1003d22c:	e8 ff 97 0d 00       	call   0x10116a30
1003d231:	68 5c e8 1a 10       	push   0x101ae85c
1003d236:	e8 f5 97 0d 00       	call   0x10116a30
1003d23b:	68 78 e8 1a 10       	push   0x101ae878
1003d240:	e8 eb 97 0d 00       	call   0x10116a30
1003d245:	68 94 e8 1a 10       	push   0x101ae894
1003d24a:	e8 e1 97 0d 00       	call   0x10116a30
1003d24f:	68 60 f0 1a 10       	push   0x101af060
1003d254:	e8 d7 97 0d 00       	call   0x10116a30
1003d259:	68 7c f0 1a 10       	push   0x101af07c
1003d25e:	e8 cd 97 0d 00       	call   0x10116a30
1003d263:	68 94 f0 1a 10       	push   0x101af094
1003d268:	e8 c3 97 0d 00       	call   0x10116a30
1003d26d:	68 b0 f0 1a 10       	push   0x101af0b0
1003d272:	e8 b9 97 0d 00       	call   0x10116a30
1003d277:	83 c4 20             	add    esp,0x20
1003d27a:	5e                   	pop    esi
1003d27b:	c3                   	ret
