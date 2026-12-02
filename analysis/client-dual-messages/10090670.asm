
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10090670 <.text+0x8f670>:
10090670:	55                   	push   ebp
10090671:	8b ec                	mov    ebp,esp
10090673:	51                   	push   ecx
10090674:	53                   	push   ebx
10090675:	56                   	push   esi
10090676:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10090679:	ff 75 10             	push   DWORD PTR [ebp+0x10]
1009067c:	e8 cf 01 ff ff       	call   0x10080850
10090681:	83 c4 08             	add    esp,0x8
10090684:	e8 27 02 ff ff       	call   0x100808b0
10090689:	8b f0                	mov    esi,eax
1009068b:	ba c0 95 14 10       	mov    edx,0x101495c0
10090690:	b9 70 58 54 10       	mov    ecx,0x10545870
10090695:	8a 19                	mov    bl,BYTE PTR [ecx]
10090697:	3a 1a                	cmp    bl,BYTE PTR [edx]
10090699:	75 1a                	jne    0x100906b5
1009069b:	84 db                	test   bl,bl
1009069d:	74 12                	je     0x100906b1
1009069f:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100906a2:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
100906a5:	75 0e                	jne    0x100906b5
100906a7:	83 c1 02             	add    ecx,0x2
100906aa:	83 c2 02             	add    edx,0x2
100906ad:	84 c0                	test   al,al
100906af:	75 e4                	jne    0x10090695
100906b1:	33 c9                	xor    ecx,ecx
100906b3:	eb 05                	jmp    0x100906ba
100906b5:	1b c9                	sbb    ecx,ecx
100906b7:	83 c9 01             	or     ecx,0x1
100906ba:	8b c1                	mov    eax,ecx
100906bc:	f7 d8                	neg    eax
100906be:	1b c0                	sbb    eax,eax
100906c0:	83 e0 03             	and    eax,0x3
100906c3:	a3 b0 58 54 10       	mov    ds:0x105458b0,eax
100906c8:	33 c0                	xor    eax,eax
100906ca:	85 c9                	test   ecx,ecx
100906cc:	0f 94 c0             	sete   al
100906cf:	a3 6c 58 54 10       	mov    ds:0x1054586c,eax
100906d4:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
100906da:	6a 01                	push   0x1
100906dc:	68 70 58 54 10       	push   0x10545870
100906e1:	d9 1d 54 06 55 10    	fstp   DWORD PTR ds:0x10550654
100906e7:	89 35 24 06 55 10    	mov    DWORD PTR ds:0x10550624,esi
100906ed:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
100906f3:	50                   	push   eax
100906f4:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
100906fa:	69 ce b0 00 00 00    	imul   ecx,esi,0xb0
10090700:	83 c4 0c             	add    esp,0xc
10090703:	8b b0 a8 00 00 00    	mov    esi,DWORD PTR [eax+0xa8]
10090709:	03 f1                	add    esi,ecx
1009070b:	03 f0                	add    esi,eax
1009070d:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
10090713:	66 0f 6e 46 38       	movd   xmm0,DWORD PTR [esi+0x38]
10090718:	b8 01 00 00 00       	mov    eax,0x1
1009071d:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10090720:	f3 0f 5e 46 20       	divss  xmm0,DWORD PTR [esi+0x20]
10090725:	5e                   	pop    esi
10090726:	5b                   	pop    ebx
10090727:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1009072c:	d8 45 fc             	fadd   DWORD PTR [ebp-0x4]
1009072f:	d9 1d b8 58 54 10    	fstp   DWORD PTR ds:0x105458b8
10090735:	8b e5                	mov    esp,ebp
10090737:	5d                   	pop    ebp
10090738:	c3                   	ret
