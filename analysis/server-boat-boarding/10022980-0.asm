
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10022980 <.text+0x21980>:
10022980:	55                   	push   ebp
10022981:	8b ec                	mov    ebp,esp
10022983:	83 ec 0c             	sub    esp,0xc
10022986:	56                   	push   esi
10022987:	8b f1                	mov    esi,ecx
10022989:	83 be 18 01 00 00 00 	cmp    DWORD PTR [esi+0x118],0x0
10022990:	0f 84 7b 01 00 00    	je     0x10022b11
10022996:	8b 06                	mov    eax,DWORD PTR [esi]
10022998:	57                   	push   edi
10022999:	51                   	push   ecx
1002299a:	c7 86 80 00 00 00 90 	mov    DWORD PTR [esi+0x80],0x10022690
100229a1:	26 02 10 
100229a4:	c7 46 78 40 1c 02 10 	mov    DWORD PTR [esi+0x78],0x10021c40
100229ab:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100229b2:	ff 50 08             	call   DWORD PTR [eax+0x8]
100229b5:	68 e4 a6 1a 10       	push   0x101aa6e4
100229ba:	6a 00                	push   0x0
100229bc:	e8 9f 5a 0f 00       	call   0x10118460
100229c1:	8b 8e 18 01 00 00    	mov    ecx,DWORD PTR [esi+0x118]
100229c7:	8b f8                	mov    edi,eax
100229c9:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
100229cc:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100229d2:	6a 00                	push   0x0
100229d4:	ff 35 40 66 22 10    	push   DWORD PTR ds:0x10226640
100229da:	6a 01                	push   0x1
100229dc:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100229e2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100229e5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100229eb:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
100229f1:	50                   	push   eax
100229f2:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100229f8:	83 c4 20             	add    esp,0x20
100229fb:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10022a01:	85 ff                	test   edi,edi
10022a03:	74 15                	je     0x10022a1a
10022a05:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10022a08:	83 c0 08             	add    eax,0x8
10022a0b:	50                   	push   eax
10022a0c:	ff b6 18 01 00 00    	push   DWORD PTR [esi+0x118]
10022a12:	e8 c9 75 0f 00       	call   0x10119fe0
10022a17:	83 c4 08             	add    esp,0x8
10022a1a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10022a1d:	6a 64                	push   0x64
10022a1f:	6a 00                	push   0x0
10022a21:	83 ec 08             	sub    esp,0x8
10022a24:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10022a2b:	00 
10022a2c:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10022a33:	68 d0 a6 1a 10       	push   0x101aa6d0
10022a38:	6a 04                	push   0x4
10022a3a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10022a40:	e8 ab 9f 0d 00       	call   0x100fc9f0
10022a45:	8b 8e 18 01 00 00    	mov    ecx,DWORD PTR [esi+0x118]
10022a4b:	83 c4 1c             	add    esp,0x1c
10022a4e:	81 c1 80 03 00 00    	add    ecx,0x380
10022a54:	56                   	push   esi
10022a55:	e8 e6 4c ff ff       	call   0x10017740
10022a5a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10022a5d:	5f                   	pop    edi
10022a5e:	83 b8 50 02 00 00 00 	cmp    DWORD PTR [eax+0x250],0x0
10022a65:	75 30                	jne    0x10022a97
10022a67:	c7 80 50 02 00 00 01 	mov    DWORD PTR [eax+0x250],0x1
10022a6e:	00 00 00 
10022a71:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10022a76:	51                   	push   ecx
10022a77:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10022a7e:	b9 f4 a6 1a 10       	mov    ecx,0x101aa6f4
10022a83:	6a 01                	push   0x1
10022a85:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10022a8b:	51                   	push   ecx
10022a8c:	8b 8e 18 01 00 00    	mov    ecx,DWORD PTR [esi+0x118]
10022a92:	e8 29 7b 0c 00       	call   0x100ea5c0
10022a97:	6a 00                	push   0x0
10022a99:	68 ff 00 00 00       	push   0xff
10022a9e:	83 ec 08             	sub    esp,0x8
10022aa1:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
10022aa8:	8d 45 f4             	lea    eax,[ebp-0xc]
10022aab:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
10022ab2:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
10022ab9:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10022ac0:	00 
10022ac1:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10022ac8:	50                   	push   eax
10022ac9:	ff b6 18 01 00 00    	push   DWORD PTR [esi+0x118]
10022acf:	e8 2c 71 0f 00       	call   0x10119c00
10022ad4:	8b 86 18 01 00 00    	mov    eax,DWORD PTR [esi+0x118]
10022ada:	83 c4 18             	add    esp,0x18
10022add:	83 88 00 25 00 00 08 	or     DWORD PTR [eax+0x2500],0x8
10022ae4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10022ae7:	83 b8 54 02 00 00 00 	cmp    DWORD PTR [eax+0x254],0x0
10022aee:	75 21                	jne    0x10022b11
10022af0:	6a 00                	push   0x0
10022af2:	6a 05                	push   0x5
10022af4:	c7 80 54 02 00 00 01 	mov    DWORD PTR [eax+0x254],0x1
10022afb:	00 00 00 
10022afe:	68 00 a7 1a 10       	push   0x101aa700
10022b03:	ff b6 18 01 00 00    	push   DWORD PTR [esi+0x118]
10022b09:	e8 02 6d 0f 00       	call   0x10119810
10022b0e:	83 c4 10             	add    esp,0x10
10022b11:	5e                   	pop    esi
10022b12:	8b e5                	mov    esp,ebp
10022b14:	5d                   	pop    ebp
10022b15:	c3                   	ret
