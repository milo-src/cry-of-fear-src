
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005d170 <.text+0x5c170>:
1005d170:	56                   	push   esi
1005d171:	68 ac dd 1a 10       	push   0x101addac
1005d176:	8b f1                	mov    esi,ecx
1005d178:	e8 13 98 0b 00       	call   0x10116990
1005d17d:	68 64 4d 1b 10       	push   0x101b4d64
1005d182:	e8 09 98 0b 00       	call   0x10116990
1005d187:	68 f4 9a 1a 10       	push   0x101a9af4
1005d18c:	e8 ff 97 0b 00       	call   0x10116990
1005d191:	68 c0 4d 1b 10       	push   0x101b4dc0
1005d196:	e8 95 98 0b 00       	call   0x10116a30
1005d19b:	68 ec 4d 1b 10       	push   0x101b4dec
1005d1a0:	e8 8b 98 0b 00       	call   0x10116a30
1005d1a5:	68 18 4e 1b 10       	push   0x101b4e18
1005d1aa:	e8 81 98 0b 00       	call   0x10116a30
1005d1af:	68 44 4e 1b 10       	push   0x101b4e44
1005d1b4:	e8 77 98 0b 00       	call   0x10116a30
1005d1b9:	68 70 4e 1b 10       	push   0x101b4e70
1005d1be:	e8 6d 98 0b 00       	call   0x10116a30
1005d1c3:	8b 86 6c 01 00 00    	mov    eax,DWORD PTR [esi+0x16c]
1005d1c9:	83 c4 20             	add    esp,0x20
1005d1cc:	85 c0                	test   eax,eax
1005d1ce:	74 09                	je     0x1005d1d9
1005d1d0:	50                   	push   eax
1005d1d1:	e8 6a 97 0b 00       	call   0x10116940
1005d1d6:	83 c4 04             	add    esp,0x4
1005d1d9:	8b 86 70 01 00 00    	mov    eax,DWORD PTR [esi+0x170]
1005d1df:	5e                   	pop    esi
1005d1e0:	85 c0                	test   eax,eax
1005d1e2:	74 09                	je     0x1005d1ed
1005d1e4:	50                   	push   eax
1005d1e5:	e8 56 97 0b 00       	call   0x10116940
1005d1ea:	83 c4 04             	add    esp,0x4
1005d1ed:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1005d1f3:	85 c9                	test   ecx,ecx
1005d1f5:	74 14                	je     0x1005d20b
1005d1f7:	8b 01                	mov    eax,DWORD PTR [ecx]
1005d1f9:	ff 50 20             	call   DWORD PTR [eax+0x20]
1005d1fc:	85 c0                	test   eax,eax
1005d1fe:	74 0b                	je     0x1005d20b
1005d200:	68 98 4e 1b 10       	push   0x101b4e98
1005d205:	e8 86 97 0b 00       	call   0x10116990
1005d20a:	59                   	pop    ecx
1005d20b:	c3                   	ret
