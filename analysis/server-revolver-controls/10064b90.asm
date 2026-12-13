
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10064b90 <.text+0x63b90>:
10064b90:	83 3d 10 2f 22 10 00 	cmp    DWORD PTR ds:0x10222f10,0x0
10064b97:	b8 78 72 1b 10       	mov    eax,0x101b7278
10064b9c:	56                   	push   esi
10064b9d:	8b f1                	mov    esi,ecx
10064b9f:	b9 64 dd 1a 10       	mov    ecx,0x101add64
10064ba4:	0f 44 c1             	cmove  eax,ecx
10064ba7:	50                   	push   eax
10064ba8:	e8 e3 1d 0b 00       	call   0x10116990
10064bad:	8b 86 6c 01 00 00    	mov    eax,DWORD PTR [esi+0x16c]
10064bb3:	83 c4 04             	add    esp,0x4
10064bb6:	85 c0                	test   eax,eax
10064bb8:	74 09                	je     0x10064bc3
10064bba:	50                   	push   eax
10064bbb:	e8 80 1d 0b 00       	call   0x10116940
10064bc0:	83 c4 04             	add    esp,0x4
10064bc3:	8b 86 70 01 00 00    	mov    eax,DWORD PTR [esi+0x170]
10064bc9:	85 c0                	test   eax,eax
10064bcb:	74 09                	je     0x10064bd6
10064bcd:	50                   	push   eax
10064bce:	e8 6d 1d 0b 00       	call   0x10116940
10064bd3:	83 c4 04             	add    esp,0x4
10064bd6:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10064bdc:	85 c9                	test   ecx,ecx
10064bde:	74 16                	je     0x10064bf6
10064be0:	8b 01                	mov    eax,DWORD PTR [ecx]
10064be2:	ff 50 20             	call   DWORD PTR [eax+0x20]
10064be5:	85 c0                	test   eax,eax
10064be7:	74 0d                	je     0x10064bf6
10064be9:	68 a8 72 1b 10       	push   0x101b72a8
10064bee:	e8 9d 1d 0b 00       	call   0x10116990
10064bf3:	83 c4 04             	add    esp,0x4
10064bf6:	68 24 72 1b 10       	push   0x101b7224
10064bfb:	e8 90 1d 0b 00       	call   0x10116990
10064c00:	68 f4 9a 1a 10       	push   0x101a9af4
10064c05:	e8 86 1d 0b 00       	call   0x10116990
10064c0a:	68 28 b5 1a 10       	push   0x101ab528
10064c0f:	e8 7c 1d 0b 00       	call   0x10116990
10064c14:	68 10 ec 1a 10       	push   0x101aec10
10064c19:	89 86 04 02 00 00    	mov    DWORD PTR [esi+0x204],eax
10064c1f:	e8 6c 1d 0b 00       	call   0x10116990
10064c24:	68 3c b5 1a 10       	push   0x101ab53c
10064c29:	e8 02 1e 0b 00       	call   0x10116a30
10064c2e:	68 d4 d0 1a 10       	push   0x101ad0d4
10064c33:	e8 f8 1d 0b 00       	call   0x10116a30
10064c38:	83 c4 18             	add    esp,0x18
10064c3b:	5e                   	pop    esi
10064c3c:	c3                   	ret
