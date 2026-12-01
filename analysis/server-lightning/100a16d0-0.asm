
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a16d0 <.text+0xa06d0>:
100a16d0:	55                   	push   ebp
100a16d1:	8b ec                	mov    ebp,esp
100a16d3:	83 ec 38             	sub    esp,0x38
100a16d6:	56                   	push   esi
100a16d7:	8b f1                	mov    esi,ecx
100a16d9:	51                   	push   ecx
100a16da:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100a16e1:	8b 06                	mov    eax,DWORD PTR [esi]
100a16e3:	ff 50 08             	call   DWORD PTR [eax+0x8]
100a16e6:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a16e9:	0f 57 c0             	xorps  xmm0,xmm0
100a16ec:	f3 0f 10 89 e4 01 00 	movss  xmm1,DWORD PTR [ecx+0x1e4]
100a16f3:	00 
100a16f4:	0f 2e c8             	ucomiss xmm1,xmm0
100a16f7:	9f                   	lahf
100a16f8:	f6 c4 44             	test   ah,0x44
100a16fb:	7b 2e                	jnp    0x100a172b
100a16fd:	8d 45 c8             	lea    eax,[ebp-0x38]
100a1700:	8b ce                	mov    ecx,esi
100a1702:	50                   	push   eax
100a1703:	6a 00                	push   0x0
100a1705:	6a 00                	push   0x0
100a1707:	e8 b4 33 ff ff       	call   0x10094ac0
100a170c:	50                   	push   eax
100a170d:	8b ce                	mov    ecx,esi
100a170f:	e8 fc 33 ff ff       	call   0x10094b10
100a1714:	50                   	push   eax
100a1715:	e8 e6 90 07 00       	call   0x1011a800
100a171a:	83 c4 14             	add    esp,0x14
100a171d:	8d 45 c8             	lea    eax,[ebp-0x38]
100a1720:	8b ce                	mov    ecx,esi
100a1722:	50                   	push   eax
100a1723:	e8 b8 0f ff ff       	call   0x100926e0
100a1728:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a172b:	83 b9 cc 01 00 00 00 	cmp    DWORD PTR [ecx+0x1cc],0x0
100a1732:	0f 84 8f 00 00 00    	je     0x100a17c7
100a1738:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a173d:	8b ce                	mov    ecx,esi
100a173f:	c7 80 84 00 00 00 01 	mov    DWORD PTR [eax+0x84],0x1
100a1746:	00 00 00 
100a1749:	8d 45 c8             	lea    eax,[ebp-0x38]
100a174c:	50                   	push   eax
100a174d:	6a 00                	push   0x0
100a174f:	6a 00                	push   0x0
100a1751:	e8 6a 33 ff ff       	call   0x10094ac0
100a1756:	50                   	push   eax
100a1757:	8b ce                	mov    ecx,esi
100a1759:	e8 b2 33 ff ff       	call   0x10094b10
100a175e:	50                   	push   eax
100a175f:	e8 9c 90 07 00       	call   0x1011a800
100a1764:	83 c4 14             	add    esp,0x14
100a1767:	8d 45 c8             	lea    eax,[ebp-0x38]
100a176a:	8b ce                	mov    ecx,esi
100a176c:	50                   	push   eax
100a176d:	e8 fe 35 ff ff       	call   0x10094d70
100a1772:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a1775:	85 c0                	test   eax,eax
100a1777:	74 44                	je     0x100a17bd
100a1779:	f7 81 a4 01 00 00 00 	test   DWORD PTR [ecx+0x1a4],0x80000
100a1780:	00 08 00 
100a1783:	75 42                	jne    0x100a17c7
100a1785:	51                   	push   ecx
100a1786:	8b 89 cc 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1cc]
100a178c:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100a1793:	6a 03                	push   0x3
100a1795:	56                   	push   esi
100a1796:	50                   	push   eax
100a1797:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100a179c:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100a17a2:	51                   	push   ecx
100a17a3:	e8 48 08 06 00       	call   0x10101ff0
100a17a8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a17ab:	83 c4 14             	add    esp,0x14
100a17ae:	81 88 a4 01 00 00 00 	or     DWORD PTR [eax+0x1a4],0x80000
100a17b5:	00 08 00 
100a17b8:	5e                   	pop    esi
100a17b9:	8b e5                	mov    esp,ebp
100a17bb:	5d                   	pop    ebp
100a17bc:	c3                   	ret
100a17bd:	81 a1 a4 01 00 00 ff 	and    DWORD PTR [ecx+0x1a4],0xfff7ffff
100a17c4:	ff f7 ff 
100a17c7:	5e                   	pop    esi
100a17c8:	8b e5                	mov    esp,ebp
100a17ca:	5d                   	pop    ebp
100a17cb:	c3                   	ret
