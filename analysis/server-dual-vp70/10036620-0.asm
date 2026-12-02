
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10036620 <.text+0x35620>:
10036620:	55                   	push   ebp
10036621:	8b ec                	mov    ebp,esp
10036623:	83 ec 38             	sub    esp,0x38
10036626:	56                   	push   esi
10036627:	8b f1                	mov    esi,ecx
10036629:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10036630:	0f 85 c1 07 00 00    	jne    0x10036df7
10036636:	83 3d d0 19 21 10 00 	cmp    DWORD PTR ds:0x102119d0,0x0
1003663d:	0f 85 b4 07 00 00    	jne    0x10036df7
10036643:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10036649:	8b 50 04             	mov    edx,DWORD PTR [eax+0x4]
1003664c:	8b 8a a8 01 00 00    	mov    ecx,DWORD PTR [edx+0x1a8]
10036652:	f7 c1 00 00 04 00    	test   ecx,0x40000
10036658:	0f 85 99 07 00 00    	jne    0x10036df7
1003665e:	f7 c1 00 02 00 00    	test   ecx,0x200
10036664:	0f 84 8d 07 00 00    	je     0x10036df7
1003666a:	8a 8e fc 01 00 00    	mov    cl,BYTE PTR [esi+0x1fc]
10036670:	84 c9                	test   cl,cl
10036672:	74 4e                	je     0x100366c2
10036674:	83 b8 dc 05 00 00 00 	cmp    DWORD PTR [eax+0x5dc],0x0
1003667b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10036680:	7f 49                	jg     0x100366cb
10036682:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10036686:	0f 2f 05 ac 19 21 10 	comiss xmm0,DWORD PTR ds:0x102119ac
1003668d:	0f 86 64 07 00 00    	jbe    0x10036df7
10036693:	8b 06                	mov    eax,DWORD PTR [esi]
10036695:	8b ce                	mov    ecx,esi
10036697:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
1003669d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100366a2:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100366a6:	0f 5a c0             	cvtps2pd xmm0,xmm0
100366a9:	f2 0f 58 05 18 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e18
100366b0:	10 
100366b1:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
100366b5:	f3 0f 11 05 ac 19 21 	movss  DWORD PTR ds:0x102119ac,xmm0
100366bc:	10 
100366bd:	5e                   	pop    esi
100366be:	8b e5                	mov    esp,ebp
100366c0:	5d                   	pop    ebp
100366c1:	c3                   	ret
100366c2:	83 b8 e0 05 00 00 00 	cmp    DWORD PTR [eax+0x5e0],0x0
100366c9:	eb b0                	jmp    0x1003667b
100366cb:	83 ba c4 01 00 00 03 	cmp    DWORD PTR [edx+0x1c4],0x3
100366d2:	75 40                	jne    0x10036714
100366d4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100366d8:	0f 2f 86 b0 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1b0]
100366df:	0f 86 12 07 00 00    	jbe    0x10036df7
100366e5:	8b 06                	mov    eax,DWORD PTR [esi]
100366e7:	8b ce                	mov    ecx,esi
100366e9:	ff 90 90 01 00 00    	call   DWORD PTR [eax+0x190]
100366ef:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100366f4:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
100366f8:	0f 5a c0             	cvtps2pd xmm0,xmm0
100366fb:	f2 0f 58 05 68 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e68
10036702:	10 
10036703:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10036707:	f3 0f 11 86 b0 01 00 	movss  DWORD PTR [esi+0x1b0],xmm0
1003670e:	00 
1003670f:	5e                   	pop    esi
10036710:	8b e5                	mov    esp,ebp
10036712:	5d                   	pop    ebp
10036713:	c3                   	ret
10036714:	f3 0f 10 05 70 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab670
1003671b:	10 
1003671c:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
10036721:	f3 0f 10 78 2c       	movss  xmm7,DWORD PTR [eax+0x2c]
10036726:	f3 0f 10 58 34       	movss  xmm3,DWORD PTR [eax+0x34]
1003672b:	f3 0f 10 50 3c       	movss  xmm2,DWORD PTR [eax+0x3c]
10036730:	f3 0f 10 70 40       	movss  xmm6,DWORD PTR [eax+0x40]
10036735:	f3 0f 10 68 44       	movss  xmm5,DWORD PTR [eax+0x44]
1003673a:	f3 0f 10 60 48       	movss  xmm4,DWORD PTR [eax+0x48]
1003673f:	f3 0f 59 c8          	mulss  xmm1,xmm0
10036743:	f3 0f 59 f8          	mulss  xmm7,xmm0
10036747:	84 c9                	test   cl,cl
10036749:	0f 84 25 01 00 00    	je     0x10036874
1003674f:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
10036754:	f3 0f 10 48 30       	movss  xmm1,DWORD PTR [eax+0x30]
10036759:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003675d:	6a 01                	push   0x1
1003675f:	f3 0f 10 05 28 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f28
10036766:	10 
10036767:	f3 0f 59 d8          	mulss  xmm3,xmm0
1003676b:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
10036770:	f3 0f 10 48 38       	movss  xmm1,DWORD PTR [eax+0x38]
10036775:	f3 0f 59 c8          	mulss  xmm1,xmm0
10036779:	f3 0f 59 d0          	mulss  xmm2,xmm0
1003677d:	f3 0f 10 05 74 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab674
10036784:	10 
10036785:	f3 0f 59 e8          	mulss  xmm5,xmm0
10036789:	f3 0f 59 e0          	mulss  xmm4,xmm0
1003678d:	f3 0f 59 f0          	mulss  xmm6,xmm0
10036791:	f3 0f 58 e9          	addss  xmm5,xmm1
10036795:	f3 0f 10 05 ec 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1eec
1003679c:	10 
1003679d:	f3 0f 58 e2          	addss  xmm4,xmm2
100367a1:	ff b6 1c 02 00 00    	push   DWORD PTR [esi+0x21c]
100367a7:	f3 0f 58 f3          	addss  xmm6,xmm3
100367ab:	f3 0f 58 ef          	addss  xmm5,xmm7
100367af:	51                   	push   ecx
100367b0:	f3 0f 58 65 f8       	addss  xmm4,DWORD PTR [ebp-0x8]
100367b5:	f3 0f 58 75 fc       	addss  xmm6,DWORD PTR [ebp-0x4]
100367ba:	f3 0f 11 6d d8       	movss  DWORD PTR [ebp-0x28],xmm5
100367bf:	f3 0f 11 65 dc       	movss  DWORD PTR [ebp-0x24],xmm4
100367c4:	f3 0f 11 75 d4       	movss  DWORD PTR [ebp-0x2c],xmm6
100367c9:	f3 0f 10 48 40       	movss  xmm1,DWORD PTR [eax+0x40]
100367ce:	f3 0f 10 70 44       	movss  xmm6,DWORD PTR [eax+0x44]
100367d3:	f3 0f 10 78 48       	movss  xmm7,DWORD PTR [eax+0x48]
100367d8:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
100367dd:	f3 0f 10 50 30       	movss  xmm2,DWORD PTR [eax+0x30]
100367e2:	f3 0f 59 c8          	mulss  xmm1,xmm0
100367e6:	f3 0f 59 f0          	mulss  xmm6,xmm0
100367ea:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
100367ef:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
100367f4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100367f7:	f3 0f 59 f8          	mulss  xmm7,xmm0
100367fb:	f3 0f 10 05 14 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f14
10036802:	10 
10036803:	f3 0f 10 a8 78 01 00 	movss  xmm5,DWORD PTR [eax+0x178]
1003680a:	00 
1003680b:	f3 0f 10 a0 7c 01 00 	movss  xmm4,DWORD PTR [eax+0x17c]
10036812:	00 
10036813:	f3 0f 58 68 08       	addss  xmm5,DWORD PTR [eax+0x8]
10036818:	f3 0f 58 60 0c       	addss  xmm4,DWORD PTR [eax+0xc]
1003681d:	f3 0f 59 d8          	mulss  xmm3,xmm0
10036821:	f3 0f 59 c8          	mulss  xmm1,xmm0
10036825:	f3 0f 59 d0          	mulss  xmm2,xmm0
10036829:	f3 0f 58 eb          	addss  xmm5,xmm3
1003682d:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
10036834:	00 
10036835:	f3 0f 58 e1          	addss  xmm4,xmm1
10036839:	f3 0f 58 40 10       	addss  xmm0,DWORD PTR [eax+0x10]
1003683e:	f3 0f 5c 6d f8       	subss  xmm5,DWORD PTR [ebp-0x8]
10036843:	f3 0f 5c e6          	subss  xmm4,xmm6
10036847:	f3 0f 58 c2          	addss  xmm0,xmm2
1003684b:	f3 0f 11 6d c8       	movss  DWORD PTR [ebp-0x38],xmm5
10036850:	f3 0f 11 65 cc       	movss  DWORD PTR [ebp-0x34],xmm4
10036855:	f3 0f 5c c7          	subss  xmm0,xmm7
10036859:	f3 0f 11 45 d0       	movss  DWORD PTR [ebp-0x30],xmm0
1003685e:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
10036863:	8d 45 d4             	lea    eax,[ebp-0x2c]
10036866:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1003686b:	50                   	push   eax
1003686c:	8d 45 c8             	lea    eax,[ebp-0x38]
1003686f:	e9 20 01 00 00       	jmp    0x10036994
10036874:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
10036879:	f3 0f 10 48 30       	movss  xmm1,DWORD PTR [eax+0x30]
1003687e:	f3 0f 59 c8          	mulss  xmm1,xmm0
10036882:	6a 01                	push   0x1
10036884:	f3 0f 10 05 28 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f28
1003688b:	10 
1003688c:	f3 0f 59 d8          	mulss  xmm3,xmm0
10036890:	f3 0f 59 d0          	mulss  xmm2,xmm0
10036894:	f3 0f 11 4d fc       	movss  DWORD PTR [ebp-0x4],xmm1
10036899:	f3 0f 10 48 38       	movss  xmm1,DWORD PTR [eax+0x38]
1003689e:	f3 0f 59 c8          	mulss  xmm1,xmm0
100368a2:	f3 0f 10 05 74 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab674
100368a9:	10 
100368aa:	f3 0f 59 e8          	mulss  xmm5,xmm0
100368ae:	f3 0f 59 e0          	mulss  xmm4,xmm0
100368b2:	f3 0f 59 f0          	mulss  xmm6,xmm0
100368b6:	f3 0f 58 e9          	addss  xmm5,xmm1
100368ba:	f3 0f 10 05 ec 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1eec
100368c1:	10 
100368c2:	f3 0f 58 e2          	addss  xmm4,xmm2
100368c6:	ff b6 1c 02 00 00    	push   DWORD PTR [esi+0x21c]
100368cc:	f3 0f 58 f3          	addss  xmm6,xmm3
100368d0:	f3 0f 58 ef          	addss  xmm5,xmm7
100368d4:	51                   	push   ecx
100368d5:	f3 0f 58 65 fc       	addss  xmm4,DWORD PTR [ebp-0x4]
100368da:	f3 0f 58 75 f8       	addss  xmm6,DWORD PTR [ebp-0x8]
100368df:	f3 0f 11 6d cc       	movss  DWORD PTR [ebp-0x34],xmm5
100368e4:	f3 0f 11 65 d0       	movss  DWORD PTR [ebp-0x30],xmm4
100368e9:	f3 0f 11 75 c8       	movss  DWORD PTR [ebp-0x38],xmm6
100368ee:	f3 0f 10 48 40       	movss  xmm1,DWORD PTR [eax+0x40]
100368f3:	f3 0f 10 70 44       	movss  xmm6,DWORD PTR [eax+0x44]
100368f8:	f3 0f 10 78 48       	movss  xmm7,DWORD PTR [eax+0x48]
100368fd:	f3 0f 10 58 28       	movss  xmm3,DWORD PTR [eax+0x28]
10036902:	f3 0f 10 50 30       	movss  xmm2,DWORD PTR [eax+0x30]
10036907:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003690b:	f3 0f 59 f0          	mulss  xmm6,xmm0
1003690f:	f3 0f 11 4d f8       	movss  DWORD PTR [ebp-0x8],xmm1
10036914:	f3 0f 10 48 2c       	movss  xmm1,DWORD PTR [eax+0x2c]
10036919:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003691c:	f3 0f 59 f8          	mulss  xmm7,xmm0
10036920:	f3 0f 10 05 14 1f 1a 	movss  xmm0,DWORD PTR ds:0x101a1f14
10036927:	10 
10036928:	f3 0f 10 a8 78 01 00 	movss  xmm5,DWORD PTR [eax+0x178]
1003692f:	00 
10036930:	f3 0f 10 a0 7c 01 00 	movss  xmm4,DWORD PTR [eax+0x17c]
10036937:	00 
10036938:	f3 0f 58 68 08       	addss  xmm5,DWORD PTR [eax+0x8]
1003693d:	f3 0f 58 60 0c       	addss  xmm4,DWORD PTR [eax+0xc]
10036942:	f3 0f 59 d8          	mulss  xmm3,xmm0
10036946:	f3 0f 59 c8          	mulss  xmm1,xmm0
1003694a:	f3 0f 59 d0          	mulss  xmm2,xmm0
1003694e:	f3 0f 58 eb          	addss  xmm5,xmm3
10036952:	f3 0f 10 80 80 01 00 	movss  xmm0,DWORD PTR [eax+0x180]
10036959:	00 
1003695a:	f3 0f 58 e1          	addss  xmm4,xmm1
1003695e:	f3 0f 58 40 10       	addss  xmm0,DWORD PTR [eax+0x10]
10036963:	f3 0f 58 6d f8       	addss  xmm5,DWORD PTR [ebp-0x8]
10036968:	f3 0f 58 e6          	addss  xmm4,xmm6
1003696c:	f3 0f 58 c2          	addss  xmm0,xmm2
10036970:	f3 0f 11 6d d4       	movss  DWORD PTR [ebp-0x2c],xmm5
10036975:	f3 0f 11 65 d8       	movss  DWORD PTR [ebp-0x28],xmm4
1003697a:	f3 0f 58 c7          	addss  xmm0,xmm7
1003697e:	f3 0f 11 45 dc       	movss  DWORD PTR [ebp-0x24],xmm0
10036983:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
10036988:	8d 45 c8             	lea    eax,[ebp-0x38]
1003698b:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10036990:	50                   	push   eax
10036991:	8d 45 d4             	lea    eax,[ebp-0x2c]
10036994:	50                   	push   eax
10036995:	e8 d6 65 0e 00       	call   0x1011cf70
1003699a:	83 c4 14             	add    esp,0x14
1003699d:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
100369a4:	75 72                	jne    0x10036a18
100369a6:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100369ac:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100369af:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100369b5:	6a 00                	push   0x0
100369b7:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
100369bd:	6a 01                	push   0x1
100369bf:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100369c5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100369c8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100369ce:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100369d4:	50                   	push   eax
100369d5:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100369db:	68 e4 b5 1a 10       	push   0x101ab5e4
100369e0:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100369e6:	6a 01                	push   0x1
100369e8:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100369ee:	83 c4 20             	add    esp,0x20
100369f1:	8b ce                	mov    ecx,esi
100369f3:	6a 00                	push   0x0
100369f5:	ff b6 00 02 00 00    	push   DWORD PTR [esi+0x200]
100369fb:	e8 00 b5 ff ff       	call   0x10031f00
10036a00:	50                   	push   eax
10036a01:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10036a07:	6a 00                	push   0x0
10036a09:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10036a0f:	83 c4 08             	add    esp,0x8
10036a12:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10036a18:	6a 02                	push   0x2
10036a1a:	6a 00                	push   0x0
10036a1c:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10036a22:	83 c4 08             	add    esp,0x8
10036a25:	83 e8 00             	sub    eax,0x0
10036a28:	74 33                	je     0x10036a5d
10036a2a:	83 e8 01             	sub    eax,0x1
10036a2d:	74 12                	je     0x10036a41
10036a2f:	83 e8 01             	sub    eax,0x1
10036a32:	75 4e                	jne    0x10036a82
10036a34:	83 ec 0c             	sub    esp,0xc
10036a37:	c7 44 24 08 00 00 80 	mov    DWORD PTR [esp+0x8],0xbf800000
10036a3e:	bf 
10036a3f:	eb 27                	jmp    0x10036a68
10036a41:	83 ec 0c             	sub    esp,0xc
10036a44:	c7 44 24 08 00 00 80 	mov    DWORD PTR [esp+0x8],0x3f800000
10036a4b:	3f 
10036a4c:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10036a53:	3f 
10036a54:	c7 04 24 00 00 80 bf 	mov    DWORD PTR [esp],0xbf800000
10036a5b:	eb 1a                	jmp    0x10036a77
10036a5d:	83 ec 0c             	sub    esp,0xc
10036a60:	c7 44 24 08 00 00 80 	mov    DWORD PTR [esp+0x8],0x3f800000
10036a67:	3f 
10036a68:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10036a6f:	3f 
10036a70:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10036a77:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10036a7d:	e8 2e 27 0c 00       	call   0x100f91b0
10036a82:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10036a88:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10036a8b:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x4000
10036a92:	40 00 00 
10036a95:	74 15                	je     0x10036aac
10036a97:	f3 0f 10 05 cc 1d 1a 	movss  xmm0,DWORD PTR ds:0x101a1dcc
10036a9e:	10 
10036a9f:	f3 0f 10 0d 80 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1380
10036aa6:	10 
10036aa7:	0f 28 d0             	movaps xmm2,xmm0
10036aaa:	eb 18                	jmp    0x10036ac4
10036aac:	f3 0f 10 0d 24 97 1a 	movss  xmm1,DWORD PTR ds:0x101a9724
10036ab3:	10 
10036ab4:	f3 0f 10 05 74 e0 1a 	movss  xmm0,DWORD PTR ds:0x101ae074
10036abb:	10 
10036abc:	f3 0f 10 15 6c e0 1a 	movss  xmm2,DWORD PTR ds:0x101ae06c
10036ac3:	10 
10036ac4:	83 ec 10             	sub    esp,0x10
10036ac7:	83 c0 08             	add    eax,0x8
10036aca:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
10036ad1:	40 
10036ad2:	f3 0f 11 54 24 08    	movss  DWORD PTR [esp+0x8],xmm2
10036ad8:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
10036ade:	f3 0f 11 0c 24       	movss  DWORD PTR [esp],xmm1
10036ae3:	50                   	push   eax
10036ae4:	e8 f7 32 0e 00       	call   0x10119de0
10036ae9:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10036aef:	83 c4 14             	add    esp,0x14
10036af2:	6a 05                	push   0x5
10036af4:	e8 57 bf 0b 00       	call   0x100f2a50
10036af9:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10036aff:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10036b02:	83 88 18 01 00 00 02 	or     DWORD PTR [eax+0x118],0x2
10036b09:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10036b0f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10036b12:	f3 0f 10 50 68       	movss  xmm2,DWORD PTR [eax+0x68]
10036b17:	f3 0f 10 48 6c       	movss  xmm1,DWORD PTR [eax+0x6c]
10036b1c:	f3 0f 10 40 70       	movss  xmm0,DWORD PTR [eax+0x70]
10036b21:	f3 0f 58 50 74       	addss  xmm2,DWORD PTR [eax+0x74]
10036b26:	f3 0f 58 48 78       	addss  xmm1,DWORD PTR [eax+0x78]
10036b2b:	f3 0f 58 40 7c       	addss  xmm0,DWORD PTR [eax+0x7c]
10036b30:	8d 45 c8             	lea    eax,[ebp-0x38]
10036b33:	50                   	push   eax
10036b34:	f3 0f 11 55 c8       	movss  DWORD PTR [ebp-0x38],xmm2
10036b39:	f3 0f 11 4d cc       	movss  DWORD PTR [ebp-0x34],xmm1
10036b3e:	f3 0f 11 45 d0       	movss  DWORD PTR [ebp-0x30],xmm0
10036b43:	e8 d8 27 0e 00       	call   0x10119320
10036b48:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10036b4e:	8d 55 e0             	lea    edx,[ebp-0x20]
10036b51:	83 c4 04             	add    esp,0x4
10036b54:	8b 01                	mov    eax,DWORD PTR [ecx]
10036b56:	52                   	push   edx
10036b57:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
10036b5d:	51                   	push   ecx
10036b5e:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10036b64:	8d 45 ec             	lea    eax,[ebp-0x14]
10036b67:	c7 04 24 d4 d0 31 3e 	mov    DWORD PTR [esp],0x3e31d0d4
10036b6e:	50                   	push   eax
10036b6f:	e8 2c 93 0a 00       	call   0x100dfea0
10036b74:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
10036b7b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10036b81:	c7 86 9c 01 00 00 00 	mov    DWORD PTR [esi+0x19c],0x40000000
10036b88:	00 00 40 
10036b8b:	8b 88 88 22 00 00    	mov    ecx,DWORD PTR [eax+0x2288]
10036b91:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10036b94:	51                   	push   ecx
10036b95:	50                   	push   eax
10036b96:	8b 86 8c 01 00 00    	mov    eax,DWORD PTR [esi+0x18c]
10036b9c:	74 08                	je     0x10036ba6
10036b9e:	ff b6 10 02 00 00    	push   DWORD PTR [esi+0x210]
10036ba4:	eb 06                	jmp    0x10036bac
10036ba6:	ff b6 18 02 00 00    	push   DWORD PTR [esi+0x218]
10036bac:	6a 02                	push   0x2
10036bae:	6a 03                	push   0x3
10036bb0:	83 ec 10             	sub    esp,0x10
10036bb3:	8b cc                	mov    ecx,esp
10036bb5:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x46000000
10036bbc:	46 
10036bbd:	83 ec 0c             	sub    esp,0xc
10036bc0:	89 01                	mov    DWORD PTR [ecx],eax
10036bc2:	8b 86 90 01 00 00    	mov    eax,DWORD PTR [esi+0x190]
10036bc8:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10036bcb:	8b 86 94 01 00 00    	mov    eax,DWORD PTR [esi+0x194]
10036bd1:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10036bd4:	8b c4                	mov    eax,esp
10036bd6:	f3 0f 10 45 ec       	movss  xmm0,DWORD PTR [ebp-0x14]
10036bdb:	83 ec 0c             	sub    esp,0xc
10036bde:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10036be2:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
10036be7:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10036bec:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
10036bf1:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10036bf6:	8b c4                	mov    eax,esp
10036bf8:	f3 0f 10 45 e0       	movss  xmm0,DWORD PTR [ebp-0x20]
10036bfd:	6a 01                	push   0x1
10036bff:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10036c03:	f3 0f 10 45 e4       	movss  xmm0,DWORD PTR [ebp-0x1c]
10036c08:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10036c0d:	f3 0f 10 45 e8       	movss  xmm0,DWORD PTR [ebp-0x18]
10036c12:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
10036c17:	8d 45 c8             	lea    eax,[ebp-0x38]
10036c1a:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10036c20:	50                   	push   eax
10036c21:	e8 7a 20 05 00       	call   0x10088ca0
10036c26:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
10036c2d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10036c32:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10036c36:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
10036c3d:	10 
10036c3e:	74 0a                	je     0x10036c4a
10036c40:	f3 0f 11 05 b0 19 21 	movss  DWORD PTR ds:0x102119b0,xmm0
10036c47:	10 
10036c48:	eb 08                	jmp    0x10036c52
10036c4a:	f3 0f 11 86 d8 01 00 	movss  DWORD PTR [esi+0x1d8],xmm0
10036c51:	00 
10036c52:	51                   	push   ecx
10036c53:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10036c59:	c7 04 24 00 00 40 40 	mov    DWORD PTR [esp],0x40400000
10036c60:	e8 9b 24 0c 00       	call   0x100f9100
10036c65:	6a 0a                	push   0xa
10036c67:	6a 00                	push   0x0
10036c69:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10036c6f:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10036c75:	83 c4 08             	add    esp,0x8
10036c78:	8b 01                	mov    eax,DWORD PTR [ecx]
10036c7a:	6a 01                	push   0x1
10036c7c:	51                   	push   ecx
10036c7d:	83 ec 0c             	sub    esp,0xc
10036c80:	54                   	push   esp
10036c81:	ff 90 04 01 00 00    	call   DWORD PTR [eax+0x104]
10036c87:	6a 01                	push   0x1
10036c89:	6a 00                	push   0x0
10036c8b:	68 d4 de 1a 10       	push   0x101aded4
10036c90:	e8 ab fd 0d 00       	call   0x10116a40
10036c95:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10036c9b:	83 c4 20             	add    esp,0x20
10036c9e:	c7 80 98 22 00 00 01 	mov    DWORD PTR [eax+0x2298],0x1
10036ca5:	00 00 00 
10036ca8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10036cad:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10036cb1:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10036cb7:	0f 5a c0             	cvtps2pd xmm0,xmm0
10036cba:	f2 0f 58 05 10 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e10
10036cc1:	10 
10036cc2:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10036cc6:	f3 0f 11 80 a0 22 00 	movss  DWORD PTR [eax+0x22a0],xmm0
10036ccd:	00 
10036cce:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
10036cd5:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10036cdb:	8a 88 ea 21 00 00    	mov    cl,BYTE PTR [eax+0x21ea]
10036ce1:	74 26                	je     0x10036d09
10036ce3:	84 c9                	test   cl,cl
10036ce5:	75 06                	jne    0x10036ced
10036ce7:	ff 88 dc 05 00 00    	dec    DWORD PTR [eax+0x5dc]
10036ced:	ff b6 04 02 00 00    	push   DWORD PTR [esi+0x204]
10036cf3:	8b ce                	mov    ecx,esi
10036cf5:	e8 d6 b0 ff ff       	call   0x10031dd0
10036cfa:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10036cff:	d8 00                	fadd   DWORD PTR [eax]
10036d01:	d9 9e cc 01 00 00    	fstp   DWORD PTR [esi+0x1cc]
10036d07:	eb 24                	jmp    0x10036d2d
10036d09:	84 c9                	test   cl,cl
10036d0b:	75 06                	jne    0x10036d13
10036d0d:	ff 88 e0 05 00 00    	dec    DWORD PTR [eax+0x5e0]
10036d13:	ff b6 00 02 00 00    	push   DWORD PTR [esi+0x200]
10036d19:	8b ce                	mov    ecx,esi
10036d1b:	e8 b0 b0 ff ff       	call   0x10031dd0
10036d20:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10036d25:	d8 00                	fadd   DWORD PTR [eax]
10036d27:	d9 9e d0 01 00 00    	fstp   DWORD PTR [esi+0x1d0]
10036d2d:	8b ce                	mov    ecx,esi
10036d2f:	e8 0c f8 ff ff       	call   0x10036540
10036d34:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
10036d3b:	74 14                	je     0x10036d51
10036d3d:	6a 04                	push   0x4
10036d3f:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10036d45:	b9 c0 18 21 10       	mov    ecx,0x102118c0
10036d4a:	e8 c1 21 00 00       	call   0x10038f10
10036d4f:	eb 10                	jmp    0x10036d61
10036d51:	8b 06                	mov    eax,DWORD PTR [esi]
10036d53:	8b ce                	mov    ecx,esi
10036d55:	6a 00                	push   0x0
10036d57:	6a 01                	push   0x1
10036d59:	6a 04                	push   0x4
10036d5b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10036d61:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
10036d68:	74 30                	je     0x10036d9a
10036d6a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10036d70:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10036d73:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10036d79:	6a 00                	push   0x0
10036d7b:	ff 35 14 66 22 10    	push   DWORD PTR ds:0x10226614
10036d81:	6a 01                	push   0x1
10036d83:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10036d89:	6a 00                	push   0x0
10036d8b:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10036d91:	83 c4 14             	add    esp,0x14
10036d94:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10036d9a:	ff 86 f8 01 00 00    	inc    DWORD PTR [esi+0x1f8]
10036da0:	83 be f8 01 00 00 03 	cmp    DWORD PTR [esi+0x1f8],0x3
10036da7:	7d 4e                	jge    0x10036df7
10036da9:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
10036db0:	75 1b                	jne    0x10036dcd
10036db2:	8b 06                	mov    eax,DWORD PTR [esi]
10036db4:	51                   	push   ecx
10036db5:	8b ce                	mov    ecx,esi
10036db7:	c7 04 24 1b 2f dd 3c 	mov    DWORD PTR [esp],0x3cdd2f1b
10036dbe:	ff 50 08             	call   DWORD PTR [eax+0x8]
10036dc1:	c7 46 78 20 66 03 10 	mov    DWORD PTR [esi+0x78],0x10036620
10036dc8:	5e                   	pop    esi
10036dc9:	8b e5                	mov    esp,ebp
10036dcb:	5d                   	pop    ebp
10036dcc:	c3                   	ret
10036dcd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10036dd2:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10036dd6:	0f 5a c0             	cvtps2pd xmm0,xmm0
10036dd9:	c7 05 d8 19 21 10 0b 	mov    DWORD PTR ds:0x102119d8,0xb
10036de0:	00 00 00 
10036de3:	f2 0f 58 05 88 e0 1a 	addsd  xmm0,QWORD PTR ds:0x101ae088
10036dea:	10 
10036deb:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10036def:	f3 0f 11 05 dc 19 21 	movss  DWORD PTR ds:0x102119dc,xmm0
10036df6:	10 
10036df7:	5e                   	pop    esi
10036df8:	8b e5                	mov    esp,ebp
10036dfa:	5d                   	pop    ebp
10036dfb:	c3                   	ret
