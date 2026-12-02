
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10090860 <.text+0x8f860>:
10090860:	55                   	push   ebp
10090861:	8b ec                	mov    ebp,esp
10090863:	51                   	push   ecx
10090864:	56                   	push   esi
10090865:	57                   	push   edi
10090866:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10090869:	c7 05 ac 57 54 10 00 	mov    DWORD PTR ds:0x105457ac,0x0
10090870:	00 00 00 
10090873:	ff 75 10             	push   DWORD PTR [ebp+0x10]
10090876:	e8 d5 ff fe ff       	call   0x10080850
1009087b:	83 c4 08             	add    esp,0x8
1009087e:	e8 2d 00 ff ff       	call   0x100808b0
10090883:	8b f0                	mov    esi,eax
10090885:	e8 26 00 ff ff       	call   0x100808b0
1009088a:	a3 b0 58 54 10       	mov    ds:0x105458b0,eax
1009088f:	e8 cc 01 ff ff       	call   0x10080a60
10090894:	a3 f0 a3 18 10       	mov    ds:0x1018a3f0,eax
10090899:	e8 12 00 ff ff       	call   0x100808b0
1009089e:	8b 0d b0 58 54 10    	mov    ecx,DWORD PTR ds:0x105458b0
100908a4:	a3 ac 57 54 10       	mov    ds:0x105457ac,eax
100908a9:	83 f9 06             	cmp    ecx,0x6
100908ac:	75 32                	jne    0x100908e0
100908ae:	a1 f0 a3 18 10       	mov    eax,ds:0x1018a3f0
100908b3:	85 c0                	test   eax,eax
100908b5:	74 29                	je     0x100908e0
100908b7:	6a 01                	push   0x1
100908b9:	50                   	push   eax
100908ba:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
100908c0:	50                   	push   eax
100908c1:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
100908c7:	8b 0d f4 a3 18 10    	mov    ecx,DWORD PTR ds:0x1018a3f4
100908cd:	83 c4 0c             	add    esp,0xc
100908d0:	89 0d 5c 06 55 10    	mov    DWORD PTR ds:0x1055065c,ecx
100908d6:	8b f8                	mov    edi,eax
100908d8:	8b 0d b0 58 54 10    	mov    ecx,DWORD PTR ds:0x105458b0
100908de:	eb 03                	jmp    0x100908e3
100908e0:	8b 7d fc             	mov    edi,DWORD PTR [ebp-0x4]
100908e3:	83 ee 00             	sub    esi,0x0
100908e6:	0f 84 d5 01 00 00    	je     0x10090ac1
100908ec:	83 ee 01             	sub    esi,0x1
100908ef:	74 54                	je     0x10090945
100908f1:	83 ee 01             	sub    esi,0x1
100908f4:	0f 85 11 03 00 00    	jne    0x10090c0b
100908fa:	89 35 6c 58 54 10    	mov    DWORD PTR ds:0x1054586c,esi
10090900:	83 f9 02             	cmp    ecx,0x2
10090903:	75 1f                	jne    0x10090924
10090905:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
1009090b:	5f                   	pop    edi
1009090c:	8d 46 01             	lea    eax,[esi+0x1]
1009090f:	c7 05 24 06 55 10 02 	mov    DWORD PTR ds:0x10550624,0x2
10090916:	00 00 00 
10090919:	d9 1d 54 06 55 10    	fstp   DWORD PTR ds:0x10550654
1009091f:	5e                   	pop    esi
10090920:	8b e5                	mov    esp,ebp
10090922:	5d                   	pop    ebp
10090923:	c3                   	ret
10090924:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
1009092a:	5f                   	pop    edi
1009092b:	d9 1d 54 06 55 10    	fstp   DWORD PTR ds:0x10550654
10090931:	c7 05 24 06 55 10 00 	mov    DWORD PTR ds:0x10550624,0x0
10090938:	00 00 00 
1009093b:	b8 01 00 00 00       	mov    eax,0x1
10090940:	5e                   	pop    esi
10090941:	8b e5                	mov    esp,ebp
10090943:	5d                   	pop    ebp
10090944:	c3                   	ret
10090945:	c7 05 6c 58 54 10 02 	mov    DWORD PTR ds:0x1054586c,0x2
1009094c:	00 00 00 
1009094f:	83 f9 07             	cmp    ecx,0x7
10090952:	75 12                	jne    0x10090966
10090954:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
1009095a:	c7 05 24 06 55 10 00 	mov    DWORD PTR ds:0x10550624,0x0
10090961:	00 00 00 
10090964:	eb 10                	jmp    0x10090976
10090966:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
1009096c:	c7 05 24 06 55 10 01 	mov    DWORD PTR ds:0x10550624,0x1
10090973:	00 00 00 
10090976:	83 3d b0 58 54 10 00 	cmp    DWORD PTR ds:0x105458b0,0x0
1009097d:	d9 1d 54 06 55 10    	fstp   DWORD PTR ds:0x10550654
10090983:	75 19                	jne    0x1009099e
10090985:	6a 01                	push   0x1
10090987:	68 f4 d3 14 10       	push   0x1014d3f4
1009098c:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
10090992:	50                   	push   eax
10090993:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
10090999:	83 c4 0c             	add    esp,0xc
1009099c:	8b f8                	mov    edi,eax
1009099e:	83 3d b0 58 54 10 01 	cmp    DWORD PTR ds:0x105458b0,0x1
100909a5:	75 19                	jne    0x100909c0
100909a7:	6a 01                	push   0x1
100909a9:	68 50 d4 14 10       	push   0x1014d450
100909ae:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
100909b4:	50                   	push   eax
100909b5:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
100909bb:	83 c4 0c             	add    esp,0xc
100909be:	8b f8                	mov    edi,eax
100909c0:	83 3d b0 58 54 10 07 	cmp    DWORD PTR ds:0x105458b0,0x7
100909c7:	75 19                	jne    0x100909e2
100909c9:	6a 01                	push   0x1
100909cb:	68 00 d5 14 10       	push   0x1014d500
100909d0:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
100909d6:	50                   	push   eax
100909d7:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
100909dd:	83 c4 0c             	add    esp,0xc
100909e0:	8b f8                	mov    edi,eax
100909e2:	83 3d b0 58 54 10 0a 	cmp    DWORD PTR ds:0x105458b0,0xa
100909e9:	75 29                	jne    0x10090a14
100909eb:	83 3d ac 57 54 10 00 	cmp    DWORD PTR ds:0x105457ac,0x0
100909f2:	6a 01                	push   0x1
100909f4:	74 07                	je     0x100909fd
100909f6:	68 2c d4 14 10       	push   0x1014d42c
100909fb:	eb 05                	jmp    0x10090a02
100909fd:	68 0c d4 14 10       	push   0x1014d40c
10090a02:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
10090a08:	50                   	push   eax
10090a09:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
10090a0f:	8b f8                	mov    edi,eax
10090a11:	83 c4 0c             	add    esp,0xc
10090a14:	83 3d b0 58 54 10 02 	cmp    DWORD PTR ds:0x105458b0,0x2
10090a1b:	75 48                	jne    0x10090a65
10090a1d:	e8 ee c8 fe ff       	call   0x1007d310
10090a22:	85 c0                	test   eax,eax
10090a24:	75 16                	jne    0x10090a3c
10090a26:	51                   	push   ecx
10090a27:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10090a2e:	68 44 17 15 10       	push   0x10151744
10090a33:	ff 15 60 26 1b 10    	call   DWORD PTR ds:0x101b2660
10090a39:	83 c4 08             	add    esp,0x8
10090a3c:	83 3d dc 31 54 10 00 	cmp    DWORD PTR ds:0x105431dc,0x0
10090a43:	6a 01                	push   0x1
10090a45:	74 07                	je     0x10090a4e
10090a47:	68 6c d4 14 10       	push   0x1014d46c
10090a4c:	eb 05                	jmp    0x10090a53
10090a4e:	68 90 d4 14 10       	push   0x1014d490
10090a53:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
10090a59:	50                   	push   eax
10090a5a:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
10090a60:	8b f8                	mov    edi,eax
10090a62:	83 c4 0c             	add    esp,0xc
10090a65:	83 3d b0 58 54 10 05 	cmp    DWORD PTR ds:0x105458b0,0x5
10090a6c:	75 19                	jne    0x10090a87
10090a6e:	6a 01                	push   0x1
10090a70:	68 ac d4 14 10       	push   0x1014d4ac
10090a75:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
10090a7b:	50                   	push   eax
10090a7c:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
10090a82:	83 c4 0c             	add    esp,0xc
10090a85:	8b f8                	mov    edi,eax
10090a87:	8b b7 a8 00 00 00    	mov    esi,DWORD PTR [edi+0xa8]
10090a8d:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
10090a93:	66 0f 6e 84 3e e8 00 	movd   xmm0,DWORD PTR [esi+edi*1+0xe8]
10090a9a:	00 00 
10090a9c:	b8 01 00 00 00       	mov    eax,0x1
10090aa1:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10090aa4:	f3 0f 5e 84 3e d0 00 	divss  xmm0,DWORD PTR [esi+edi*1+0xd0]
10090aab:	00 00 
10090aad:	5f                   	pop    edi
10090aae:	5e                   	pop    esi
10090aaf:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
10090ab4:	d8 45 fc             	fadd   DWORD PTR [ebp-0x4]
10090ab7:	d9 1d b8 58 54 10    	fstp   DWORD PTR ds:0x105458b8
10090abd:	8b e5                	mov    esp,ebp
10090abf:	5d                   	pop    ebp
10090ac0:	c3                   	ret
10090ac1:	83 f9 07             	cmp    ecx,0x7
10090ac4:	74 26                	je     0x10090aec
10090ac6:	c7 05 6c 58 54 10 03 	mov    DWORD PTR ds:0x1054586c,0x3
10090acd:	00 00 00 
10090ad0:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
10090ad6:	8b 0d b0 58 54 10    	mov    ecx,DWORD PTR ds:0x105458b0
10090adc:	d9 1d 54 06 55 10    	fstp   DWORD PTR ds:0x10550654
10090ae2:	c7 05 24 06 55 10 02 	mov    DWORD PTR ds:0x10550624,0x2
10090ae9:	00 00 00 
10090aec:	85 c9                	test   ecx,ecx
10090aee:	75 1f                	jne    0x10090b0f
10090af0:	6a 01                	push   0x1
10090af2:	68 f4 d3 14 10       	push   0x1014d3f4
10090af7:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
10090afd:	50                   	push   eax
10090afe:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
10090b04:	8b 0d b0 58 54 10    	mov    ecx,DWORD PTR ds:0x105458b0
10090b0a:	83 c4 0c             	add    esp,0xc
10090b0d:	8b f8                	mov    edi,eax
10090b0f:	83 f9 01             	cmp    ecx,0x1
10090b12:	75 1e                	jne    0x10090b32
10090b14:	51                   	push   ecx
10090b15:	68 50 d4 14 10       	push   0x1014d450
10090b1a:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
10090b20:	50                   	push   eax
10090b21:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
10090b27:	8b 0d b0 58 54 10    	mov    ecx,DWORD PTR ds:0x105458b0
10090b2d:	83 c4 0c             	add    esp,0xc
10090b30:	8b f8                	mov    edi,eax
10090b32:	83 f9 02             	cmp    ecx,0x2
10090b35:	75 2f                	jne    0x10090b66
10090b37:	83 3d dc 31 54 10 00 	cmp    DWORD PTR ds:0x105431dc,0x0
10090b3e:	6a 01                	push   0x1
10090b40:	74 07                	je     0x10090b49
10090b42:	68 6c d4 14 10       	push   0x1014d46c
10090b47:	eb 05                	jmp    0x10090b4e
10090b49:	68 90 d4 14 10       	push   0x1014d490
10090b4e:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
10090b54:	50                   	push   eax
10090b55:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
10090b5b:	8b 0d b0 58 54 10    	mov    ecx,DWORD PTR ds:0x105458b0
10090b61:	8b f8                	mov    edi,eax
10090b63:	83 c4 0c             	add    esp,0xc
10090b66:	83 f9 05             	cmp    ecx,0x5
10090b69:	75 1f                	jne    0x10090b8a
10090b6b:	6a 01                	push   0x1
10090b6d:	68 ac d4 14 10       	push   0x1014d4ac
10090b72:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
10090b78:	50                   	push   eax
10090b79:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
10090b7f:	8b 0d b0 58 54 10    	mov    ecx,DWORD PTR ds:0x105458b0
10090b85:	83 c4 0c             	add    esp,0xc
10090b88:	8b f8                	mov    edi,eax
10090b8a:	83 f9 07             	cmp    ecx,0x7
10090b8d:	75 1f                	jne    0x10090bae
10090b8f:	6a 01                	push   0x1
10090b91:	68 00 d5 14 10       	push   0x1014d500
10090b96:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
10090b9c:	50                   	push   eax
10090b9d:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
10090ba3:	8b 0d b0 58 54 10    	mov    ecx,DWORD PTR ds:0x105458b0
10090ba9:	83 c4 0c             	add    esp,0xc
10090bac:	8b f8                	mov    edi,eax
10090bae:	83 f9 0a             	cmp    ecx,0xa
10090bb1:	75 29                	jne    0x10090bdc
10090bb3:	83 3d ac 57 54 10 00 	cmp    DWORD PTR ds:0x105457ac,0x0
10090bba:	6a 01                	push   0x1
10090bbc:	74 07                	je     0x10090bc5
10090bbe:	68 2c d4 14 10       	push   0x1014d42c
10090bc3:	eb 05                	jmp    0x10090bca
10090bc5:	68 0c d4 14 10       	push   0x1014d40c
10090bca:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
10090bd0:	50                   	push   eax
10090bd1:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
10090bd7:	8b f8                	mov    edi,eax
10090bd9:	83 c4 0c             	add    esp,0xc
10090bdc:	8b b7 a8 00 00 00    	mov    esi,DWORD PTR [edi+0xa8]
10090be2:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
10090be8:	66 0f 6e 84 3e 98 01 	movd   xmm0,DWORD PTR [esi+edi*1+0x198]
10090bef:	00 00 
10090bf1:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10090bf4:	f3 0f 5e 84 3e 80 01 	divss  xmm0,DWORD PTR [esi+edi*1+0x180]
10090bfb:	00 00 
10090bfd:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
10090c02:	d8 45 fc             	fadd   DWORD PTR [ebp-0x4]
10090c05:	d9 1d b8 58 54 10    	fstp   DWORD PTR ds:0x105458b8
10090c0b:	5f                   	pop    edi
10090c0c:	b8 01 00 00 00       	mov    eax,0x1
10090c11:	5e                   	pop    esi
10090c12:	8b e5                	mov    esp,ebp
10090c14:	5d                   	pop    ebp
10090c15:	c3                   	ret
