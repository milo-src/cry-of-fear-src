
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008f620 <.text+0x8e620>:
1008f620:	55                   	push   ebp
1008f621:	8b ec                	mov    ebp,esp
1008f623:	56                   	push   esi
1008f624:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008f627:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008f62a:	85 f6                	test   esi,esi
1008f62c:	75 13                	jne    0x1008f641
1008f62e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1008f634:	85 c0                	test   eax,eax
1008f636:	74 06                	je     0x1008f63e
1008f638:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1008f63e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008f641:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1008f647:	85 c9                	test   ecx,ecx
1008f649:	74 07                	je     0x1008f652
1008f64b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1008f64e:	85 c0                	test   eax,eax
1008f650:	75 27                	jne    0x1008f679
1008f652:	68 dc 00 00 00       	push   0xdc
1008f657:	51                   	push   ecx
1008f658:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1008f65e:	83 c4 08             	add    esp,0x8
1008f661:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1008f664:	85 c0                	test   eax,eax
1008f666:	74 0c                	je     0x1008f674
1008f668:	c7 00 24 05 1c 10    	mov    DWORD PTR [eax],0x101c0524
1008f66e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008f671:	5e                   	pop    esi
1008f672:	5d                   	pop    ebp
1008f673:	c3                   	ret
1008f674:	33 c0                	xor    eax,eax
1008f676:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008f679:	5e                   	pop    esi
1008f67a:	5d                   	pop    ebp
1008f67b:	c3                   	ret
