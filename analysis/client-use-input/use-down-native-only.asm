
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10079970 <.text+0x78970>:
10079970:	8b 0d 00 26 1b 10    	mov    ecx,DWORD PTR ds:0x101b2600
10079976:	85 c9                	test   ecx,ecx
10079978:	74 6f                	je     0x100799e9
1007997a:	8b 81 88 14 00 00    	mov    eax,DWORD PTR [ecx+0x1488]
10079980:	85 c0                	test   eax,eax
10079982:	74 65                	je     0x100799e9
10079984:	80 b8 bc 00 00 00 00 	cmp    BYTE PTR [eax+0xbc],0x0
1007998b:	74 5c                	je     0x100799e9
1007998d:	80 b8 bd 00 00 00 00 	cmp    BYTE PTR [eax+0xbd],0x0
10079994:	75 53                	jne    0x100799e9
10079996:	c6 05 b8 27 1b 10 00 	mov    BYTE PTR ds:0x101b27b8,0x0
1007999d:	8b 81 88 14 00 00    	mov    eax,DWORD PTR [ecx+0x1488]
100799a3:	68 ff 00 00 00       	push   0xff
100799a8:	68 ff 00 00 00       	push   0xff
100799ad:	68 ff 00 00 00       	push   0xff
100799b2:	c6 80 be 00 00 00 01 	mov    BYTE PTR [eax+0xbe],0x1
100799b9:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
100799be:	68 ff 00 00 00       	push   0xff
100799c3:	8b 80 88 14 00 00    	mov    eax,DWORD PTR [eax+0x1488]
100799c9:	c6 80 cc 00 00 00 00 	mov    BYTE PTR [eax+0xcc],0x0
100799d0:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
100799d5:	8b 80 88 14 00 00    	mov    eax,DWORD PTR [eax+0x1488]
100799db:	8b 88 b4 02 00 00    	mov    ecx,DWORD PTR [eax+0x2b4]
100799e1:	8b 01                	mov    eax,DWORD PTR [ecx]
100799e3:	ff 90 20 01 00 00    	call   DWORD PTR [eax+0x120]
100799e9:	83 3d 58 cb 18 10 00 	cmp    DWORD PTR ds:0x1018cb58,0x0
100799f0:	75 50                	jne    0x10079a42
100799f2:	83 3d 10 2f 1b 10 00 	cmp    DWORD PTR ds:0x101b2f10,0x0
100799f9:	75 47                	jne    0x10079a42
100799fb:	83 3d bc 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bbc,0x0
10079a02:	74 0e                	je     0x10079a12
10079a04:	68 44 f8 14 10       	push   0x1014f844
10079a09:	ff 15 54 26 1b 10    	call   DWORD PTR ds:0x101b2654
10079a0f:	83 c4 04             	add    esp,0x4
10079a12:	83 3d d8 36 54 10 00 	cmp    DWORD PTR ds:0x105436d8,0x0
10079a19:	74 0e                	je     0x10079a29
10079a1b:	68 24 f8 14 10       	push   0x1014f824
10079a20:	ff 15 54 26 1b 10    	call   DWORD PTR ds:0x101b2654
10079a26:	83 c4 04             	add    esp,0x4
10079a29:	68 80 34 54 10       	push   0x10543480
10079a2e:	e8 4d 0d 00 00       	call   0x1007a780
10079a33:	83 c4 04             	add    esp,0x4
10079a36:	b9 88 da 18 10       	mov    ecx,0x1018da88
10079a3b:	6a 20                	push   0x20
10079a3d:	e8 de cf ff ff       	call   0x10076a20
10079a42:	c3                   	ret
