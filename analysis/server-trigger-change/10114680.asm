
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10114680 <.text+0x113680>:
10114680:	55                   	push   ebp
10114681:	8b ec                	mov    ebp,esp
10114683:	51                   	push   ecx
10114684:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10114689:	53                   	push   ebx
1011468a:	8b d9                	mov    ebx,ecx
1011468c:	56                   	push   esi
1011468d:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10114693:	57                   	push   edi
10114694:	8b 53 04             	mov    edx,DWORD PTR [ebx+0x4]
10114697:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011469a:	57                   	push   edi
1011469b:	03 82 cc 01 00 00    	add    eax,DWORD PTR [edx+0x1cc]
101146a1:	50                   	push   eax
101146a2:	6a 00                	push   0x0
101146a4:	e8 57 3e 00 00       	call   0x10118500
101146a9:	8b f0                	mov    esi,eax
101146ab:	83 c4 0c             	add    esp,0xc
101146ae:	85 f6                	test   esi,esi
101146b0:	0f 84 9b 00 00 00    	je     0x10114751
101146b6:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
101146bc:	ba 8c 2d 1a 10       	mov    edx,0x101a2d8c
101146c1:	8b 89 98 00 00 00    	mov    ecx,DWORD PTR [ecx+0x98]
101146c7:	89 4d 08             	mov    DWORD PTR [ebp+0x8],ecx
101146ca:	03 8b ec 00 00 00    	add    ecx,DWORD PTR [ebx+0xec]
101146d0:	8a 01                	mov    al,BYTE PTR [ecx]
101146d2:	3a 02                	cmp    al,BYTE PTR [edx]
101146d4:	75 1a                	jne    0x101146f0
101146d6:	84 c0                	test   al,al
101146d8:	74 12                	je     0x101146ec
101146da:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
101146dd:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
101146e0:	75 0e                	jne    0x101146f0
101146e2:	83 c1 02             	add    ecx,0x2
101146e5:	83 c2 02             	add    edx,0x2
101146e8:	84 c0                	test   al,al
101146ea:	75 e4                	jne    0x101146d0
101146ec:	33 c0                	xor    eax,eax
101146ee:	eb 05                	jmp    0x101146f5
101146f0:	1b c0                	sbb    eax,eax
101146f2:	83 c8 01             	or     eax,0x1
101146f5:	85 c0                	test   eax,eax
101146f7:	75 37                	jne    0x10114730
101146f9:	85 ff                	test   edi,edi
101146fb:	74 14                	je     0x10114711
101146fd:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10114700:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10114703:	8b 80 d0 01 00 00    	mov    eax,DWORD PTR [eax+0x1d0]
10114709:	89 81 cc 01 00 00    	mov    DWORD PTR [ecx+0x1cc],eax
1011470f:	eb 2e                	jmp    0x1011473f
10114711:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10114714:	8b 80 d0 01 00 00    	mov    eax,DWORD PTR [eax+0x1d0]
1011471a:	03 45 08             	add    eax,DWORD PTR [ebp+0x8]
1011471d:	50                   	push   eax
1011471e:	68 9c 3d 1e 10       	push   0x101e3d9c
10114723:	6a 04                	push   0x4
10114725:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1011472b:	83 c4 0c             	add    esp,0xc
1011472e:	eb 0f                	jmp    0x1011473f
10114730:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10114733:	8b 8b ec 00 00 00    	mov    ecx,DWORD PTR [ebx+0xec]
10114739:	89 88 cc 01 00 00    	mov    DWORD PTR [eax+0x1cc],ecx
1011473f:	8b 06                	mov    eax,DWORD PTR [esi]
10114741:	8b ce                	mov    ecx,esi
10114743:	ff 50 78             	call   DWORD PTR [eax+0x78]
10114746:	85 c0                	test   eax,eax
10114748:	74 07                	je     0x10114751
1011474a:	c7 40 0c 00 00 00 00 	mov    DWORD PTR [eax+0xc],0x0
10114751:	5f                   	pop    edi
10114752:	5e                   	pop    esi
10114753:	5b                   	pop    ebx
10114754:	8b e5                	mov    esp,ebp
10114756:	5d                   	pop    ebp
10114757:	c2 10 00             	ret    0x10
