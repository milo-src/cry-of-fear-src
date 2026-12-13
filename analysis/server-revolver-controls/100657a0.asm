
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100657a0 <.text+0x647a0>:
100657a0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100657a5:	ba 14 72 1b 10       	mov    edx,0x101b7214
100657aa:	56                   	push   esi
100657ab:	8b f1                	mov    esi,ecx
100657ad:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
100657b3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100657b6:	89 10                	mov    DWORD PTR [eax],edx
100657b8:	8b 06                	mov    eax,DWORD PTR [esi]
100657ba:	ff 50 30             	call   DWORD PTR [eax+0x30]
100657bd:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
100657c3:	85 c9                	test   ecx,ecx
100657c5:	74 10                	je     0x100657d7
100657c7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100657cc:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100657d2:	03 c1                	add    eax,ecx
100657d4:	50                   	push   eax
100657d5:	eb 05                	jmp    0x100657dc
100657d7:	68 24 72 1b 10       	push   0x101b7224
100657dc:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100657df:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100657e5:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100657eb:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100657ee:	83 c4 08             	add    esp,0x8
100657f1:	c7 86 68 01 00 00 15 	mov    DWORD PTR [esi+0x168],0x15
100657f8:	00 00 00 
100657fb:	c7 86 58 01 00 00 00 	mov    DWORD PTR [esi+0x158],0x0
10065802:	00 00 00 
10065805:	c7 86 5c 01 00 00 00 	mov    DWORD PTR [esi+0x15c],0x0
1006580c:	00 00 00 
1006580f:	c6 86 3c 01 00 00 01 	mov    BYTE PTR [esi+0x13c],0x1
10065816:	f3 0f 10 81 68 01 00 	movss  xmm0,DWORD PTR [ecx+0x168]
1006581d:	00 
1006581e:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
10065825:	76 06                	jbe    0x1006582d
10065827:	f3 0f 2c c0          	cvttss2si eax,xmm0
1006582b:	eb 1c                	jmp    0x10065849
1006582d:	0f 2e 05 60 1f 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1f60
10065834:	9f                   	lahf
10065835:	f6 c4 44             	test   ah,0x44
10065838:	7a 0a                	jp     0x10065844
1006583a:	c7 86 e4 01 00 00 66 	mov    DWORD PTR [esi+0x1e4],0xfffffd66
10065841:	fd ff ff 
10065844:	b8 05 00 00 00       	mov    eax,0x5
10065849:	89 86 f4 01 00 00    	mov    DWORD PTR [esi+0x1f4],eax
1006584f:	8b 86 e4 01 00 00    	mov    eax,DWORD PTR [esi+0x1e4]
10065855:	c7 86 98 01 00 00 9a 	mov    DWORD PTR [esi+0x198],0x4049999a
1006585c:	99 49 40 
1006585f:	89 81 14 01 00 00    	mov    DWORD PTR [ecx+0x114],eax
10065865:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
1006586c:	c6 86 07 01 00 00 01 	mov    BYTE PTR [esi+0x107],0x1
10065873:	75 23                	jne    0x10065898
10065875:	66 66 66 0f 1f 84 00 	data16 data16 nop WORD PTR [eax+eax*1+0x0]
1006587c:	00 00 00 00 
10065880:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10065885:	b9 4c 72 1b 10       	mov    ecx,0x101b724c
1006588a:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10065890:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
10065896:	74 e8                	je     0x10065880
10065898:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
1006589e:	85 c0                	test   eax,eax
100658a0:	74 06                	je     0x100658a8
100658a2:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
100658a8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100658ab:	b9 24 72 1b 10       	mov    ecx,0x101b7224
100658b0:	c7 80 60 01 00 00 63 	mov    DWORD PTR [eax+0x160],0x63
100658b7:	00 00 00 
100658ba:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100658bf:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100658c5:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
100658cb:	8b ce                	mov    ecx,esi
100658cd:	5e                   	pop    esi
100658ce:	e9 7d 78 0b 00       	jmp    0x1011d150
