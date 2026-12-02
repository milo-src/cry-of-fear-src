
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100317c0 <.text+0x307c0>:
100317c0:	56                   	push   esi
100317c1:	8b f1                	mov    esi,ecx
100317c3:	57                   	push   edi
100317c4:	6a 0d                	push   0xd
100317c6:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
100317cc:	e8 3f eb 0a 00       	call   0x100e0310
100317d1:	8b f8                	mov    edi,eax
100317d3:	85 ff                	test   edi,edi
100317d5:	0f 84 c5 02 00 00    	je     0x10031aa0
100317db:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
100317e1:	f3 0f 10 05 30 67 22 	movss  xmm0,DWORD PTR ds:0x10226730
100317e8:	10 
100317e9:	6a 64                	push   0x64
100317eb:	6a 00                	push   0x0
100317ed:	f3 0f 58 01          	addss  xmm0,DWORD PTR [ecx]
100317f1:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100317f4:	83 ec 08             	sub    esp,0x8
100317f7:	f3 0f 11 81 08 02 00 	movss  DWORD PTR [ecx+0x208],xmm0
100317fe:	00 
100317ff:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10031802:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10031809:	3f 
1003180a:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10031811:	68 f4 af 1a 10       	push   0x101aaff4
10031816:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
1003181d:	00 00 00 
10031820:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10031826:	6a 00                	push   0x0
10031828:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003182b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10031831:	e8 ba b1 0c 00       	call   0x100fc9f0
10031836:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003183c:	83 c4 1c             	add    esp,0x1c
1003183f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10031842:	6a 64                	push   0x64
10031844:	6a 00                	push   0x0
10031846:	83 ec 08             	sub    esp,0x8
10031849:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10031850:	3f 
10031851:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
10031858:	68 c8 8a 1a 10       	push   0x101a8ac8
1003185d:	6a 01                	push   0x1
1003185f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10031865:	e8 86 b1 0c 00       	call   0x100fc9f0
1003186a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003186f:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10031873:	0f 5a c0             	cvtps2pd xmm0,xmm0
10031876:	f2 0f 58 05 18 b0 1a 	addsd  xmm0,QWORD PTR ds:0x101ab018
1003187d:	10 
1003187e:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10031882:	f3 0f 11 87 fc 01 00 	movss  DWORD PTR [edi+0x1fc],xmm0
10031889:	00 
1003188a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10031890:	83 88 d0 05 00 00 10 	or     DWORD PTR [eax+0x5d0],0x10
10031897:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003189d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100318a0:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100318a6:	6a 00                	push   0x0
100318a8:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
100318ae:	6a 01                	push   0x1
100318b0:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100318b6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100318b9:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100318bf:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100318c5:	50                   	push   eax
100318c6:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100318cc:	68 98 af 1a 10       	push   0x101aaf98
100318d1:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100318d7:	6a 01                	push   0x1
100318d9:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100318df:	8b 8f 6c 01 00 00    	mov    ecx,DWORD PTR [edi+0x16c]
100318e5:	83 c4 3c             	add    esp,0x3c
100318e8:	85 c9                	test   ecx,ecx
100318ea:	74 10                	je     0x100318fc
100318ec:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100318f1:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100318f7:	03 c1                	add    eax,ecx
100318f9:	50                   	push   eax
100318fa:	eb 05                	jmp    0x10031901
100318fc:	68 cc dc 1a 10       	push   0x101adccc
10031901:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10031907:	83 c4 04             	add    esp,0x4
1003190a:	6a 00                	push   0x0
1003190c:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10031912:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10031918:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003191e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10031921:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10031927:	6a 00                	push   0x0
10031929:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1003192f:	6a 01                	push   0x1
10031931:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10031937:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003193a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10031940:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10031946:	50                   	push   eax
10031947:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003194d:	68 ac af 1a 10       	push   0x101aafac
10031952:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10031958:	6a 01                	push   0x1
1003195a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10031960:	8b 8f 6c 01 00 00    	mov    ecx,DWORD PTR [edi+0x16c]
10031966:	83 c4 24             	add    esp,0x24
10031969:	85 c9                	test   ecx,ecx
1003196b:	74 10                	je     0x1003197d
1003196d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10031972:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10031978:	03 c1                	add    eax,ecx
1003197a:	50                   	push   eax
1003197b:	eb 05                	jmp    0x10031982
1003197d:	68 cc dc 1a 10       	push   0x101adccc
10031982:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10031988:	83 c4 04             	add    esp,0x4
1003198b:	6a 00                	push   0x0
1003198d:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10031993:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10031999:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003199f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100319a2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100319a8:	6a 00                	push   0x0
100319aa:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
100319b0:	6a 01                	push   0x1
100319b2:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100319b8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100319bb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100319c1:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100319c7:	50                   	push   eax
100319c8:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100319ce:	68 c4 af 1a 10       	push   0x101aafc4
100319d3:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100319d9:	6a 01                	push   0x1
100319db:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100319e1:	8b 8f 6c 01 00 00    	mov    ecx,DWORD PTR [edi+0x16c]
100319e7:	83 c4 24             	add    esp,0x24
100319ea:	85 c9                	test   ecx,ecx
100319ec:	74 10                	je     0x100319fe
100319ee:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100319f3:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100319f9:	03 c1                	add    eax,ecx
100319fb:	50                   	push   eax
100319fc:	eb 05                	jmp    0x10031a03
100319fe:	68 cc dc 1a 10       	push   0x101adccc
10031a03:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10031a09:	83 c4 04             	add    esp,0x4
10031a0c:	6a 00                	push   0x0
10031a0e:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10031a14:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10031a1a:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10031a20:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10031a23:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10031a29:	6a 00                	push   0x0
10031a2b:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
10031a31:	6a 01                	push   0x1
10031a33:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10031a39:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10031a3c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10031a42:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10031a48:	50                   	push   eax
10031a49:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10031a4f:	68 dc af 1a 10       	push   0x101aafdc
10031a54:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10031a5a:	6a 01                	push   0x1
10031a5c:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10031a62:	8b 8f 6c 01 00 00    	mov    ecx,DWORD PTR [edi+0x16c]
10031a68:	83 c4 24             	add    esp,0x24
10031a6b:	85 c9                	test   ecx,ecx
10031a6d:	74 10                	je     0x10031a7f
10031a6f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10031a74:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10031a7a:	03 c1                	add    eax,ecx
10031a7c:	50                   	push   eax
10031a7d:	eb 05                	jmp    0x10031a84
10031a7f:	68 cc dc 1a 10       	push   0x101adccc
10031a84:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
10031a8a:	83 c4 04             	add    esp,0x4
10031a8d:	6a 02                	push   0x2
10031a8f:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
10031a95:	83 c4 04             	add    esp,0x4
10031a98:	5f                   	pop    edi
10031a99:	5e                   	pop    esi
10031a9a:	ff 25 04 30 22 10    	jmp    DWORD PTR ds:0x10223004
10031aa0:	5f                   	pop    edi
10031aa1:	5e                   	pop    esi
10031aa2:	c3                   	ret
