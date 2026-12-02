
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100b3240 <.text+0xb2240>:
100b3240:	55                   	push   ebp
100b3241:	8b ec                	mov    ebp,esp
100b3243:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
100b3246:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100b3249:	e8 02 d6 fc ff       	call   0x10080850
100b324e:	83 c4 08             	add    esp,0x8
100b3251:	83 3d c0 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bc0,0x0
100b3258:	74 32                	je     0x100b328c
100b325a:	56                   	push   esi
100b325b:	e8 50 d6 fc ff       	call   0x100808b0
100b3260:	8b f0                	mov    esi,eax
100b3262:	85 f6                	test   esi,esi
100b3264:	78 1e                	js     0x100b3284
100b3266:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
100b326c:	8b 0d c0 2b 54 10    	mov    ecx,DWORD PTR ds:0x10542bc0
100b3272:	d9 99 0c 03 00 00    	fstp   DWORD PTR [ecx+0x30c]
100b3278:	8b 0d c0 2b 54 10    	mov    ecx,DWORD PTR ds:0x10542bc0
100b327e:	89 b1 dc 02 00 00    	mov    DWORD PTR [ecx+0x2dc],esi
100b3284:	b8 01 00 00 00       	mov    eax,0x1
100b3289:	5e                   	pop    esi
100b328a:	5d                   	pop    ebp
100b328b:	c3                   	ret
100b328c:	b8 01 00 00 00       	mov    eax,0x1
100b3291:	5d                   	pop    ebp
100b3292:	c3                   	ret
