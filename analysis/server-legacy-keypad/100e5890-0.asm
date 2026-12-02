
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e5890 <.text+0xe4890>:
100e5890:	55                   	push   ebp
100e5891:	8b ec                	mov    ebp,esp
100e5893:	56                   	push   esi
100e5894:	57                   	push   edi
100e5895:	68 a4 c8 1d 10       	push   0x101dc8a4
100e589a:	6a 00                	push   0x0
100e589c:	8b f9                	mov    edi,ecx
100e589e:	e8 bd 2b 03 00       	call   0x10118460
100e58a3:	8b f0                	mov    esi,eax
100e58a5:	83 c4 08             	add    esp,0x8
100e58a8:	85 f6                	test   esi,esi
100e58aa:	75 16                	jne    0x100e58c2
100e58ac:	68 b0 c8 1d 10       	push   0x101dc8b0
100e58b1:	6a 04                	push   0x4
100e58b3:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100e58b9:	83 c4 08             	add    esp,0x8
100e58bc:	5f                   	pop    edi
100e58bd:	5e                   	pop    esi
100e58be:	5d                   	pop    ebp
100e58bf:	c2 04 00             	ret    0x4
100e58c2:	8b 87 40 20 00 00    	mov    eax,DWORD PTR [edi+0x2040]
100e58c8:	39 45 08             	cmp    DWORD PTR [ebp+0x8],eax
100e58cb:	0f 85 d5 00 00 00    	jne    0x100e59a6
100e58d1:	3d 0f 27 00 00       	cmp    eax,0x270f
100e58d6:	0f 84 ca 00 00 00    	je     0x100e59a6
100e58dc:	ff 76 04             	push   DWORD PTR [esi+0x4]
100e58df:	e8 fc b2 fa ff       	call   0x10090be0
100e58e4:	83 c4 04             	add    esp,0x4
100e58e7:	c6 80 dc 00 00 00 01 	mov    BYTE PTR [eax+0xdc],0x1
100e58ee:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e58f1:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
100e58f7:	85 c9                	test   ecx,ecx
100e58f9:	74 1d                	je     0x100e5918
100e58fb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e5900:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100e5906:	03 c1                	add    eax,ecx
100e5908:	50                   	push   eax
100e5909:	68 4c 12 1a 10       	push   0x101a124c
100e590e:	e8 8d 4f 03 00       	call   0x1011a8a0
100e5913:	83 c4 08             	add    esp,0x8
100e5916:	eb 05                	jmp    0x100e591d
100e5918:	b8 d4 c8 1d 10       	mov    eax,0x101dc8d4
100e591d:	6a 00                	push   0x0
100e591f:	6a 05                	push   0x5
100e5921:	50                   	push   eax
100e5922:	57                   	push   edi
100e5923:	e8 e8 3e 03 00       	call   0x10119810
100e5928:	ff 76 04             	push   DWORD PTR [esi+0x4]
100e592b:	e8 b0 b2 fa ff       	call   0x10090be0
100e5930:	83 c4 10             	add    esp,0x10
100e5933:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
100e5936:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100e593d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e5942:	6a 03                	push   0x3
100e5944:	57                   	push   edi
100e5945:	57                   	push   edi
100e5946:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100e594c:	03 81 cc 01 00 00    	add    eax,DWORD PTR [ecx+0x1cc]
100e5952:	50                   	push   eax
100e5953:	e8 98 c6 01 00       	call   0x10101ff0
100e5958:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e595b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e5961:	6a 00                	push   0x0
100e5963:	ff 35 8c 65 22 10    	push   DWORD PTR ds:0x1022658c
100e5969:	6a 01                	push   0x1
100e596b:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100e5971:	ff b7 44 20 00 00    	push   DWORD PTR [edi+0x2044]
100e5977:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e597d:	6a 01                	push   0x1
100e597f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e5985:	6a 00                	push   0x0
100e5987:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100e598d:	83 c4 30             	add    esp,0x30
100e5990:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100e5996:	c7 87 40 20 00 00 0f 	mov    DWORD PTR [edi+0x2040],0x270f
100e599d:	27 00 00 
100e59a0:	5f                   	pop    edi
100e59a1:	5e                   	pop    esi
100e59a2:	5d                   	pop    ebp
100e59a3:	c2 04 00             	ret    0x4
100e59a6:	ff 76 04             	push   DWORD PTR [esi+0x4]
100e59a9:	e8 32 b2 fa ff       	call   0x10090be0
100e59ae:	83 c4 04             	add    esp,0x4
100e59b1:	c6 80 dc 00 00 00 00 	mov    BYTE PTR [eax+0xdc],0x0
100e59b8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100e59bb:	6a 64                	push   0x64
100e59bd:	6a 00                	push   0x0
100e59bf:	83 ec 08             	sub    esp,0x8
100e59c2:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e59c9:	3f 
100e59ca:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e59d1:	68 8c 4d 1c 10       	push   0x101c4d8c
100e59d6:	6a 00                	push   0x0
100e59d8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e59de:	e8 0d 70 01 00       	call   0x100fc9f0
100e59e3:	83 c4 1c             	add    esp,0x1c
100e59e6:	5f                   	pop    edi
100e59e7:	5e                   	pop    esi
100e59e8:	5d                   	pop    ebp
100e59e9:	c2 04 00             	ret    0x4
