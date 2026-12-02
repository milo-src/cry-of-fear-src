
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10071640 <.text+0x70640>:
10071640:	56                   	push   esi
10071641:	68 64 9a 1b 10       	push   0x101b9a64
10071646:	8b f1                	mov    esi,ecx
10071648:	e8 43 53 0a 00       	call   0x10116990
1007164d:	68 04 9a 1b 10       	push   0x101b9a04
10071652:	e8 39 53 0a 00       	call   0x10116990
10071657:	68 f4 9a 1a 10       	push   0x101a9af4
1007165c:	e8 2f 53 0a 00       	call   0x10116990
10071661:	8b 86 6c 01 00 00    	mov    eax,DWORD PTR [esi+0x16c]
10071667:	83 c4 0c             	add    esp,0xc
1007166a:	85 c0                	test   eax,eax
1007166c:	74 09                	je     0x10071677
1007166e:	50                   	push   eax
1007166f:	e8 cc 52 0a 00       	call   0x10116940
10071674:	83 c4 04             	add    esp,0x4
10071677:	8b 86 70 01 00 00    	mov    eax,DWORD PTR [esi+0x170]
1007167d:	5e                   	pop    esi
1007167e:	85 c0                	test   eax,eax
10071680:	74 09                	je     0x1007168b
10071682:	50                   	push   eax
10071683:	e8 b8 52 0a 00       	call   0x10116940
10071688:	83 c4 04             	add    esp,0x4
1007168b:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10071691:	85 c9                	test   ecx,ecx
10071693:	74 16                	je     0x100716ab
10071695:	8b 01                	mov    eax,DWORD PTR [ecx]
10071697:	ff 50 20             	call   DWORD PTR [eax+0x20]
1007169a:	85 c0                	test   eax,eax
1007169c:	74 0d                	je     0x100716ab
1007169e:	68 94 9a 1b 10       	push   0x101b9a94
100716a3:	e8 e8 52 0a 00       	call   0x10116990
100716a8:	83 c4 04             	add    esp,0x4
100716ab:	68 cc 9a 1b 10       	push   0x101b9acc
100716b0:	e8 7b 53 0a 00       	call   0x10116a30
100716b5:	68 f8 9a 1b 10       	push   0x101b9af8
100716ba:	e8 71 53 0a 00       	call   0x10116a30
100716bf:	68 24 9b 1b 10       	push   0x101b9b24
100716c4:	e8 67 53 0a 00       	call   0x10116a30
100716c9:	68 38 af 1a 10       	push   0x101aaf38
100716ce:	e8 5d 53 0a 00       	call   0x10116a30
100716d3:	83 c4 10             	add    esp,0x10
100716d6:	c3                   	ret
