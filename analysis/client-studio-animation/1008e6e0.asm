
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008e6e0 <.text+0x8d6e0>:
1008e6e0:	55                   	push   ebp
1008e6e1:	8b ec                	mov    ebp,esp
1008e6e3:	8b 49 44             	mov    ecx,DWORD PTR [ecx+0x44]
1008e6e6:	53                   	push   ebx
1008e6e7:	8b 5d 0c             	mov    ebx,DWORD PTR [ebp+0xc]
1008e6ea:	56                   	push   esi
1008e6eb:	8b b1 b0 00 00 00    	mov    esi,DWORD PTR [ecx+0xb0]
1008e6f1:	8b 93 9c 00 00 00    	mov    edx,DWORD PTR [ebx+0x9c]
1008e6f7:	6b c2 68             	imul   eax,edx,0x68
1008e6fa:	03 f0                	add    esi,eax
1008e6fc:	03 f1                	add    esi,ecx
1008e6fe:	85 d2                	test   edx,edx
1008e700:	75 0e                	jne    0x1008e710
1008e702:	8b 46 64             	mov    eax,DWORD PTR [esi+0x64]
1008e705:	03 43 7c             	add    eax,DWORD PTR [ebx+0x7c]
1008e708:	5e                   	pop    esi
1008e709:	03 c1                	add    eax,ecx
1008e70b:	5b                   	pop    ebx
1008e70c:	5d                   	pop    ebp
1008e70d:	c2 08 00             	ret    0x8
1008e710:	57                   	push   edi
1008e711:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1008e714:	8b 7f 7c             	mov    edi,DWORD PTR [edi+0x7c]
1008e717:	85 ff                	test   edi,edi
1008e719:	75 1b                	jne    0x1008e736
1008e71b:	6a 04                	push   0x4
1008e71d:	6a 10                	push   0x10
1008e71f:	ff 15 b0 57 54 10    	call   DWORD PTR ds:0x105457b0
1008e725:	8b f8                	mov    edi,eax
1008e727:	83 c4 08             	add    esp,0x8
1008e72a:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1008e72d:	89 78 7c             	mov    DWORD PTR [eax+0x7c],edi
1008e730:	8b 93 9c 00 00 00    	mov    edx,DWORD PTR [ebx+0x9c]
1008e736:	8d 0c 97             	lea    ecx,[edi+edx*4]
1008e739:	51                   	push   ecx
1008e73a:	ff 15 b4 57 54 10    	call   DWORD PTR ds:0x105457b4
1008e740:	83 c4 04             	add    esp,0x4
1008e743:	85 c0                	test   eax,eax
1008e745:	75 23                	jne    0x1008e76a
1008e747:	83 c6 20             	add    esi,0x20
1008e74a:	56                   	push   esi
1008e74b:	68 78 16 15 10       	push   0x10151678
1008e750:	ff 15 ac 26 1b 10    	call   DWORD PTR ds:0x101b26ac
1008e756:	8b 83 9c 00 00 00    	mov    eax,DWORD PTR [ebx+0x9c]
1008e75c:	8d 04 87             	lea    eax,[edi+eax*4]
1008e75f:	50                   	push   eax
1008e760:	56                   	push   esi
1008e761:	ff 15 b8 57 54 10    	call   DWORD PTR ds:0x105457b8
1008e767:	83 c4 10             	add    esp,0x10
1008e76a:	8b 83 9c 00 00 00    	mov    eax,DWORD PTR [ebx+0x9c]
1008e770:	8b 04 87             	mov    eax,DWORD PTR [edi+eax*4]
1008e773:	03 43 7c             	add    eax,DWORD PTR [ebx+0x7c]
1008e776:	5f                   	pop    edi
1008e777:	5e                   	pop    esi
1008e778:	5b                   	pop    ebx
1008e779:	5d                   	pop    ebp
1008e77a:	c2 08 00             	ret    0x8
