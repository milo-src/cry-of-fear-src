
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100717b0 <.text+0x707b0>:
100717b0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100717b5:	ba f0 99 1b 10       	mov    edx,0x101b99f0
100717ba:	56                   	push   esi
100717bb:	8b f1                	mov    esi,ecx
100717bd:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
100717c3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100717c6:	89 10                	mov    DWORD PTR [eax],edx
100717c8:	8b 06                	mov    eax,DWORD PTR [esi]
100717ca:	ff 50 30             	call   DWORD PTR [eax+0x30]
100717cd:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
100717d3:	c7 86 68 01 00 00 12 	mov    DWORD PTR [esi+0x168],0x12
100717da:	00 00 00 
100717dd:	85 c9                	test   ecx,ecx
100717df:	74 10                	je     0x100717f1
100717e1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100717e6:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100717ec:	03 c1                	add    eax,ecx
100717ee:	50                   	push   eax
100717ef:	eb 05                	jmp    0x100717f6
100717f1:	68 04 9a 1b 10       	push   0x101b9a04
100717f6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100717f9:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100717ff:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10071805:	83 c4 08             	add    esp,0x8
10071808:	c7 86 e4 01 00 00 ff 	mov    DWORD PTR [esi+0x1e4],0xffffffff
1007180f:	ff ff ff 
10071812:	8b ce                	mov    ecx,esi
10071814:	e8 37 b9 0a 00       	call   0x1011d150
10071819:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
10071820:	75 26                	jne    0x10071848
10071822:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
10071826:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
1007182d:	00 00 00 
10071830:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10071835:	b9 34 9a 1b 10       	mov    ecx,0x101b9a34
1007183a:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10071840:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
10071846:	74 e8                	je     0x10071830
10071848:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
1007184e:	85 c0                	test   eax,eax
10071850:	74 06                	je     0x10071858
10071852:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
10071858:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007185b:	b9 04 9a 1b 10       	mov    ecx,0x101b9a04
10071860:	c7 80 60 01 00 00 63 	mov    DWORD PTR [eax+0x160],0x63
10071867:	00 00 00 
1007186a:	c7 86 58 01 00 00 05 	mov    DWORD PTR [esi+0x158],0x5
10071871:	00 00 00 
10071874:	c7 86 5c 01 00 00 9a 	mov    DWORD PTR [esi+0x15c],0x29a
1007187b:	02 00 00 
1007187e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10071883:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10071889:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
1007188f:	5e                   	pop    esi
10071890:	c3                   	ret
