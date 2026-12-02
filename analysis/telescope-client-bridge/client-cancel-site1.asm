
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100789a6 <.text+0x779a6>:
100789a6:	80 3d 40 33 54 10 00 	cmp    BYTE PTR ds:0x10543340,0x0
100789ad:	74 0f                	je     0x100789be
100789af:	68 00 f8 14 10       	push   0x1014f800
100789b4:	ff 15 54 26 1b 10    	call   DWORD PTR ds:0x101b2654
100789ba:	83 c4 04             	add    esp,0x4
100789bd:	c3                   	ret
100789be:	83 3d c0 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bc0,0x0
100789c5:	74 0e                	je     0x100789d5
100789c7:	68 14 f8 14 10       	push   0x1014f814
100789cc:	ff 15 54 26 1b 10    	call   DWORD PTR ds:0x101b2654
100789d2:	83 c4 04             	add    esp,0x4
100789d5:	a1 10 2f 1b 10       	mov    eax,ds:0x101b2f10
100789da:	85 c0                	test   eax,eax
100789dc:	7e 05                	jle    0x100789e3
100789de:	83 f8 05             	cmp    eax,0x5
100789e1:	7e 26                	jle    0x10078a09
100789e3:	83 3d d8 36 54 10 00 	cmp    DWORD PTR ds:0x105436d8,0x0
100789ea:	74 0e                	je     0x100789fa
100789ec:	68 24 f8 14 10       	push   0x1014f824
100789f1:	ff 15 54 26 1b 10    	call   DWORD PTR ds:0x101b2654
100789f7:	83 c4 04             	add    esp,0x4
100789fa:	68 00 08 00 00       	push   0x800
100789ff:	b9 88 da 18 10       	mov    ecx,0x1018da88
10078a04:	e8 17 e0 ff ff       	call   0x10076a20
10078a09:	c3                   	ret
