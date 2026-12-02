
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100445d0 <.text+0x435d0>:
100445d0:	56                   	push   esi
100445d1:	68 34 03 1b 10       	push   0x101b0334
100445d6:	8b f1                	mov    esi,ecx
100445d8:	e8 b3 23 0d 00       	call   0x10116990
100445dd:	68 ec 02 1b 10       	push   0x101b02ec
100445e2:	e8 a9 23 0d 00       	call   0x10116990
100445e7:	68 f4 9a 1a 10       	push   0x101a9af4
100445ec:	e8 9f 23 0d 00       	call   0x10116990
100445f1:	8b 86 6c 01 00 00    	mov    eax,DWORD PTR [esi+0x16c]
100445f7:	83 c4 0c             	add    esp,0xc
100445fa:	85 c0                	test   eax,eax
100445fc:	74 09                	je     0x10044607
100445fe:	50                   	push   eax
100445ff:	e8 3c 23 0d 00       	call   0x10116940
10044604:	83 c4 04             	add    esp,0x4
10044607:	8b 86 70 01 00 00    	mov    eax,DWORD PTR [esi+0x170]
1004460d:	85 c0                	test   eax,eax
1004460f:	74 09                	je     0x1004461a
10044611:	50                   	push   eax
10044612:	e8 29 23 0d 00       	call   0x10116940
10044617:	83 c4 04             	add    esp,0x4
1004461a:	68 28 b5 1a 10       	push   0x101ab528
1004461f:	e8 6c 23 0d 00       	call   0x10116990
10044624:	68 10 ec 1a 10       	push   0x101aec10
10044629:	89 86 f8 01 00 00    	mov    DWORD PTR [esi+0x1f8],eax
1004462f:	e8 5c 23 0d 00       	call   0x10116990
10044634:	68 3c b5 1a 10       	push   0x101ab53c
10044639:	e8 f2 23 0d 00       	call   0x10116a30
1004463e:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10044644:	83 c4 0c             	add    esp,0xc
10044647:	5e                   	pop    esi
10044648:	85 c9                	test   ecx,ecx
1004464a:	74 16                	je     0x10044662
1004464c:	8b 01                	mov    eax,DWORD PTR [ecx]
1004464e:	ff 50 20             	call   DWORD PTR [eax+0x20]
10044651:	85 c0                	test   eax,eax
10044653:	74 0d                	je     0x10044662
10044655:	68 54 03 1b 10       	push   0x101b0354
1004465a:	e8 31 23 0d 00       	call   0x10116990
1004465f:	83 c4 04             	add    esp,0x4
10044662:	68 78 03 1b 10       	push   0x101b0378
10044667:	e8 c4 23 0d 00       	call   0x10116a30
1004466c:	59                   	pop    ecx
1004466d:	c3                   	ret
