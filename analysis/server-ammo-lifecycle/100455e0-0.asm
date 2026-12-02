
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100455e0 <.text+0x445e0>:
100455e0:	55                   	push   ebp
100455e1:	8b ec                	mov    ebp,esp
100455e3:	56                   	push   esi
100455e4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100455e7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100455ea:	85 f6                	test   esi,esi
100455ec:	75 13                	jne    0x10045601
100455ee:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100455f4:	85 c0                	test   eax,eax
100455f6:	74 06                	je     0x100455fe
100455f8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100455fe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10045601:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10045607:	85 c9                	test   ecx,ecx
10045609:	74 07                	je     0x10045612
1004560b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1004560e:	85 c0                	test   eax,eax
10045610:	75 27                	jne    0x10045639
10045612:	68 e0 00 00 00       	push   0xe0
10045617:	51                   	push   ecx
10045618:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1004561e:	83 c4 08             	add    esp,0x8
10045621:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10045624:	85 c0                	test   eax,eax
10045626:	74 0c                	je     0x10045634
10045628:	c7 00 d8 08 1b 10    	mov    DWORD PTR [eax],0x101b08d8
1004562e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10045631:	5e                   	pop    esi
10045632:	5d                   	pop    ebp
10045633:	c3                   	ret
10045634:	33 c0                	xor    eax,eax
10045636:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10045639:	5e                   	pop    esi
1004563a:	5d                   	pop    ebp
1004563b:	c3                   	ret
