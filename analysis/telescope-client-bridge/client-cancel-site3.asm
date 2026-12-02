
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100799e9 <.text+0x789e9>:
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
