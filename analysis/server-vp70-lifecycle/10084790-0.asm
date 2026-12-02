
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10084790 <.text+0x83790>:
10084790:	56                   	push   esi
10084791:	68 8c dd 1a 10       	push   0x101add8c
10084796:	8b f1                	mov    esi,ecx
10084798:	e8 f3 21 09 00       	call   0x10116990
1008479d:	68 a4 e3 1b 10       	push   0x101be3a4
100847a2:	e8 e9 21 09 00       	call   0x10116990
100847a7:	68 f4 9a 1a 10       	push   0x101a9af4
100847ac:	e8 df 21 09 00       	call   0x10116990
100847b1:	8b 86 6c 01 00 00    	mov    eax,DWORD PTR [esi+0x16c]
100847b7:	83 c4 0c             	add    esp,0xc
100847ba:	85 c0                	test   eax,eax
100847bc:	74 09                	je     0x100847c7
100847be:	50                   	push   eax
100847bf:	e8 7c 21 09 00       	call   0x10116940
100847c4:	83 c4 04             	add    esp,0x4
100847c7:	8b 86 70 01 00 00    	mov    eax,DWORD PTR [esi+0x170]
100847cd:	85 c0                	test   eax,eax
100847cf:	74 09                	je     0x100847da
100847d1:	50                   	push   eax
100847d2:	e8 69 21 09 00       	call   0x10116940
100847d7:	83 c4 04             	add    esp,0x4
100847da:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100847e0:	85 c9                	test   ecx,ecx
100847e2:	74 16                	je     0x100847fa
100847e4:	8b 01                	mov    eax,DWORD PTR [ecx]
100847e6:	ff 50 20             	call   DWORD PTR [eax+0x20]
100847e9:	85 c0                	test   eax,eax
100847eb:	74 0d                	je     0x100847fa
100847ed:	68 ec e3 1b 10       	push   0x101be3ec
100847f2:	e8 99 21 09 00       	call   0x10116990
100847f7:	83 c4 04             	add    esp,0x4
100847fa:	68 28 b5 1a 10       	push   0x101ab528
100847ff:	e8 8c 21 09 00       	call   0x10116990
10084804:	68 10 ec 1a 10       	push   0x101aec10
10084809:	89 86 fc 01 00 00    	mov    DWORD PTR [esi+0x1fc],eax
1008480f:	e8 7c 21 09 00       	call   0x10116990
10084814:	68 3c b5 1a 10       	push   0x101ab53c
10084819:	e8 12 22 09 00       	call   0x10116a30
1008481e:	68 14 e4 1b 10       	push   0x101be414
10084823:	e8 08 22 09 00       	call   0x10116a30
10084828:	68 6c df 1a 10       	push   0x101adf6c
1008482d:	e8 fe 21 09 00       	call   0x10116a30
10084832:	68 c8 df 1a 10       	push   0x101adfc8
10084837:	e8 f4 21 09 00       	call   0x10116a30
1008483c:	68 30 e4 1b 10       	push   0x101be430
10084841:	e8 ea 21 09 00       	call   0x10116a30
10084846:	68 7c e3 1b 10       	push   0x101be37c
1008484b:	e8 e0 21 09 00       	call   0x10116a30
10084850:	83 c4 20             	add    esp,0x20
10084853:	5e                   	pop    esi
10084854:	c3                   	ret
