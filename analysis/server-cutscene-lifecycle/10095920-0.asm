
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10095920 <.text+0x94920>:
10095920:	55                   	push   ebp
10095921:	8b ec                	mov    ebp,esp
10095923:	53                   	push   ebx
10095924:	56                   	push   esi
10095925:	57                   	push   edi
10095926:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10095929:	8b f1                	mov    esi,ecx
1009592b:	b9 48 a0 1a 10       	mov    ecx,0x101aa048
10095930:	8b 5f 04             	mov    ebx,DWORD PTR [edi+0x4]
10095933:	8b c3                	mov    eax,ebx
10095935:	8a 10                	mov    dl,BYTE PTR [eax]
10095937:	3a 11                	cmp    dl,BYTE PTR [ecx]
10095939:	75 1a                	jne    0x10095955
1009593b:	84 d2                	test   dl,dl
1009593d:	74 12                	je     0x10095951
1009593f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10095942:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10095945:	75 0e                	jne    0x10095955
10095947:	83 c0 02             	add    eax,0x2
1009594a:	83 c1 02             	add    ecx,0x2
1009594d:	84 d2                	test   dl,dl
1009594f:	75 e4                	jne    0x10095935
10095951:	33 c0                	xor    eax,eax
10095953:	eb 05                	jmp    0x1009595a
10095955:	1b c0                	sbb    eax,eax
10095957:	83 c8 01             	or     eax,0x1
1009595a:	85 c0                	test   eax,eax
1009595c:	75 26                	jne    0x10095984
1009595e:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095961:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095967:	83 c4 04             	add    esp,0x4
1009596a:	89 86 6c 03 00 00    	mov    DWORD PTR [esi+0x36c],eax
10095970:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095977:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
1009597d:	5f                   	pop    edi
1009597e:	5e                   	pop    esi
1009597f:	5b                   	pop    ebx
10095980:	5d                   	pop    ebp
10095981:	c2 04 00             	ret    0x4
10095984:	b9 54 a0 1a 10       	mov    ecx,0x101aa054
10095989:	8b c3                	mov    eax,ebx
1009598b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
10095990:	8a 10                	mov    dl,BYTE PTR [eax]
10095992:	3a 11                	cmp    dl,BYTE PTR [ecx]
10095994:	75 1a                	jne    0x100959b0
10095996:	84 d2                	test   dl,dl
10095998:	74 12                	je     0x100959ac
1009599a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1009599d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100959a0:	75 0e                	jne    0x100959b0
100959a2:	83 c0 02             	add    eax,0x2
100959a5:	83 c1 02             	add    ecx,0x2
100959a8:	84 d2                	test   dl,dl
100959aa:	75 e4                	jne    0x10095990
100959ac:	33 c0                	xor    eax,eax
100959ae:	eb 05                	jmp    0x100959b5
100959b0:	1b c0                	sbb    eax,eax
100959b2:	83 c8 01             	or     eax,0x1
100959b5:	85 c0                	test   eax,eax
100959b7:	75 26                	jne    0x100959df
100959b9:	ff 77 08             	push   DWORD PTR [edi+0x8]
100959bc:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100959c2:	83 c4 04             	add    esp,0x4
100959c5:	89 86 70 03 00 00    	mov    DWORD PTR [esi+0x370],eax
100959cb:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
100959d2:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
100959d8:	5f                   	pop    edi
100959d9:	5e                   	pop    esi
100959da:	5b                   	pop    ebx
100959db:	5d                   	pop    ebp
100959dc:	c2 04 00             	ret    0x4
100959df:	b9 60 a0 1a 10       	mov    ecx,0x101aa060
100959e4:	8b c3                	mov    eax,ebx
100959e6:	8a 10                	mov    dl,BYTE PTR [eax]
100959e8:	3a 11                	cmp    dl,BYTE PTR [ecx]
100959ea:	75 1a                	jne    0x10095a06
100959ec:	84 d2                	test   dl,dl
100959ee:	74 12                	je     0x10095a02
100959f0:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100959f3:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100959f6:	75 0e                	jne    0x10095a06
100959f8:	83 c0 02             	add    eax,0x2
100959fb:	83 c1 02             	add    ecx,0x2
100959fe:	84 d2                	test   dl,dl
10095a00:	75 e4                	jne    0x100959e6
10095a02:	33 c0                	xor    eax,eax
10095a04:	eb 05                	jmp    0x10095a0b
10095a06:	1b c0                	sbb    eax,eax
10095a08:	83 c8 01             	or     eax,0x1
10095a0b:	85 c0                	test   eax,eax
10095a0d:	75 26                	jne    0x10095a35
10095a0f:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095a12:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095a18:	83 c4 04             	add    esp,0x4
10095a1b:	89 86 74 03 00 00    	mov    DWORD PTR [esi+0x374],eax
10095a21:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095a28:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095a2e:	5f                   	pop    edi
10095a2f:	5e                   	pop    esi
10095a30:	5b                   	pop    ebx
10095a31:	5d                   	pop    ebp
10095a32:	c2 04 00             	ret    0x4
10095a35:	68 6c a0 1a 10       	push   0x101aa06c
10095a3a:	53                   	push   ebx
10095a3b:	e8 60 51 f7 ff       	call   0x1000aba0
10095a40:	83 c4 08             	add    esp,0x8
10095a43:	85 c0                	test   eax,eax
10095a45:	74 26                	je     0x10095a6d
10095a47:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095a4a:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095a50:	83 c4 04             	add    esp,0x4
10095a53:	89 86 78 03 00 00    	mov    DWORD PTR [esi+0x378],eax
10095a59:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095a60:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095a66:	5f                   	pop    edi
10095a67:	5e                   	pop    esi
10095a68:	5b                   	pop    ebx
10095a69:	5d                   	pop    ebp
10095a6a:	c2 04 00             	ret    0x4
10095a6d:	68 78 a0 1a 10       	push   0x101aa078
10095a72:	53                   	push   ebx
10095a73:	e8 28 51 f7 ff       	call   0x1000aba0
10095a78:	83 c4 08             	add    esp,0x8
10095a7b:	85 c0                	test   eax,eax
10095a7d:	74 26                	je     0x10095aa5
10095a7f:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095a82:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095a88:	83 c4 04             	add    esp,0x4
10095a8b:	89 86 7c 03 00 00    	mov    DWORD PTR [esi+0x37c],eax
10095a91:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095a98:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095a9e:	5f                   	pop    edi
10095a9f:	5e                   	pop    esi
10095aa0:	5b                   	pop    ebx
10095aa1:	5d                   	pop    ebp
10095aa2:	c2 04 00             	ret    0x4
10095aa5:	68 84 a0 1a 10       	push   0x101aa084
10095aaa:	53                   	push   ebx
10095aab:	e8 f0 50 f7 ff       	call   0x1000aba0
10095ab0:	83 c4 08             	add    esp,0x8
10095ab3:	85 c0                	test   eax,eax
10095ab5:	74 26                	je     0x10095add
10095ab7:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095aba:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095ac0:	83 c4 04             	add    esp,0x4
10095ac3:	89 86 80 03 00 00    	mov    DWORD PTR [esi+0x380],eax
10095ac9:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095ad0:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095ad6:	5f                   	pop    edi
10095ad7:	5e                   	pop    esi
10095ad8:	5b                   	pop    ebx
10095ad9:	5d                   	pop    ebp
10095ada:	c2 04 00             	ret    0x4
10095add:	68 90 a0 1a 10       	push   0x101aa090
10095ae2:	53                   	push   ebx
10095ae3:	e8 b8 50 f7 ff       	call   0x1000aba0
10095ae8:	83 c4 08             	add    esp,0x8
10095aeb:	85 c0                	test   eax,eax
10095aed:	74 26                	je     0x10095b15
10095aef:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095af2:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095af8:	83 c4 04             	add    esp,0x4
10095afb:	89 86 84 03 00 00    	mov    DWORD PTR [esi+0x384],eax
10095b01:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095b08:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095b0e:	5f                   	pop    edi
10095b0f:	5e                   	pop    esi
10095b10:	5b                   	pop    ebx
10095b11:	5d                   	pop    ebp
10095b12:	c2 04 00             	ret    0x4
10095b15:	68 9c a0 1a 10       	push   0x101aa09c
10095b1a:	53                   	push   ebx
10095b1b:	e8 80 50 f7 ff       	call   0x1000aba0
10095b20:	83 c4 08             	add    esp,0x8
10095b23:	85 c0                	test   eax,eax
10095b25:	74 26                	je     0x10095b4d
10095b27:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095b2a:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095b30:	83 c4 04             	add    esp,0x4
10095b33:	89 86 88 03 00 00    	mov    DWORD PTR [esi+0x388],eax
10095b39:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095b40:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095b46:	5f                   	pop    edi
10095b47:	5e                   	pop    esi
10095b48:	5b                   	pop    ebx
10095b49:	5d                   	pop    ebp
10095b4a:	c2 04 00             	ret    0x4
10095b4d:	68 a8 a0 1a 10       	push   0x101aa0a8
10095b52:	53                   	push   ebx
10095b53:	e8 48 50 f7 ff       	call   0x1000aba0
10095b58:	83 c4 08             	add    esp,0x8
10095b5b:	85 c0                	test   eax,eax
10095b5d:	74 26                	je     0x10095b85
10095b5f:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095b62:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095b68:	83 c4 04             	add    esp,0x4
10095b6b:	89 86 8c 03 00 00    	mov    DWORD PTR [esi+0x38c],eax
10095b71:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095b78:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095b7e:	5f                   	pop    edi
10095b7f:	5e                   	pop    esi
10095b80:	5b                   	pop    ebx
10095b81:	5d                   	pop    ebp
10095b82:	c2 04 00             	ret    0x4
10095b85:	68 b4 a0 1a 10       	push   0x101aa0b4
10095b8a:	53                   	push   ebx
10095b8b:	e8 10 50 f7 ff       	call   0x1000aba0
10095b90:	83 c4 08             	add    esp,0x8
10095b93:	85 c0                	test   eax,eax
10095b95:	74 26                	je     0x10095bbd
10095b97:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095b9a:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095ba0:	83 c4 04             	add    esp,0x4
10095ba3:	89 86 90 03 00 00    	mov    DWORD PTR [esi+0x390],eax
10095ba9:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095bb0:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095bb6:	5f                   	pop    edi
10095bb7:	5e                   	pop    esi
10095bb8:	5b                   	pop    ebx
10095bb9:	5d                   	pop    ebp
10095bba:	c2 04 00             	ret    0x4
10095bbd:	68 c0 a0 1a 10       	push   0x101aa0c0
10095bc2:	53                   	push   ebx
10095bc3:	e8 d8 4f f7 ff       	call   0x1000aba0
10095bc8:	83 c4 08             	add    esp,0x8
10095bcb:	85 c0                	test   eax,eax
10095bcd:	74 26                	je     0x10095bf5
10095bcf:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095bd2:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095bd8:	83 c4 04             	add    esp,0x4
10095bdb:	89 86 94 03 00 00    	mov    DWORD PTR [esi+0x394],eax
10095be1:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095be8:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095bee:	5f                   	pop    edi
10095bef:	5e                   	pop    esi
10095bf0:	5b                   	pop    ebx
10095bf1:	5d                   	pop    ebp
10095bf2:	c2 04 00             	ret    0x4
10095bf5:	68 cc a0 1a 10       	push   0x101aa0cc
10095bfa:	53                   	push   ebx
10095bfb:	e8 a0 4f f7 ff       	call   0x1000aba0
10095c00:	83 c4 08             	add    esp,0x8
10095c03:	85 c0                	test   eax,eax
10095c05:	74 26                	je     0x10095c2d
10095c07:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095c0a:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095c10:	83 c4 04             	add    esp,0x4
10095c13:	89 86 98 03 00 00    	mov    DWORD PTR [esi+0x398],eax
10095c19:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095c20:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095c26:	5f                   	pop    edi
10095c27:	5e                   	pop    esi
10095c28:	5b                   	pop    ebx
10095c29:	5d                   	pop    ebp
10095c2a:	c2 04 00             	ret    0x4
10095c2d:	68 d8 a0 1a 10       	push   0x101aa0d8
10095c32:	53                   	push   ebx
10095c33:	e8 68 4f f7 ff       	call   0x1000aba0
10095c38:	83 c4 08             	add    esp,0x8
10095c3b:	85 c0                	test   eax,eax
10095c3d:	74 20                	je     0x10095c5f
10095c3f:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095c42:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095c48:	83 c4 04             	add    esp,0x4
10095c4b:	89 86 9c 03 00 00    	mov    DWORD PTR [esi+0x39c],eax
10095c51:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095c58:	5f                   	pop    edi
10095c59:	5e                   	pop    esi
10095c5a:	5b                   	pop    ebx
10095c5b:	5d                   	pop    ebp
10095c5c:	c2 04 00             	ret    0x4
10095c5f:	68 e4 a0 1a 10       	push   0x101aa0e4
10095c64:	53                   	push   ebx
10095c65:	e8 36 4f f7 ff       	call   0x1000aba0
10095c6a:	83 c4 08             	add    esp,0x8
10095c6d:	85 c0                	test   eax,eax
10095c6f:	74 26                	je     0x10095c97
10095c71:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095c74:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095c7a:	83 c4 04             	add    esp,0x4
10095c7d:	89 86 a0 03 00 00    	mov    DWORD PTR [esi+0x3a0],eax
10095c83:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095c8a:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095c90:	5f                   	pop    edi
10095c91:	5e                   	pop    esi
10095c92:	5b                   	pop    ebx
10095c93:	5d                   	pop    ebp
10095c94:	c2 04 00             	ret    0x4
10095c97:	68 f0 a0 1a 10       	push   0x101aa0f0
10095c9c:	53                   	push   ebx
10095c9d:	e8 fe 4e f7 ff       	call   0x1000aba0
10095ca2:	83 c4 08             	add    esp,0x8
10095ca5:	85 c0                	test   eax,eax
10095ca7:	74 26                	je     0x10095ccf
10095ca9:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095cac:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095cb2:	83 c4 04             	add    esp,0x4
10095cb5:	89 86 a4 03 00 00    	mov    DWORD PTR [esi+0x3a4],eax
10095cbb:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095cc2:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095cc8:	5f                   	pop    edi
10095cc9:	5e                   	pop    esi
10095cca:	5b                   	pop    ebx
10095ccb:	5d                   	pop    ebp
10095ccc:	c2 04 00             	ret    0x4
10095ccf:	68 fc a0 1a 10       	push   0x101aa0fc
10095cd4:	53                   	push   ebx
10095cd5:	e8 c6 4e f7 ff       	call   0x1000aba0
10095cda:	83 c4 08             	add    esp,0x8
10095cdd:	85 c0                	test   eax,eax
10095cdf:	74 26                	je     0x10095d07
10095ce1:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095ce4:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095cea:	83 c4 04             	add    esp,0x4
10095ced:	89 86 a8 03 00 00    	mov    DWORD PTR [esi+0x3a8],eax
10095cf3:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095cfa:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095d00:	5f                   	pop    edi
10095d01:	5e                   	pop    esi
10095d02:	5b                   	pop    ebx
10095d03:	5d                   	pop    ebp
10095d04:	c2 04 00             	ret    0x4
10095d07:	68 68 c9 1a 10       	push   0x101ac968
10095d0c:	53                   	push   ebx
10095d0d:	e8 8e 4e f7 ff       	call   0x1000aba0
10095d12:	83 c4 08             	add    esp,0x8
10095d15:	85 c0                	test   eax,eax
10095d17:	74 26                	je     0x10095d3f
10095d19:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095d1c:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095d22:	83 c4 04             	add    esp,0x4
10095d25:	89 86 ac 03 00 00    	mov    DWORD PTR [esi+0x3ac],eax
10095d2b:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095d32:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095d38:	5f                   	pop    edi
10095d39:	5e                   	pop    esi
10095d3a:	5b                   	pop    ebx
10095d3b:	5d                   	pop    ebp
10095d3c:	c2 04 00             	ret    0x4
10095d3f:	68 74 c9 1a 10       	push   0x101ac974
10095d44:	53                   	push   ebx
10095d45:	e8 56 4e f7 ff       	call   0x1000aba0
10095d4a:	83 c4 08             	add    esp,0x8
10095d4d:	85 c0                	test   eax,eax
10095d4f:	74 26                	je     0x10095d77
10095d51:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095d54:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095d5a:	83 c4 04             	add    esp,0x4
10095d5d:	89 86 b0 03 00 00    	mov    DWORD PTR [esi+0x3b0],eax
10095d63:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095d6a:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095d70:	5f                   	pop    edi
10095d71:	5e                   	pop    esi
10095d72:	5b                   	pop    ebx
10095d73:	5d                   	pop    ebp
10095d74:	c2 04 00             	ret    0x4
10095d77:	68 80 c9 1a 10       	push   0x101ac980
10095d7c:	53                   	push   ebx
10095d7d:	e8 1e 4e f7 ff       	call   0x1000aba0
10095d82:	83 c4 08             	add    esp,0x8
10095d85:	85 c0                	test   eax,eax
10095d87:	74 26                	je     0x10095daf
10095d89:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095d8c:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095d92:	83 c4 04             	add    esp,0x4
10095d95:	89 86 b4 03 00 00    	mov    DWORD PTR [esi+0x3b4],eax
10095d9b:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095da2:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095da8:	5f                   	pop    edi
10095da9:	5e                   	pop    esi
10095daa:	5b                   	pop    ebx
10095dab:	5d                   	pop    ebp
10095dac:	c2 04 00             	ret    0x4
10095daf:	68 8c c9 1a 10       	push   0x101ac98c
10095db4:	53                   	push   ebx
10095db5:	e8 e6 4d f7 ff       	call   0x1000aba0
10095dba:	83 c4 08             	add    esp,0x8
10095dbd:	85 c0                	test   eax,eax
10095dbf:	74 26                	je     0x10095de7
10095dc1:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095dc4:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095dca:	83 c4 04             	add    esp,0x4
10095dcd:	89 86 b8 03 00 00    	mov    DWORD PTR [esi+0x3b8],eax
10095dd3:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095dda:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095de0:	5f                   	pop    edi
10095de1:	5e                   	pop    esi
10095de2:	5b                   	pop    ebx
10095de3:	5d                   	pop    ebp
10095de4:	c2 04 00             	ret    0x4
10095de7:	68 98 c9 1a 10       	push   0x101ac998
10095dec:	53                   	push   ebx
10095ded:	e8 ae 4d f7 ff       	call   0x1000aba0
10095df2:	83 c4 08             	add    esp,0x8
10095df5:	85 c0                	test   eax,eax
10095df7:	74 26                	je     0x10095e1f
10095df9:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095dfc:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095e02:	83 c4 04             	add    esp,0x4
10095e05:	89 86 bc 03 00 00    	mov    DWORD PTR [esi+0x3bc],eax
10095e0b:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095e12:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095e18:	5f                   	pop    edi
10095e19:	5e                   	pop    esi
10095e1a:	5b                   	pop    ebx
10095e1b:	5d                   	pop    ebp
10095e1c:	c2 04 00             	ret    0x4
10095e1f:	68 a4 c9 1a 10       	push   0x101ac9a4
10095e24:	53                   	push   ebx
10095e25:	e8 76 4d f7 ff       	call   0x1000aba0
10095e2a:	83 c4 08             	add    esp,0x8
10095e2d:	85 c0                	test   eax,eax
10095e2f:	74 26                	je     0x10095e57
10095e31:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095e34:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095e3a:	83 c4 04             	add    esp,0x4
10095e3d:	89 86 c0 03 00 00    	mov    DWORD PTR [esi+0x3c0],eax
10095e43:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095e4a:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095e50:	5f                   	pop    edi
10095e51:	5e                   	pop    esi
10095e52:	5b                   	pop    ebx
10095e53:	5d                   	pop    ebp
10095e54:	c2 04 00             	ret    0x4
10095e57:	68 b0 c9 1a 10       	push   0x101ac9b0
10095e5c:	53                   	push   ebx
10095e5d:	e8 3e 4d f7 ff       	call   0x1000aba0
10095e62:	83 c4 08             	add    esp,0x8
10095e65:	85 c0                	test   eax,eax
10095e67:	74 26                	je     0x10095e8f
10095e69:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095e6c:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095e72:	83 c4 04             	add    esp,0x4
10095e75:	89 86 c4 03 00 00    	mov    DWORD PTR [esi+0x3c4],eax
10095e7b:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095e82:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095e88:	5f                   	pop    edi
10095e89:	5e                   	pop    esi
10095e8a:	5b                   	pop    ebx
10095e8b:	5d                   	pop    ebp
10095e8c:	c2 04 00             	ret    0x4
10095e8f:	68 bc c9 1a 10       	push   0x101ac9bc
10095e94:	53                   	push   ebx
10095e95:	e8 06 4d f7 ff       	call   0x1000aba0
10095e9a:	83 c4 08             	add    esp,0x8
10095e9d:	85 c0                	test   eax,eax
10095e9f:	74 26                	je     0x10095ec7
10095ea1:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095ea4:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095eaa:	83 c4 04             	add    esp,0x4
10095ead:	89 86 c8 03 00 00    	mov    DWORD PTR [esi+0x3c8],eax
10095eb3:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095eba:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095ec0:	5f                   	pop    edi
10095ec1:	5e                   	pop    esi
10095ec2:	5b                   	pop    ebx
10095ec3:	5d                   	pop    ebp
10095ec4:	c2 04 00             	ret    0x4
10095ec7:	68 c8 c9 1a 10       	push   0x101ac9c8
10095ecc:	53                   	push   ebx
10095ecd:	e8 ce 4c f7 ff       	call   0x1000aba0
10095ed2:	83 c4 08             	add    esp,0x8
10095ed5:	85 c0                	test   eax,eax
10095ed7:	74 26                	je     0x10095eff
10095ed9:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095edc:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095ee2:	83 c4 04             	add    esp,0x4
10095ee5:	89 86 cc 03 00 00    	mov    DWORD PTR [esi+0x3cc],eax
10095eeb:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095ef2:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095ef8:	5f                   	pop    edi
10095ef9:	5e                   	pop    esi
10095efa:	5b                   	pop    ebx
10095efb:	5d                   	pop    ebp
10095efc:	c2 04 00             	ret    0x4
10095eff:	68 d4 c9 1a 10       	push   0x101ac9d4
10095f04:	53                   	push   ebx
10095f05:	e8 96 4c f7 ff       	call   0x1000aba0
10095f0a:	83 c4 08             	add    esp,0x8
10095f0d:	85 c0                	test   eax,eax
10095f0f:	74 26                	je     0x10095f37
10095f11:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095f14:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095f1a:	83 c4 04             	add    esp,0x4
10095f1d:	89 86 d0 03 00 00    	mov    DWORD PTR [esi+0x3d0],eax
10095f23:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095f2a:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095f30:	5f                   	pop    edi
10095f31:	5e                   	pop    esi
10095f32:	5b                   	pop    ebx
10095f33:	5d                   	pop    ebp
10095f34:	c2 04 00             	ret    0x4
10095f37:	68 e0 c9 1a 10       	push   0x101ac9e0
10095f3c:	53                   	push   ebx
10095f3d:	e8 5e 4c f7 ff       	call   0x1000aba0
10095f42:	83 c4 08             	add    esp,0x8
10095f45:	85 c0                	test   eax,eax
10095f47:	74 26                	je     0x10095f6f
10095f49:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095f4c:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095f52:	83 c4 04             	add    esp,0x4
10095f55:	89 86 d4 03 00 00    	mov    DWORD PTR [esi+0x3d4],eax
10095f5b:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095f62:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095f68:	5f                   	pop    edi
10095f69:	5e                   	pop    esi
10095f6a:	5b                   	pop    ebx
10095f6b:	5d                   	pop    ebp
10095f6c:	c2 04 00             	ret    0x4
10095f6f:	68 ec c9 1a 10       	push   0x101ac9ec
10095f74:	53                   	push   ebx
10095f75:	e8 26 4c f7 ff       	call   0x1000aba0
10095f7a:	83 c4 08             	add    esp,0x8
10095f7d:	85 c0                	test   eax,eax
10095f7f:	74 26                	je     0x10095fa7
10095f81:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095f84:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095f8a:	83 c4 04             	add    esp,0x4
10095f8d:	89 86 d8 03 00 00    	mov    DWORD PTR [esi+0x3d8],eax
10095f93:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095f9a:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095fa0:	5f                   	pop    edi
10095fa1:	5e                   	pop    esi
10095fa2:	5b                   	pop    ebx
10095fa3:	5d                   	pop    ebp
10095fa4:	c2 04 00             	ret    0x4
10095fa7:	68 f8 c9 1a 10       	push   0x101ac9f8
10095fac:	53                   	push   ebx
10095fad:	e8 ee 4b f7 ff       	call   0x1000aba0
10095fb2:	83 c4 08             	add    esp,0x8
10095fb5:	85 c0                	test   eax,eax
10095fb7:	74 26                	je     0x10095fdf
10095fb9:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095fbc:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095fc2:	83 c4 04             	add    esp,0x4
10095fc5:	89 86 dc 03 00 00    	mov    DWORD PTR [esi+0x3dc],eax
10095fcb:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
10095fd2:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10095fd8:	5f                   	pop    edi
10095fd9:	5e                   	pop    esi
10095fda:	5b                   	pop    ebx
10095fdb:	5d                   	pop    ebp
10095fdc:	c2 04 00             	ret    0x4
10095fdf:	68 04 ca 1a 10       	push   0x101aca04
10095fe4:	53                   	push   ebx
10095fe5:	e8 b6 4b f7 ff       	call   0x1000aba0
10095fea:	83 c4 08             	add    esp,0x8
10095fed:	85 c0                	test   eax,eax
10095fef:	74 26                	je     0x10096017
10095ff1:	ff 77 08             	push   DWORD PTR [edi+0x8]
10095ff4:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10095ffa:	83 c4 04             	add    esp,0x4
10095ffd:	89 86 e0 03 00 00    	mov    DWORD PTR [esi+0x3e0],eax
10096003:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1009600a:	ff 86 ec 03 00 00    	inc    DWORD PTR [esi+0x3ec]
10096010:	5f                   	pop    edi
10096011:	5e                   	pop    esi
10096012:	5b                   	pop    ebx
10096013:	5d                   	pop    ebp
10096014:	c2 04 00             	ret    0x4
10096017:	57                   	push   edi
10096018:	8b ce                	mov    ecx,esi
1009601a:	e8 81 7b f7 ff       	call   0x1000dba0
1009601f:	5f                   	pop    edi
10096020:	5e                   	pop    esi
10096021:	5b                   	pop    ebx
10096022:	5d                   	pop    ebp
10096023:	c2 04 00             	ret    0x4
