
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10061230 <.text+0x60230>:
10061230:	55                   	push   ebp
10061231:	8b ec                	mov    ebp,esp
10061233:	56                   	push   esi
10061234:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10061237:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1006123a:	85 f6                	test   esi,esi
1006123c:	75 13                	jne    0x10061251
1006123e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10061244:	85 c0                	test   eax,eax
10061246:	74 06                	je     0x1006124e
10061248:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1006124e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10061251:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10061257:	85 c9                	test   ecx,ecx
10061259:	74 07                	je     0x10061262
1006125b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1006125e:	85 c0                	test   eax,eax
10061260:	75 27                	jne    0x10061289
10061262:	68 1c 01 00 00       	push   0x11c
10061267:	51                   	push   ecx
10061268:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1006126e:	83 c4 08             	add    esp,0x8
10061271:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10061274:	85 c0                	test   eax,eax
10061276:	74 0c                	je     0x10061284
10061278:	c7 00 fc 5f 1b 10    	mov    DWORD PTR [eax],0x101b5ffc
1006127e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10061281:	5e                   	pop    esi
10061282:	5d                   	pop    ebp
10061283:	c3                   	ret
10061284:	33 c0                	xor    eax,eax
10061286:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10061289:	5e                   	pop    esi
1006128a:	5d                   	pop    ebp
1006128b:	c3                   	ret
