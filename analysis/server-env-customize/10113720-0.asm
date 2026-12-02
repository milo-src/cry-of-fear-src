
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10113720 <.text+0x112720>:
10113720:	55                   	push   ebp
10113721:	8b ec                	mov    ebp,esp
10113723:	51                   	push   ecx
10113724:	56                   	push   esi
10113725:	8b f1                	mov    esi,ecx
10113727:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1011372a:	8b 91 cc 01 00 00    	mov    edx,DWORD PTR [ecx+0x1cc]
10113730:	85 d2                	test   edx,edx
10113732:	75 4b                	jne    0x1011377f
10113734:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10113737:	85 c0                	test   eax,eax
10113739:	74 10                	je     0x1011374b
1011373b:	ff 75 10             	push   DWORD PTR [ebp+0x10]
1011373e:	8b ce                	mov    ecx,esi
10113740:	50                   	push   eax
10113741:	e8 ba 57 ff ff       	call   0x10108f00
10113746:	e9 22 01 00 00       	jmp    0x1011386d
1011374b:	f6 81 a4 01 00 00 04 	test   BYTE PTR [ecx+0x1a4],0x4
10113752:	0f 84 15 01 00 00    	je     0x1011386d
10113758:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011375d:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
10113763:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
10113769:	51                   	push   ecx
1011376a:	68 fc 13 1e 10       	push   0x101e13fc
1011376f:	6a 01                	push   0x1
10113771:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10113777:	83 c4 0c             	add    esp,0xc
1011377a:	e9 ee 00 00 00       	jmp    0x1011386d
1011377f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10113784:	53                   	push   ebx
10113785:	57                   	push   edi
10113786:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10113789:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011378f:	03 c2                	add    eax,edx
10113791:	c7 45 fc 01 00 00 00 	mov    DWORD PTR [ebp-0x4],0x1
10113798:	50                   	push   eax
10113799:	6a 00                	push   0x0
1011379b:	e8 60 4d 00 00       	call   0x10118500
101137a0:	8b 5d 10             	mov    ebx,DWORD PTR [ebp+0x10]
101137a3:	8b f8                	mov    edi,eax
101137a5:	83 c4 0c             	add    esp,0xc
101137a8:	85 ff                	test   edi,edi
101137aa:	74 37                	je     0x101137e3
101137ac:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
101137b3:	53                   	push   ebx
101137b4:	57                   	push   edi
101137b5:	8b ce                	mov    ecx,esi
101137b7:	e8 44 57 ff ff       	call   0x10108f00
101137bc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101137c1:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
101137c4:	ff 75 08             	push   DWORD PTR [ebp+0x8]
101137c7:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
101137cd:	03 81 cc 01 00 00    	add    eax,DWORD PTR [ecx+0x1cc]
101137d3:	50                   	push   eax
101137d4:	57                   	push   edi
101137d5:	e8 26 4d 00 00       	call   0x10118500
101137da:	8b f8                	mov    edi,eax
101137dc:	83 c4 0c             	add    esp,0xc
101137df:	85 ff                	test   edi,edi
101137e1:	75 d0                	jne    0x101137b3
101137e3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
101137e8:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
101137eb:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
101137f1:	03 81 cc 01 00 00    	add    eax,DWORD PTR [ecx+0x1cc]
101137f7:	50                   	push   eax
101137f8:	6a 00                	push   0x0
101137fa:	e8 61 4c 00 00       	call   0x10118460
101137ff:	8b f8                	mov    edi,eax
10113801:	83 c4 08             	add    esp,0x8
10113804:	85 ff                	test   edi,edi
10113806:	74 2f                	je     0x10113837
10113808:	53                   	push   ebx
10113809:	57                   	push   edi
1011380a:	8b ce                	mov    ecx,esi
1011380c:	e8 ef 56 ff ff       	call   0x10108f00
10113811:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10113816:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10113819:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1011381f:	03 81 cc 01 00 00    	add    eax,DWORD PTR [ecx+0x1cc]
10113825:	50                   	push   eax
10113826:	57                   	push   edi
10113827:	e8 34 4c 00 00       	call   0x10118460
1011382c:	8b f8                	mov    edi,eax
1011382e:	83 c4 08             	add    esp,0x8
10113831:	85 ff                	test   edi,edi
10113833:	75 d3                	jne    0x10113808
10113835:	eb 34                	jmp    0x1011386b
10113837:	83 7d fc 00          	cmp    DWORD PTR [ebp-0x4],0x0
1011383b:	74 2e                	je     0x1011386b
1011383d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10113840:	f6 81 a4 01 00 00 04 	test   BYTE PTR [ecx+0x1a4],0x4
10113847:	74 22                	je     0x1011386b
10113849:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011384e:	8b 89 cc 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1cc]
10113854:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1011385a:	51                   	push   ecx
1011385b:	68 38 14 1e 10       	push   0x101e1438
10113860:	6a 01                	push   0x1
10113862:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10113868:	83 c4 0c             	add    esp,0xc
1011386b:	5f                   	pop    edi
1011386c:	5b                   	pop    ebx
1011386d:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10113870:	8b 81 a4 01 00 00    	mov    eax,DWORD PTR [ecx+0x1a4]
10113876:	a8 02                	test   al,0x2
10113878:	74 2f                	je     0x101138a9
1011387a:	a8 04                	test   al,0x4
1011387c:	74 22                	je     0x101138a0
1011387e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10113883:	8b 89 d0 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1d0]
10113889:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1011388f:	51                   	push   ecx
10113890:	68 90 14 1e 10       	push   0x101e1490
10113895:	6a 01                	push   0x1
10113897:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1011389d:	83 c4 0c             	add    esp,0xc
101138a0:	56                   	push   esi
101138a1:	e8 5a 60 00 00       	call   0x10119900
101138a6:	83 c4 04             	add    esp,0x4
101138a9:	5e                   	pop    esi
101138aa:	8b e5                	mov    esp,ebp
101138ac:	5d                   	pop    ebp
101138ad:	c2 10 00             	ret    0x10
