
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10078920 <.text+0x77920>:
10078920:	68 a4 34 54 10       	push   0x105434a4
10078925:	e8 56 1e 00 00       	call   0x1007a780
1007892a:	8b 0d 00 26 1b 10    	mov    ecx,DWORD PTR ds:0x101b2600
10078930:	83 c4 04             	add    esp,0x4
10078933:	85 c9                	test   ecx,ecx
10078935:	74 6f                	je     0x100789a6
10078937:	8b 81 88 14 00 00    	mov    eax,DWORD PTR [ecx+0x1488]
1007893d:	85 c0                	test   eax,eax
1007893f:	74 65                	je     0x100789a6
10078941:	80 b8 bc 00 00 00 00 	cmp    BYTE PTR [eax+0xbc],0x0
10078948:	74 5c                	je     0x100789a6
1007894a:	80 b8 bd 00 00 00 00 	cmp    BYTE PTR [eax+0xbd],0x0
10078951:	75 53                	jne    0x100789a6
10078953:	c6 05 b8 27 1b 10 00 	mov    BYTE PTR ds:0x101b27b8,0x0
1007895a:	8b 81 88 14 00 00    	mov    eax,DWORD PTR [ecx+0x1488]
10078960:	68 ff 00 00 00       	push   0xff
10078965:	68 ff 00 00 00       	push   0xff
1007896a:	68 ff 00 00 00       	push   0xff
1007896f:	c6 80 be 00 00 00 01 	mov    BYTE PTR [eax+0xbe],0x1
10078976:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
1007897b:	68 ff 00 00 00       	push   0xff
10078980:	8b 80 88 14 00 00    	mov    eax,DWORD PTR [eax+0x1488]
10078986:	c6 80 cc 00 00 00 00 	mov    BYTE PTR [eax+0xcc],0x0
1007898d:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
10078992:	8b 80 88 14 00 00    	mov    eax,DWORD PTR [eax+0x1488]
10078998:	8b 88 b4 02 00 00    	mov    ecx,DWORD PTR [eax+0x2b4]
1007899e:	8b 01                	mov    eax,DWORD PTR [ecx]
100789a0:	ff 90 20 01 00 00    	call   DWORD PTR [eax+0x120]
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
