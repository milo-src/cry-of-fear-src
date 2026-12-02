
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008c7e0 <.text+0x8b7e0>:
1008c7e0:	55                   	push   ebp
1008c7e1:	8b ec                	mov    ebp,esp
1008c7e3:	83 ec 4c             	sub    esp,0x4c
1008c7e6:	56                   	push   esi
1008c7e7:	8b f1                	mov    esi,ecx
1008c7e9:	e8 22 5f fe ff       	call   0x10072710
1008c7ee:	84 c0                	test   al,al
1008c7f0:	a1 b0 58 54 10       	mov    eax,ds:0x105458b0
1008c7f5:	74 0e                	je     0x1008c805
1008c7f7:	83 f8 06             	cmp    eax,0x6
1008c7fa:	74 09                	je     0x1008c805
1008c7fc:	83 f8 07             	cmp    eax,0x7
1008c7ff:	0f 85 c7 06 00 00    	jne    0x1008cecc
1008c805:	f6 05 dc d1 18 10 01 	test   BYTE PTR ds:0x1018d1dc,0x1
1008c80c:	74 09                	je     0x1008c817
1008c80e:	83 f8 03             	cmp    eax,0x3
1008c811:	0f 84 b5 06 00 00    	je     0x1008cecc
1008c817:	83 3d 6c 50 54 10 03 	cmp    DWORD PTR ds:0x1054506c,0x3
1008c81e:	0f 8d a8 06 00 00    	jge    0x1008cecc
1008c824:	e8 e7 0a ff ff       	call   0x1007d310
1008c829:	85 c0                	test   eax,eax
1008c82b:	a1 b0 58 54 10       	mov    eax,ds:0x105458b0
1008c830:	74 0e                	je     0x1008c840
1008c832:	83 f8 06             	cmp    eax,0x6
1008c835:	74 09                	je     0x1008c840
1008c837:	83 f8 07             	cmp    eax,0x7
1008c83a:	0f 85 8c 06 00 00    	jne    0x1008cecc
1008c840:	83 f8 0a             	cmp    eax,0xa
1008c843:	75 0d                	jne    0x1008c852
1008c845:	83 3d 6c 58 54 10 00 	cmp    DWORD PTR ds:0x1054586c,0x0
1008c84c:	0f 84 7a 06 00 00    	je     0x1008cecc
1008c852:	83 3d c0 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bc0,0x0
1008c859:	75 12                	jne    0x1008c86d
1008c85b:	83 3d b8 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bb8,0x0
1008c862:	75 09                	jne    0x1008c86d
1008c864:	83 3d bc 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bbc,0x0
1008c86b:	74 0e                	je     0x1008c87b
1008c86d:	83 f8 06             	cmp    eax,0x6
1008c870:	74 09                	je     0x1008c87b
1008c872:	83 f8 07             	cmp    eax,0x7
1008c875:	0f 85 51 06 00 00    	jne    0x1008cecc
1008c87b:	85 c0                	test   eax,eax
1008c87d:	75 1a                	jne    0x1008c899
1008c87f:	6a 01                	push   0x1
1008c881:	68 f4 d3 14 10       	push   0x1014d3f4
1008c886:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
1008c88c:	a3 dc 0e 55 10       	mov    ds:0x10550edc,eax
1008c891:	83 c4 08             	add    esp,0x8
1008c894:	a1 b0 58 54 10       	mov    eax,ds:0x105458b0
1008c899:	83 f8 01             	cmp    eax,0x1
1008c89c:	75 19                	jne    0x1008c8b7
1008c89e:	50                   	push   eax
1008c89f:	68 50 d4 14 10       	push   0x1014d450
1008c8a4:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
1008c8aa:	a3 dc 0e 55 10       	mov    ds:0x10550edc,eax
1008c8af:	83 c4 08             	add    esp,0x8
1008c8b2:	a1 b0 58 54 10       	mov    eax,ds:0x105458b0
1008c8b7:	83 f8 02             	cmp    eax,0x2
1008c8ba:	75 2a                	jne    0x1008c8e6
1008c8bc:	83 3d dc 31 54 10 00 	cmp    DWORD PTR ds:0x105431dc,0x0
1008c8c3:	6a 01                	push   0x1
1008c8c5:	74 07                	je     0x1008c8ce
1008c8c7:	68 6c d4 14 10       	push   0x1014d46c
1008c8cc:	eb 05                	jmp    0x1008c8d3
1008c8ce:	68 90 d4 14 10       	push   0x1014d490
1008c8d3:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
1008c8d9:	a3 dc 0e 55 10       	mov    ds:0x10550edc,eax
1008c8de:	83 c4 08             	add    esp,0x8
1008c8e1:	a1 b0 58 54 10       	mov    eax,ds:0x105458b0
1008c8e6:	83 f8 05             	cmp    eax,0x5
1008c8e9:	75 1a                	jne    0x1008c905
1008c8eb:	6a 01                	push   0x1
1008c8ed:	68 ac d4 14 10       	push   0x1014d4ac
1008c8f2:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
1008c8f8:	a3 dc 0e 55 10       	mov    ds:0x10550edc,eax
1008c8fd:	83 c4 08             	add    esp,0x8
1008c900:	a1 b0 58 54 10       	mov    eax,ds:0x105458b0
1008c905:	83 f8 06             	cmp    eax,0x6
1008c908:	75 2d                	jne    0x1008c937
1008c90a:	a1 f0 a3 18 10       	mov    eax,ds:0x1018a3f0
1008c90f:	85 c0                	test   eax,eax
1008c911:	0f 84 c3 00 00 00    	je     0x1008c9da
1008c917:	6a 01                	push   0x1
1008c919:	50                   	push   eax
1008c91a:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
1008c920:	a3 dc 0e 55 10       	mov    ds:0x10550edc,eax
1008c925:	83 c4 08             	add    esp,0x8
1008c928:	a1 f4 a3 18 10       	mov    eax,ds:0x1018a3f4
1008c92d:	a3 5c 06 55 10       	mov    ds:0x1055065c,eax
1008c932:	a1 b0 58 54 10       	mov    eax,ds:0x105458b0
1008c937:	83 f8 07             	cmp    eax,0x7
1008c93a:	75 1a                	jne    0x1008c956
1008c93c:	6a 01                	push   0x1
1008c93e:	68 00 d5 14 10       	push   0x1014d500
1008c943:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
1008c949:	a3 dc 0e 55 10       	mov    ds:0x10550edc,eax
1008c94e:	83 c4 08             	add    esp,0x8
1008c951:	a1 b0 58 54 10       	mov    eax,ds:0x105458b0
1008c956:	83 f8 0a             	cmp    eax,0xa
1008c959:	75 2a                	jne    0x1008c985
1008c95b:	83 3d ac 57 54 10 00 	cmp    DWORD PTR ds:0x105457ac,0x0
1008c962:	6a 01                	push   0x1
1008c964:	74 07                	je     0x1008c96d
1008c966:	68 2c d4 14 10       	push   0x1014d42c
1008c96b:	eb 05                	jmp    0x1008c972
1008c96d:	68 0c d4 14 10       	push   0x1014d40c
1008c972:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
1008c978:	a3 dc 0e 55 10       	mov    ds:0x10550edc,eax
1008c97d:	83 c4 08             	add    esp,0x8
1008c980:	a1 b0 58 54 10       	mov    eax,ds:0x105458b0
1008c985:	83 f8 03             	cmp    eax,0x3
1008c988:	75 50                	jne    0x1008c9da
1008c98a:	a1 64 58 54 10       	mov    eax,ds:0x10545864
1008c98f:	83 f8 0a             	cmp    eax,0xa
1008c992:	74 05                	je     0x1008c999
1008c994:	83 f8 01             	cmp    eax,0x1
1008c997:	75 0a                	jne    0x1008c9a3
1008c999:	c7 05 bc 58 54 10 01 	mov    DWORD PTR ds:0x105458bc,0x1
1008c9a0:	00 00 00 
1008c9a3:	b9 70 58 54 10       	mov    ecx,0x10545870
1008c9a8:	8d 51 01             	lea    edx,[ecx+0x1]
1008c9ab:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
1008c9b0:	8a 01                	mov    al,BYTE PTR [ecx]
1008c9b2:	41                   	inc    ecx
1008c9b3:	84 c0                	test   al,al
1008c9b5:	75 f9                	jne    0x1008c9b0
1008c9b7:	2b ca                	sub    ecx,edx
1008c9b9:	6a 01                	push   0x1
1008c9bb:	83 f9 01             	cmp    ecx,0x1
1008c9be:	76 07                	jbe    0x1008c9c7
1008c9c0:	68 70 58 54 10       	push   0x10545870
1008c9c5:	eb 05                	jmp    0x1008c9cc
1008c9c7:	68 c0 95 14 10       	push   0x101495c0
1008c9cc:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
1008c9d2:	a3 dc 0e 55 10       	mov    ds:0x10550edc,eax
1008c9d7:	83 c4 08             	add    esp,0x8
1008c9da:	57                   	push   edi
1008c9db:	ff 15 d8 26 1b 10    	call   DWORD PTR ds:0x101b26d8
1008c9e1:	8b 0d b0 58 54 10    	mov    ecx,DWORD PTR ds:0x105458b0
1008c9e7:	83 f9 03             	cmp    ecx,0x3
1008c9ea:	75 0a                	jne    0x1008c9f6
1008c9ec:	85 c0                	test   eax,eax
1008c9ee:	0f 85 cb 02 00 00    	jne    0x1008ccbf
1008c9f4:	eb 12                	jmp    0x1008ca08
1008c9f6:	83 f9 06             	cmp    ecx,0x6
1008c9f9:	0f 84 a6 00 00 00    	je     0x1008caa5
1008c9ff:	83 f9 07             	cmp    ecx,0x7
1008ca02:	0f 84 9d 00 00 00    	je     0x1008caa5
1008ca08:	f3 0f 10 05 40 96 55 	movss  xmm0,DWORD PTR ds:0x10559640
1008ca0f:	10 
1008ca10:	f3 0f 10 0d 3c 96 55 	movss  xmm1,DWORD PTR ds:0x1055963c
1008ca17:	10 
1008ca18:	f3 0f 10 15 38 96 55 	movss  xmm2,DWORD PTR ds:0x10559638
1008ca1f:	10 
1008ca20:	f3 0f 11 05 98 0e 55 	movss  DWORD PTR ds:0x10550e98,xmm0
1008ca27:	10 
1008ca28:	f3 0f 11 05 10 06 55 	movss  DWORD PTR ds:0x10550610,xmm0
1008ca2f:	10 
1008ca30:	f3 0f 10 05 34 96 55 	movss  xmm0,DWORD PTR ds:0x10559634
1008ca37:	10 
1008ca38:	f3 0f 11 05 a4 0e 55 	movss  DWORD PTR ds:0x10550ea4,xmm0
1008ca3f:	10 
1008ca40:	f3 0f 11 05 1c 06 55 	movss  DWORD PTR ds:0x1055061c,xmm0
1008ca47:	10 
1008ca48:	f3 0f 10 05 2c 96 55 	movss  xmm0,DWORD PTR ds:0x1055962c
1008ca4f:	10 
1008ca50:	f3 0f 59 05 28 e4 13 	mulss  xmm0,DWORD PTR ds:0x1013e428
1008ca57:	10 
1008ca58:	f3 0f 11 0d 94 0e 55 	movss  DWORD PTR ds:0x10550e94,xmm1
1008ca5f:	10 
1008ca60:	f3 0f 11 0d 0c 06 55 	movss  DWORD PTR ds:0x1055060c,xmm1
1008ca67:	10 
1008ca68:	f3 0f 10 0d 30 96 55 	movss  xmm1,DWORD PTR ds:0x10559630
1008ca6f:	10 
1008ca70:	f3 0f 11 15 90 0e 55 	movss  DWORD PTR ds:0x10550e90,xmm2
1008ca77:	10 
1008ca78:	f3 0f 11 15 08 06 55 	movss  DWORD PTR ds:0x10550608,xmm2
1008ca7f:	10 
1008ca80:	f3 0f 11 0d a0 0e 55 	movss  DWORD PTR ds:0x10550ea0,xmm1
1008ca87:	10 
1008ca88:	f3 0f 11 0d 18 06 55 	movss  DWORD PTR ds:0x10550618,xmm1
1008ca8f:	10 
1008ca90:	f3 0f 11 05 9c 0e 55 	movss  DWORD PTR ds:0x10550e9c,xmm0
1008ca97:	10 
1008ca98:	f3 0f 11 05 14 06 55 	movss  DWORD PTR ds:0x10550614,xmm0
1008ca9f:	10 
1008caa0:	e9 1a 02 00 00       	jmp    0x1008ccbf
1008caa5:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
1008caab:	d8 0d 3c ef 13 10    	fmul   DWORD PTR ds:0x1013ef3c
1008cab1:	b9 68 01 00 00       	mov    ecx,0x168
1008cab6:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1008cab9:	f3 0f 2c 45 fc       	cvttss2si eax,DWORD PTR [ebp-0x4]
1008cabe:	99                   	cdq
1008cabf:	f7 f9                	idiv   ecx
1008cac1:	83 3d b0 58 54 10 07 	cmp    DWORD PTR ds:0x105458b0,0x7
1008cac8:	8b fa                	mov    edi,edx
1008caca:	75 08                	jne    0x1008cad4
1008cacc:	f3 0f 2c 3d 2c 96 55 	cvttss2si edi,DWORD PTR ds:0x1055962c
1008cad3:	10 
1008cad4:	83 3d c0 2b 54 10 00 	cmp    DWORD PTR ds:0x10542bc0,0x0
1008cadb:	74 34                	je     0x1008cb11
1008cadd:	80 3d b3 2b 54 10 00 	cmp    BYTE PTR ds:0x10542bb3,0x0
1008cae4:	74 2b                	je     0x1008cb11
1008cae6:	f3 0f 10 15 24 03 55 	movss  xmm2,DWORD PTR ds:0x10550324
1008caed:	10 
1008caee:	8d 45 e4             	lea    eax,[ebp-0x1c]
1008caf1:	f3 0f 10 0d 28 03 55 	movss  xmm1,DWORD PTR ds:0x10550328
1008caf8:	10 
1008caf9:	f3 0f 10 05 2c 03 55 	movss  xmm0,DWORD PTR ds:0x1055032c
1008cb00:	10 
1008cb01:	50                   	push   eax
1008cb02:	8d 45 d8             	lea    eax,[ebp-0x28]
1008cb05:	50                   	push   eax
1008cb06:	8d 45 f0             	lea    eax,[ebp-0x10]
1008cb09:	50                   	push   eax
1008cb0a:	68 3c 03 55 10       	push   0x1055033c
1008cb0f:	eb 29                	jmp    0x1008cb3a
1008cb11:	f3 0f 10 15 38 96 55 	movss  xmm2,DWORD PTR ds:0x10559638
1008cb18:	10 
1008cb19:	8d 45 e4             	lea    eax,[ebp-0x1c]
1008cb1c:	f3 0f 10 0d 3c 96 55 	movss  xmm1,DWORD PTR ds:0x1055963c
1008cb23:	10 
1008cb24:	f3 0f 10 05 40 96 55 	movss  xmm0,DWORD PTR ds:0x10559640
1008cb2b:	10 
1008cb2c:	50                   	push   eax
1008cb2d:	8d 45 d8             	lea    eax,[ebp-0x28]
1008cb30:	50                   	push   eax
1008cb31:	8d 45 f0             	lea    eax,[ebp-0x10]
1008cb34:	50                   	push   eax
1008cb35:	68 2c 96 55 10       	push   0x1055962c
1008cb3a:	f3 0f 11 15 90 0e 55 	movss  DWORD PTR ds:0x10550e90,xmm2
1008cb41:	10 
1008cb42:	f3 0f 11 0d 94 0e 55 	movss  DWORD PTR ds:0x10550e94,xmm1
1008cb49:	10 
1008cb4a:	f3 0f 11 05 98 0e 55 	movss  DWORD PTR ds:0x10550e98,xmm0
1008cb51:	10 
1008cb52:	f3 0f 11 15 08 06 55 	movss  DWORD PTR ds:0x10550608,xmm2
1008cb59:	10 
1008cb5a:	f3 0f 11 0d 0c 06 55 	movss  DWORD PTR ds:0x1055060c,xmm1
1008cb61:	10 
1008cb62:	f3 0f 11 05 10 06 55 	movss  DWORD PTR ds:0x10550610,xmm0
1008cb69:	10 
1008cb6a:	ff 15 68 26 1b 10    	call   DWORD PTR ds:0x101b2668
1008cb70:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
1008cb75:	83 c4 10             	add    esp,0x10
1008cb78:	83 3d b0 58 54 10 07 	cmp    DWORD PTR ds:0x105458b0,0x7
1008cb7f:	0f 85 a3 00 00 00    	jne    0x1008cc28
1008cb85:	f3 0f 10 0d 54 cd 14 	movss  xmm1,DWORD PTR ds:0x1014cd54
1008cb8c:	10 
1008cb8d:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008cb91:	f3 0f 10 15 2c 96 55 	movss  xmm2,DWORD PTR ds:0x1055962c
1008cb98:	10 
1008cb99:	f3 0f 11 15 9c 0e 55 	movss  DWORD PTR ds:0x10550e9c,xmm2
1008cba0:	10 
1008cba1:	f3 0f 58 05 08 06 55 	addss  xmm0,DWORD PTR ds:0x10550608
1008cba8:	10 
1008cba9:	f3 0f 11 15 14 06 55 	movss  DWORD PTR ds:0x10550614,xmm2
1008cbb0:	10 
1008cbb1:	f3 0f 11 05 90 0e 55 	movss  DWORD PTR ds:0x10550e90,xmm0
1008cbb8:	10 
1008cbb9:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
1008cbbe:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008cbc2:	f3 0f 58 05 0c 06 55 	addss  xmm0,DWORD PTR ds:0x1055060c
1008cbc9:	10 
1008cbca:	f3 0f 11 05 94 0e 55 	movss  DWORD PTR ds:0x10550e94,xmm0
1008cbd1:	10 
1008cbd2:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
1008cbd7:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008cbdb:	f3 0f 10 0d 30 96 55 	movss  xmm1,DWORD PTR ds:0x10559630
1008cbe2:	10 
1008cbe3:	f3 0f 58 0d 1c e4 13 	addss  xmm1,DWORD PTR ds:0x1013e41c
1008cbea:	10 
1008cbeb:	f3 0f 58 05 10 06 55 	addss  xmm0,DWORD PTR ds:0x10550610
1008cbf2:	10 
1008cbf3:	f3 0f 11 0d a0 0e 55 	movss  DWORD PTR ds:0x10550ea0,xmm1
1008cbfa:	10 
1008cbfb:	f3 0f 11 05 98 0e 55 	movss  DWORD PTR ds:0x10550e98,xmm0
1008cc02:	10 
1008cc03:	f3 0f 10 05 34 96 55 	movss  xmm0,DWORD PTR ds:0x10559634
1008cc0a:	10 
1008cc0b:	f3 0f 11 05 a4 0e 55 	movss  DWORD PTR ds:0x10550ea4,xmm0
1008cc12:	10 
1008cc13:	f3 0f 11 0d 18 06 55 	movss  DWORD PTR ds:0x10550618,xmm1
1008cc1a:	10 
1008cc1b:	f3 0f 11 05 1c 06 55 	movss  DWORD PTR ds:0x1055061c,xmm0
1008cc22:	10 
1008cc23:	e9 97 00 00 00       	jmp    0x1008ccbf
1008cc28:	66 0f 6e 0d fc 02 19 	movd   xmm1,DWORD PTR ds:0x101902fc
1008cc2f:	10 
1008cc30:	0f 5b c9             	cvtdq2ps xmm1,xmm1
1008cc33:	c7 05 a4 0e 55 10 00 	mov    DWORD PTR ds:0x10550ea4,0x0
1008cc3a:	00 00 00 
1008cc3d:	c7 05 1c 06 55 10 00 	mov    DWORD PTR ds:0x1055061c,0x0
1008cc44:	00 00 00 
1008cc47:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008cc4b:	f3 0f 58 05 08 06 55 	addss  xmm0,DWORD PTR ds:0x10550608
1008cc52:	10 
1008cc53:	f3 0f 11 05 90 0e 55 	movss  DWORD PTR ds:0x10550e90,xmm0
1008cc5a:	10 
1008cc5b:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
1008cc60:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008cc64:	f3 0f 58 05 0c 06 55 	addss  xmm0,DWORD PTR ds:0x1055060c
1008cc6b:	10 
1008cc6c:	f3 0f 11 05 94 0e 55 	movss  DWORD PTR ds:0x10550e94,xmm0
1008cc73:	10 
1008cc74:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
1008cc79:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008cc7d:	66 0f 6e 0d c8 27 1b 	movd   xmm1,DWORD PTR ds:0x101b27c8
1008cc84:	10 
1008cc85:	0f 5b c9             	cvtdq2ps xmm1,xmm1
1008cc88:	f3 0f 58 05 10 06 55 	addss  xmm0,DWORD PTR ds:0x10550610
1008cc8f:	10 
1008cc90:	f3 0f 11 0d 9c 0e 55 	movss  DWORD PTR ds:0x10550e9c,xmm1
1008cc97:	10 
1008cc98:	f3 0f 11 0d 14 06 55 	movss  DWORD PTR ds:0x10550614,xmm1
1008cc9f:	10 
1008cca0:	f3 0f 11 05 98 0e 55 	movss  DWORD PTR ds:0x10550e98,xmm0
1008cca7:	10 
1008cca8:	66 0f 6e c7          	movd   xmm0,edi
1008ccac:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1008ccaf:	f3 0f 11 05 a0 0e 55 	movss  DWORD PTR ds:0x10550ea0,xmm0
1008ccb6:	10 
1008ccb7:	f3 0f 11 05 18 06 55 	movss  DWORD PTR ds:0x10550618,xmm0
1008ccbe:	10 
1008ccbf:	c7 46 30 48 03 55 10 	mov    DWORD PTR [esi+0x30],0x10550348
1008ccc6:	bf 01 00 00 00       	mov    edi,0x1
1008cccb:	8b 0d b0 58 54 10    	mov    ecx,DWORD PTR ds:0x105458b0
1008ccd1:	83 f9 03             	cmp    ecx,0x3
1008ccd4:	75 1f                	jne    0x1008ccf5
1008ccd6:	b9 70 58 54 10       	mov    ecx,0x10545870
1008ccdb:	8d 51 01             	lea    edx,[ecx+0x1]
1008ccde:	66 90                	xchg   ax,ax
1008cce0:	8a 01                	mov    al,BYTE PTR [ecx]
1008cce2:	41                   	inc    ecx
1008cce3:	84 c0                	test   al,al
1008cce5:	75 f9                	jne    0x1008cce0
1008cce7:	2b ca                	sub    ecx,edx
1008cce9:	3b f9                	cmp    edi,ecx
1008cceb:	1b c0                	sbb    eax,eax
1008cced:	23 05 b4 58 54 10    	and    eax,DWORD PTR ds:0x105458b4
1008ccf3:	eb 0c                	jmp    0x1008cd01
1008ccf5:	33 c0                	xor    eax,eax
1008ccf7:	83 f9 06             	cmp    ecx,0x6
1008ccfa:	0f 44 05 f4 a3 18 10 	cmove  eax,DWORD PTR ds:0x1018a3f4
1008cd01:	a3 5c 06 55 10       	mov    ds:0x1055065c,eax
1008cd06:	8d 46 10             	lea    eax,[esi+0x10]
1008cd09:	50                   	push   eax
1008cd0a:	8d 46 08             	lea    eax,[esi+0x8]
1008cd0d:	50                   	push   eax
1008cd0e:	8d 46 20             	lea    eax,[esi+0x20]
1008cd11:	50                   	push   eax
1008cd12:	ff 15 d8 57 54 10    	call   DWORD PTR ds:0x105457d8
1008cd18:	8d 86 80 40 00 00    	lea    eax,[esi+0x4080]
1008cd1e:	50                   	push   eax
1008cd1f:	8d 86 74 40 00 00    	lea    eax,[esi+0x4074]
1008cd25:	50                   	push   eax
1008cd26:	8d 86 68 40 00 00    	lea    eax,[esi+0x4068]
1008cd2c:	50                   	push   eax
1008cd2d:	8d 86 8c 40 00 00    	lea    eax,[esi+0x408c]
1008cd33:	50                   	push   eax
1008cd34:	ff 15 e0 57 54 10    	call   DWORD PTR ds:0x105457e0
1008cd3a:	8d 86 64 40 00 00    	lea    eax,[esi+0x4064]
1008cd40:	50                   	push   eax
1008cd41:	8d 86 60 40 00 00    	lea    eax,[esi+0x4060]
1008cd47:	50                   	push   eax
1008cd48:	ff 15 ec 57 54 10    	call   DWORD PTR ds:0x105457ec
1008cd4e:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008cd51:	8b 80 94 0b 00 00    	mov    eax,DWORD PTR [eax+0xb94]
1008cd57:	50                   	push   eax
1008cd58:	89 46 34             	mov    DWORD PTR [esi+0x34],eax
1008cd5b:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
1008cd61:	50                   	push   eax
1008cd62:	89 46 44             	mov    DWORD PTR [esi+0x44],eax
1008cd65:	ff 15 3c 58 54 10    	call   DWORD PTR ds:0x1054583c
1008cd6b:	ff 76 34             	push   DWORD PTR [esi+0x34]
1008cd6e:	ff 15 40 58 54 10    	call   DWORD PTR ds:0x10545840
1008cd74:	a1 08 d5 4c 10       	mov    eax,ds:0x104cd508
1008cd79:	83 c4 30             	add    esp,0x30
1008cd7c:	0f 57 c9             	xorps  xmm1,xmm1
1008cd7f:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008cd84:	0f 2e c1             	ucomiss xmm0,xmm1
1008cd87:	9f                   	lahf
1008cd88:	f6 c4 44             	test   ah,0x44
1008cd8b:	7b 1a                	jnp    0x1008cda7
1008cd8d:	a1 38 d5 4c 10       	mov    eax,ds:0x104cd538
1008cd92:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008cd97:	0f 2e c1             	ucomiss xmm0,xmm1
1008cd9a:	9f                   	lahf
1008cd9b:	f6 c4 44             	test   ah,0x44
1008cd9e:	7b 07                	jnp    0x1008cda7
1008cda0:	8b ce                	mov    ecx,esi
1008cda2:	e8 d9 be fd ff       	call   0x10068c80
1008cda7:	8b 06                	mov    eax,DWORD PTR [esi]
1008cda9:	8b ce                	mov    ecx,esi
1008cdab:	6a 00                	push   0x0
1008cdad:	ff 50 14             	call   DWORD PTR [eax+0x14]
1008cdb0:	83 3d b0 58 54 10 03 	cmp    DWORD PTR ds:0x105458b0,0x3
1008cdb7:	75 65                	jne    0x1008ce1e
1008cdb9:	a1 78 d5 18 10       	mov    eax,ds:0x1018d578
1008cdbe:	85 c0                	test   eax,eax
1008cdc0:	74 5c                	je     0x1008ce1e
1008cdc2:	83 b8 9c 00 00 00 0f 	cmp    DWORD PTR [eax+0x9c],0xf
1008cdc9:	75 53                	jne    0x1008ce1e
1008cdcb:	8b 86 a0 40 00 00    	mov    eax,DWORD PTR [esi+0x40a0]
1008cdd1:	f3 0f 10 0d 28 e4 13 	movss  xmm1,DWORD PTR ds:0x1013e428
1008cdd8:	10 
1008cdd9:	6a 01                	push   0x1
1008cddb:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
1008cde0:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008cde4:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
1008cde9:	8b 86 a0 40 00 00    	mov    eax,DWORD PTR [esi+0x40a0]
1008cdef:	f3 0f 10 40 14       	movss  xmm0,DWORD PTR [eax+0x14]
1008cdf4:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008cdf8:	f3 0f 11 40 14       	movss  DWORD PTR [eax+0x14],xmm0
1008cdfd:	8b 86 a0 40 00 00    	mov    eax,DWORD PTR [esi+0x40a0]
1008ce03:	f3 0f 10 40 24       	movss  xmm0,DWORD PTR [eax+0x24]
1008ce08:	f3 0f 59 c1          	mulss  xmm0,xmm1
1008ce0c:	f3 0f 11 40 24       	movss  DWORD PTR [eax+0x24],xmm0
1008ce11:	a1 50 27 1b 10       	mov    eax,ds:0x101b2750
1008ce16:	8b 40 28             	mov    eax,DWORD PTR [eax+0x28]
1008ce19:	ff d0                	call   eax
1008ce1b:	83 c4 04             	add    esp,0x4
1008ce1e:	8b 8e 9c 40 00 00    	mov    ecx,DWORD PTR [esi+0x409c]
1008ce24:	ff 01                	inc    DWORD PTR [ecx]
1008ce26:	8b 8e 98 40 00 00    	mov    ecx,DWORD PTR [esi+0x4098]
1008ce2c:	ff 01                	inc    DWORD PTR [ecx]
1008ce2e:	8b 4e 44             	mov    ecx,DWORD PTR [esi+0x44]
1008ce31:	83 b9 cc 00 00 00 00 	cmp    DWORD PTR [ecx+0xcc],0x0
1008ce38:	0f 84 86 00 00 00    	je     0x1008cec4
1008ce3e:	8b 06                	mov    eax,DWORD PTR [esi]
1008ce40:	8b ce                	mov    ecx,esi
1008ce42:	ff 50 18             	call   DWORD PTR [eax+0x18]
1008ce45:	8b 06                	mov    eax,DWORD PTR [esi]
1008ce47:	8b ce                	mov    ecx,esi
1008ce49:	ff 50 20             	call   DWORD PTR [eax+0x20]
1008ce4c:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1008ce4f:	0f 57 c9             	xorps  xmm1,xmm1
1008ce52:	a3 60 58 54 10       	mov    ds:0x10545860,eax
1008ce57:	a1 08 d5 4c 10       	mov    eax,ds:0x104cd508
1008ce5c:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008ce61:	0f 2e c1             	ucomiss xmm0,xmm1
1008ce64:	9f                   	lahf
1008ce65:	f6 c4 44             	test   ah,0x44
1008ce68:	7b 29                	jnp    0x1008ce93
1008ce6a:	a1 38 d5 4c 10       	mov    eax,ds:0x104cd538
1008ce6f:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1008ce74:	0f 2e c1             	ucomiss xmm0,xmm1
1008ce77:	9f                   	lahf
1008ce78:	f6 c4 44             	test   ah,0x44
1008ce7b:	7b 16                	jnp    0x1008ce93
1008ce7d:	8b ce                	mov    ecx,esi
1008ce7f:	e8 4c aa fd ff       	call   0x100678d0
1008ce84:	8b 06                	mov    eax,DWORD PTR [esi]
1008ce86:	8b ce                	mov    ecx,esi
1008ce88:	ff 50 48             	call   DWORD PTR [eax+0x48]
1008ce8b:	8b c7                	mov    eax,edi
1008ce8d:	5f                   	pop    edi
1008ce8e:	5e                   	pop    esi
1008ce8f:	8b e5                	mov    esp,ebp
1008ce91:	5d                   	pop    ebp
1008ce92:	c3                   	ret
1008ce93:	8d 45 cc             	lea    eax,[ebp-0x34]
1008ce96:	89 45 c8             	mov    DWORD PTR [ebp-0x38],eax
1008ce99:	8d 45 b4             	lea    eax,[ebp-0x4c]
1008ce9c:	50                   	push   eax
1008ce9d:	ff 76 30             	push   DWORD PTR [esi+0x30]
1008cea0:	ff 15 08 58 54 10    	call   DWORD PTR ds:0x10545808
1008cea6:	8d 45 b4             	lea    eax,[ebp-0x4c]
1008cea9:	50                   	push   eax
1008ceaa:	ff 15 0c 58 54 10    	call   DWORD PTR ds:0x1054580c
1008ceb0:	8d 45 b4             	lea    eax,[ebp-0x4c]
1008ceb3:	50                   	push   eax
1008ceb4:	ff 15 10 58 54 10    	call   DWORD PTR ds:0x10545810
1008ceba:	8b 06                	mov    eax,DWORD PTR [esi]
1008cebc:	83 c4 10             	add    esp,0x10
1008cebf:	8b ce                	mov    ecx,esi
1008cec1:	ff 50 48             	call   DWORD PTR [eax+0x48]
1008cec4:	8b c7                	mov    eax,edi
1008cec6:	5f                   	pop    edi
1008cec7:	5e                   	pop    esi
1008cec8:	8b e5                	mov    esp,ebp
1008ceca:	5d                   	pop    ebp
1008cecb:	c3                   	ret
1008cecc:	33 c0                	xor    eax,eax
1008cece:	5e                   	pop    esi
1008cecf:	8b e5                	mov    esp,ebp
1008ced1:	5d                   	pop    ebp
1008ced2:	c3                   	ret
