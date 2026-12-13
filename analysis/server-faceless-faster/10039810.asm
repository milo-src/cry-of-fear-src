
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10039810 <.text+0x38810>:
10039810:	55                   	push   ebp
10039811:	8b ec                	mov    ebp,esp
10039813:	56                   	push   esi
10039814:	8b f1                	mov    esi,ecx
10039816:	f6 86 ec 02 00 00 80 	test   BYTE PTR [esi+0x2ec],0x80
1003981d:	74 1c                	je     0x1003983b
1003981f:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10039822:	e8 49 14 05 00       	call   0x1008ac70
10039827:	85 c0                	test   eax,eax
10039829:	0f 84 3e 01 00 00    	je     0x1003996d
1003982f:	8b ce                	mov    ecx,esi
10039831:	e8 0a e1 04 00       	call   0x10087940
10039836:	5e                   	pop    esi
10039837:	5d                   	pop    ebp
10039838:	c2 08 00             	ret    0x8
1003983b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1003983e:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
10039844:	85 c0                	test   eax,eax
10039846:	75 0e                	jne    0x10039856
10039848:	50                   	push   eax
10039849:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1003984f:	83 c4 04             	add    esp,0x4
10039852:	85 c0                	test   eax,eax
10039854:	74 4a                	je     0x100398a0
10039856:	57                   	push   edi
10039857:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
1003985a:	85 ff                	test   edi,edi
1003985c:	74 41                	je     0x1003989f
1003985e:	8b 07                	mov    eax,DWORD PTR [edi]
10039860:	8b cf                	mov    ecx,edi
10039862:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10039868:	85 c0                	test   eax,eax
1003986a:	74 33                	je     0x1003989f
1003986c:	f7 86 00 02 00 00 00 	test   DWORD PTR [esi+0x200],0x4000000
10039873:	00 00 04 
10039876:	74 08                	je     0x10039880
10039878:	ff 87 70 06 00 00    	inc    DWORD PTR [edi+0x670]
1003987e:	eb 06                	jmp    0x10039886
10039880:	ff 87 74 06 00 00    	inc    DWORD PTR [edi+0x674]
10039886:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10039889:	57                   	push   edi
1003988a:	8b 08                	mov    ecx,DWORD PTR [eax]
1003988c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10039891:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10039897:	51                   	push   ecx
10039898:	8b ce                	mov    ecx,esi
1003989a:	e8 21 57 08 00       	call   0x100befc0
1003989f:	5f                   	pop    edi
100398a0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100398a3:	81 8e ec 02 00 00 80 	or     DWORD PTR [esi+0x2ec],0x80
100398aa:	00 00 00 
100398ad:	6a 64                	push   0x64
100398af:	6a 00                	push   0x0
100398b1:	83 ec 08             	sub    esp,0x8
100398b4:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100398bb:	3f 
100398bc:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100398c3:	68 68 40 1a 10       	push   0x101a4068
100398c8:	6a 01                	push   0x1
100398ca:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100398d0:	e8 1b 31 0c 00       	call   0x100fc9f0
100398d5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100398d8:	83 c4 1c             	add    esp,0x1c
100398db:	81 8e 80 01 00 00 00 	or     DWORD PTR [esi+0x180],0x100
100398e2:	01 00 00 
100398e5:	c7 86 28 02 00 00 08 	mov    DWORD PTR [esi+0x228],0x8
100398ec:	00 00 00 
100398ef:	8b 80 9c 01 00 00    	mov    eax,DWORD PTR [eax+0x19c]
100398f5:	85 c0                	test   eax,eax
100398f7:	75 0e                	jne    0x10039907
100398f9:	50                   	push   eax
100398fa:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
10039900:	83 c4 04             	add    esp,0x4
10039903:	85 c0                	test   eax,eax
10039905:	74 0f                	je     0x10039916
10039907:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1003990a:	85 c9                	test   ecx,ecx
1003990c:	74 08                	je     0x10039916
1003990e:	8b 01                	mov    eax,DWORD PTR [ecx]
10039910:	ff 76 04             	push   DWORD PTR [esi+0x4]
10039913:	ff 50 54             	call   DWORD PTR [eax+0x54]
10039916:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10039919:	8b ce                	mov    ecx,esi
1003991b:	e8 50 13 05 00       	call   0x1008ac70
10039920:	85 c0                	test   eax,eax
10039922:	0f 85 07 ff ff ff    	jne    0x1003982f
10039928:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003992b:	f6 80 a8 01 00 00 20 	test   BYTE PTR [eax+0x1a8],0x20
10039932:	74 14                	je     0x10039948
10039934:	8b 06                	mov    eax,DWORD PTR [esi]
10039936:	8b ce                	mov    ecx,esi
10039938:	c7 46 7c 00 00 00 00 	mov    DWORD PTR [esi+0x7c],0x0
1003993f:	ff 90 44 01 00 00    	call   DWORD PTR [eax+0x144]
10039945:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10039948:	f3 0f 10 05 20 b0 1a 	movss  xmm0,DWORD PTR ds:0x101ab020
1003994f:	10 
10039950:	0f 2f 80 64 01 00 00 	comiss xmm0,DWORD PTR [eax+0x164]
10039957:	76 0a                	jbe    0x10039963
10039959:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
10039960:	00 00 00 
10039963:	c7 86 28 02 00 00 08 	mov    DWORD PTR [esi+0x228],0x8
1003996a:	00 00 00 
1003996d:	5e                   	pop    esi
1003996e:	5d                   	pop    ebp
1003996f:	c2 08 00             	ret    0x8
