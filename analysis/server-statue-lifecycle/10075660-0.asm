
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10075660 <.text+0x74660>:
10075660:	55                   	push   ebp
10075661:	8b ec                	mov    ebp,esp
10075663:	83 ec 18             	sub    esp,0x18
10075666:	56                   	push   esi
10075667:	8b f1                	mov    esi,ecx
10075669:	8b 06                	mov    eax,DWORD PTR [esi]
1007566b:	ff 50 30             	call   DWORD PTR [eax+0x30]
1007566e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075671:	68 1c aa 1b 10       	push   0x101baa1c
10075676:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007567c:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10075682:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075685:	83 c0 08             	add    eax,0x8
10075688:	50                   	push   eax
10075689:	56                   	push   esi
1007568a:	e8 51 49 0a 00       	call   0x10119fe0
1007568f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075692:	c7 45 f4 00 00 80 41 	mov    DWORD PTR [ebp-0xc],0x41800000
10075699:	c7 45 f8 00 00 80 41 	mov    DWORD PTR [ebp-0x8],0x41800000
100756a0:	c7 45 fc 00 00 30 42 	mov    DWORD PTR [ebp-0x4],0x42300000
100756a7:	c7 80 08 01 00 00 0d 	mov    DWORD PTR [eax+0x108],0xd
100756ae:	00 00 00 
100756b1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100756b4:	c7 45 e8 00 00 80 c1 	mov    DWORD PTR [ebp-0x18],0xc1800000
100756bb:	c7 45 ec 00 00 80 c1 	mov    DWORD PTR [ebp-0x14],0xc1800000
100756c2:	c7 45 f0 00 00 30 c2 	mov    DWORD PTR [ebp-0x10],0xc2300000
100756c9:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
100756d0:	00 00 00 
100756d3:	8d 45 f4             	lea    eax,[ebp-0xc]
100756d6:	50                   	push   eax
100756d7:	8d 45 e8             	lea    eax,[ebp-0x18]
100756da:	50                   	push   eax
100756db:	ff 76 04             	push   DWORD PTR [esi+0x4]
100756de:	e8 4d 49 0a 00       	call   0x1011a030
100756e3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100756e6:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100756eb:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
100756f2:	10 
100756f3:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
100756f8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100756fb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10075701:	ff 15 b0 2f 22 10    	call   DWORD PTR ds:0x10222fb0
10075707:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
1007570d:	83 c4 20             	add    esp,0x20
10075710:	83 f8 04             	cmp    eax,0x4
10075713:	77 5d                	ja     0x10075772
10075715:	ff 24 85 78 57 07 10 	jmp    DWORD PTR [eax*4+0x10075778]
1007571c:	68 08 a9 1b 10       	push   0x101ba908
10075721:	eb 1a                	jmp    0x1007573d
10075723:	68 30 a9 1b 10       	push   0x101ba930
10075728:	eb 13                	jmp    0x1007573d
1007572a:	68 40 a9 1b 10       	push   0x101ba940
1007572f:	eb 0c                	jmp    0x1007573d
10075731:	68 50 a9 1b 10       	push   0x101ba950
10075736:	eb 05                	jmp    0x1007573d
10075738:	68 60 a9 1b 10       	push   0x101ba960
1007573d:	8b ce                	mov    ecx,esi
1007573f:	e8 6c fc ff ff       	call   0x100753b0
10075744:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075747:	6a 64                	push   0x64
10075749:	6a 00                	push   0x0
1007574b:	83 ec 08             	sub    esp,0x8
1007574e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10075755:	3f 
10075756:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007575d:	68 10 a9 1b 10       	push   0x101ba910
10075762:	6a 04                	push   0x4
10075764:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007576a:	e8 81 72 08 00       	call   0x100fc9f0
1007576f:	83 c4 1c             	add    esp,0x1c
10075772:	5e                   	pop    esi
10075773:	8b e5                	mov    esp,ebp
10075775:	5d                   	pop    ebp
10075776:	c3                   	ret
