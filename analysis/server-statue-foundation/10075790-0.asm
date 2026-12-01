
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10075790 <.text+0x74790>:
10075790:	55                   	push   ebp
10075791:	8b ec                	mov    ebp,esp
10075793:	83 ec 18             	sub    esp,0x18
10075796:	56                   	push   esi
10075797:	8b f1                	mov    esi,ecx
10075799:	8b 06                	mov    eax,DWORD PTR [esi]
1007579b:	ff 50 30             	call   DWORD PTR [eax+0x30]
1007579e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100757a1:	68 ec a9 1b 10       	push   0x101ba9ec
100757a6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100757ac:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100757b2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100757b5:	83 c0 08             	add    eax,0x8
100757b8:	50                   	push   eax
100757b9:	56                   	push   esi
100757ba:	e8 21 48 0a 00       	call   0x10119fe0
100757bf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100757c2:	c7 45 f4 00 00 80 41 	mov    DWORD PTR [ebp-0xc],0x41800000
100757c9:	c7 45 f8 00 00 80 41 	mov    DWORD PTR [ebp-0x8],0x41800000
100757d0:	c7 45 fc 00 00 30 42 	mov    DWORD PTR [ebp-0x4],0x42300000
100757d7:	c7 80 08 01 00 00 0d 	mov    DWORD PTR [eax+0x108],0xd
100757de:	00 00 00 
100757e1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100757e4:	c7 45 e8 00 00 80 c1 	mov    DWORD PTR [ebp-0x18],0xc1800000
100757eb:	c7 45 ec 00 00 80 c1 	mov    DWORD PTR [ebp-0x14],0xc1800000
100757f2:	c7 45 f0 00 00 30 c2 	mov    DWORD PTR [ebp-0x10],0xc2300000
100757f9:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
10075800:	00 00 00 
10075803:	8d 45 f4             	lea    eax,[ebp-0xc]
10075806:	50                   	push   eax
10075807:	8d 45 e8             	lea    eax,[ebp-0x18]
1007580a:	50                   	push   eax
1007580b:	ff 76 04             	push   DWORD PTR [esi+0x4]
1007580e:	e8 1d 48 0a 00       	call   0x1011a030
10075813:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075816:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1007581b:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10075822:	10 
10075823:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
10075828:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007582b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10075831:	ff 15 b0 2f 22 10    	call   DWORD PTR ds:0x10222fb0
10075837:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
1007583d:	83 c4 20             	add    esp,0x20
10075840:	83 f8 04             	cmp    eax,0x4
10075843:	77 5d                	ja     0x100758a2
10075845:	ff 24 85 a8 58 07 10 	jmp    DWORD PTR [eax*4+0x100758a8]
1007584c:	68 08 a9 1b 10       	push   0x101ba908
10075851:	eb 1a                	jmp    0x1007586d
10075853:	68 30 a9 1b 10       	push   0x101ba930
10075858:	eb 13                	jmp    0x1007586d
1007585a:	68 40 a9 1b 10       	push   0x101ba940
1007585f:	eb 0c                	jmp    0x1007586d
10075861:	68 50 a9 1b 10       	push   0x101ba950
10075866:	eb 05                	jmp    0x1007586d
10075868:	68 60 a9 1b 10       	push   0x101ba960
1007586d:	8b ce                	mov    ecx,esi
1007586f:	e8 bc fb ff ff       	call   0x10075430
10075874:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075877:	6a 64                	push   0x64
10075879:	6a 00                	push   0x0
1007587b:	83 ec 08             	sub    esp,0x8
1007587e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10075885:	3f 
10075886:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007588d:	68 10 a9 1b 10       	push   0x101ba910
10075892:	6a 04                	push   0x4
10075894:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007589a:	e8 51 71 08 00       	call   0x100fc9f0
1007589f:	83 c4 1c             	add    esp,0x1c
100758a2:	5e                   	pop    esi
100758a3:	8b e5                	mov    esp,ebp
100758a5:	5d                   	pop    ebp
100758a6:	c3                   	ret
