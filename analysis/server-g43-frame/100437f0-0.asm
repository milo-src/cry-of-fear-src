
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100437f0 <.text+0x427f0>:
100437f0:	55                   	push   ebp
100437f1:	8b ec                	mov    ebp,esp
100437f3:	51                   	push   ecx
100437f4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100437f9:	56                   	push   esi
100437fa:	8b f1                	mov    esi,ecx
100437fc:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10043802:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
10043808:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1004380e:	50                   	push   eax
1004380f:	68 48 ec 1a 10       	push   0x101aec48
10043814:	e8 57 c7 09 00       	call   0x100dff70
10043819:	8d 50 01             	lea    edx,[eax+0x1]
1004381c:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
10043820:	8a 08                	mov    cl,BYTE PTR [eax]
10043822:	40                   	inc    eax
10043823:	84 c9                	test   cl,cl
10043825:	75 f9                	jne    0x10043820
10043827:	2b c2                	sub    eax,edx
10043829:	74 31                	je     0x1004385c
1004382b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10043830:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10043836:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004383c:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
10043842:	50                   	push   eax
10043843:	68 48 ec 1a 10       	push   0x101aec48
10043848:	e8 23 c7 09 00       	call   0x100dff70
1004384d:	50                   	push   eax
1004384e:	e8 99 bd 12 00       	call   0x1016f5ec
10043853:	d9 9e 7c 01 00 00    	fstp   DWORD PTR [esi+0x17c]
10043859:	83 c4 04             	add    esp,0x4
1004385c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10043861:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10043867:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004386d:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
10043873:	50                   	push   eax
10043874:	68 5c ec 1a 10       	push   0x101aec5c
10043879:	e8 f2 c6 09 00       	call   0x100dff70
1004387e:	8d 50 01             	lea    edx,[eax+0x1]
10043881:	8a 08                	mov    cl,BYTE PTR [eax]
10043883:	40                   	inc    eax
10043884:	84 c9                	test   cl,cl
10043886:	75 f9                	jne    0x10043881
10043888:	2b c2                	sub    eax,edx
1004388a:	74 31                	je     0x100438bd
1004388c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10043891:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10043897:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004389d:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
100438a3:	50                   	push   eax
100438a4:	68 5c ec 1a 10       	push   0x101aec5c
100438a9:	e8 c2 c6 09 00       	call   0x100dff70
100438ae:	50                   	push   eax
100438af:	e8 38 bd 12 00       	call   0x1016f5ec
100438b4:	d9 9e 80 01 00 00    	fstp   DWORD PTR [esi+0x180]
100438ba:	83 c4 04             	add    esp,0x4
100438bd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100438c2:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100438c8:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100438ce:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
100438d4:	50                   	push   eax
100438d5:	68 6c ec 1a 10       	push   0x101aec6c
100438da:	e8 91 c6 09 00       	call   0x100dff70
100438df:	8d 50 01             	lea    edx,[eax+0x1]
100438e2:	8a 08                	mov    cl,BYTE PTR [eax]
100438e4:	40                   	inc    eax
100438e5:	84 c9                	test   cl,cl
100438e7:	75 f9                	jne    0x100438e2
100438e9:	2b c2                	sub    eax,edx
100438eb:	74 31                	je     0x1004391e
100438ed:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100438f2:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100438f8:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100438fe:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
10043904:	50                   	push   eax
10043905:	68 6c ec 1a 10       	push   0x101aec6c
1004390a:	e8 61 c6 09 00       	call   0x100dff70
1004390f:	50                   	push   eax
10043910:	e8 d7 bc 12 00       	call   0x1016f5ec
10043915:	d9 9e 84 01 00 00    	fstp   DWORD PTR [esi+0x184]
1004391b:	83 c4 04             	add    esp,0x4
1004391e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10043923:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10043929:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004392f:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
10043935:	50                   	push   eax
10043936:	68 7c ec 1a 10       	push   0x101aec7c
1004393b:	e8 30 c6 09 00       	call   0x100dff70
10043940:	8d 50 01             	lea    edx,[eax+0x1]
10043943:	8a 08                	mov    cl,BYTE PTR [eax]
10043945:	40                   	inc    eax
10043946:	84 c9                	test   cl,cl
10043948:	75 f9                	jne    0x10043943
1004394a:	2b c2                	sub    eax,edx
1004394c:	74 31                	je     0x1004397f
1004394e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10043953:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10043959:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004395f:	03 86 10 01 00 00    	add    eax,DWORD PTR [esi+0x110]
10043965:	50                   	push   eax
10043966:	68 7c ec 1a 10       	push   0x101aec7c
1004396b:	e8 00 c6 09 00       	call   0x100dff70
10043970:	50                   	push   eax
10043971:	e8 e8 7b 12 00       	call   0x1016b55e
10043976:	83 c4 04             	add    esp,0x4
10043979:	89 86 88 01 00 00    	mov    DWORD PTR [esi+0x188],eax
1004397f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10043985:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10043988:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1004398e:	6a 00                	push   0x0
10043990:	ff 35 68 66 22 10    	push   DWORD PTR ds:0x10226668
10043996:	6a 01                	push   0x1
10043998:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1004399e:	83 c4 0c             	add    esp,0xc
100439a1:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100439a8:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100439ae:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100439b5:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100439bb:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100439c2:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100439c8:	6a 00                	push   0x0
100439ca:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100439d0:	6a 00                	push   0x0
100439d2:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100439d8:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100439de:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100439e4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100439e7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100439ed:	6a 00                	push   0x0
100439ef:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
100439f5:	6a 01                	push   0x1
100439f7:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100439fd:	83 c4 18             	add    esp,0x18
10043a00:	c7 04 24 00 00 af 43 	mov    DWORD PTR [esp],0x43af0000
10043a07:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10043a0d:	6a 00                	push   0x0
10043a0f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10043a15:	6a 00                	push   0x0
10043a17:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10043a1d:	83 c4 0c             	add    esp,0xc
10043a20:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10043a26:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10043a2c:	8b ce                	mov    ecx,esi
10043a2e:	6a 00                	push   0x0
10043a30:	6a 01                	push   0x1
10043a32:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10043a35:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x42b40000
10043a3c:	00 b4 42 
10043a3f:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
10043a46:	8b 06                	mov    eax,DWORD PTR [esi]
10043a48:	74 04                	je     0x10043a4e
10043a4a:	6a 10                	push   0x10
10043a4c:	eb 02                	jmp    0x10043a50
10043a4e:	6a 11                	push   0x11
10043a50:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10043a56:	c6 86 78 01 00 00 00 	mov    BYTE PTR [esi+0x178],0x0
10043a5d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10043a62:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10043a66:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10043a6c:	0f 5a c0             	cvtps2pd xmm0,xmm0
10043a6f:	f2 0f 58 05 78 13 1a 	addsd  xmm0,QWORD PTR ds:0x101a1378
10043a76:	10 
10043a77:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10043a7b:	f3 0f 11 86 d4 01 00 	movss  DWORD PTR [esi+0x1d4],xmm0
10043a82:	00 
10043a83:	f3 0f 11 86 d0 01 00 	movss  DWORD PTR [esi+0x1d0],xmm0
10043a8a:	00 
10043a8b:	f3 0f 11 86 cc 01 00 	movss  DWORD PTR [esi+0x1cc],xmm0
10043a92:	00 
10043a93:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10043a96:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10043a9c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10043a9f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10043aa5:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10043aab:	83 c4 04             	add    esp,0x4
10043aae:	50                   	push   eax
10043aaf:	e8 dc b8 fc ff       	call   0x1000f390
10043ab4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10043ab9:	83 c4 08             	add    esp,0x8
10043abc:	d8 00                	fadd   DWORD PTR [eax]
10043abe:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
10043ac4:	5e                   	pop    esi
10043ac5:	8b e5                	mov    esp,ebp
10043ac7:	5d                   	pop    ebp
10043ac8:	c3                   	ret
