
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002b7a0 <.text+0x2a7a0>:
1002b7a0:	55                   	push   ebp
1002b7a1:	8b ec                	mov    ebp,esp
1002b7a3:	53                   	push   ebx
1002b7a4:	56                   	push   esi
1002b7a5:	57                   	push   edi
1002b7a6:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1002b7a9:	8b f1                	mov    esi,ecx
1002b7ab:	b9 48 a0 1a 10       	mov    ecx,0x101aa048
1002b7b0:	8b 5f 04             	mov    ebx,DWORD PTR [edi+0x4]
1002b7b3:	8b c3                	mov    eax,ebx
1002b7b5:	8a 10                	mov    dl,BYTE PTR [eax]
1002b7b7:	3a 11                	cmp    dl,BYTE PTR [ecx]
1002b7b9:	75 1a                	jne    0x1002b7d5
1002b7bb:	84 d2                	test   dl,dl
1002b7bd:	74 12                	je     0x1002b7d1
1002b7bf:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1002b7c2:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1002b7c5:	75 0e                	jne    0x1002b7d5
1002b7c7:	83 c0 02             	add    eax,0x2
1002b7ca:	83 c1 02             	add    ecx,0x2
1002b7cd:	84 d2                	test   dl,dl
1002b7cf:	75 e4                	jne    0x1002b7b5
1002b7d1:	33 c0                	xor    eax,eax
1002b7d3:	eb 05                	jmp    0x1002b7da
1002b7d5:	1b c0                	sbb    eax,eax
1002b7d7:	83 c8 01             	or     eax,0x1
1002b7da:	85 c0                	test   eax,eax
1002b7dc:	75 26                	jne    0x1002b804
1002b7de:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002b7e1:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002b7e7:	83 c4 04             	add    esp,0x4
1002b7ea:	89 86 08 01 00 00    	mov    DWORD PTR [esi+0x108],eax
1002b7f0:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002b7f7:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002b7fd:	5f                   	pop    edi
1002b7fe:	5e                   	pop    esi
1002b7ff:	5b                   	pop    ebx
1002b800:	5d                   	pop    ebp
1002b801:	c2 04 00             	ret    0x4
1002b804:	b9 54 a0 1a 10       	mov    ecx,0x101aa054
1002b809:	8b c3                	mov    eax,ebx
1002b80b:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
1002b810:	8a 10                	mov    dl,BYTE PTR [eax]
1002b812:	3a 11                	cmp    dl,BYTE PTR [ecx]
1002b814:	75 1a                	jne    0x1002b830
1002b816:	84 d2                	test   dl,dl
1002b818:	74 12                	je     0x1002b82c
1002b81a:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1002b81d:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1002b820:	75 0e                	jne    0x1002b830
1002b822:	83 c0 02             	add    eax,0x2
1002b825:	83 c1 02             	add    ecx,0x2
1002b828:	84 d2                	test   dl,dl
1002b82a:	75 e4                	jne    0x1002b810
1002b82c:	33 c0                	xor    eax,eax
1002b82e:	eb 05                	jmp    0x1002b835
1002b830:	1b c0                	sbb    eax,eax
1002b832:	83 c8 01             	or     eax,0x1
1002b835:	85 c0                	test   eax,eax
1002b837:	75 26                	jne    0x1002b85f
1002b839:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002b83c:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002b842:	83 c4 04             	add    esp,0x4
1002b845:	89 86 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],eax
1002b84b:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002b852:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002b858:	5f                   	pop    edi
1002b859:	5e                   	pop    esi
1002b85a:	5b                   	pop    ebx
1002b85b:	5d                   	pop    ebp
1002b85c:	c2 04 00             	ret    0x4
1002b85f:	b9 60 a0 1a 10       	mov    ecx,0x101aa060
1002b864:	8b c3                	mov    eax,ebx
1002b866:	8a 10                	mov    dl,BYTE PTR [eax]
1002b868:	3a 11                	cmp    dl,BYTE PTR [ecx]
1002b86a:	75 1a                	jne    0x1002b886
1002b86c:	84 d2                	test   dl,dl
1002b86e:	74 12                	je     0x1002b882
1002b870:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1002b873:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1002b876:	75 0e                	jne    0x1002b886
1002b878:	83 c0 02             	add    eax,0x2
1002b87b:	83 c1 02             	add    ecx,0x2
1002b87e:	84 d2                	test   dl,dl
1002b880:	75 e4                	jne    0x1002b866
1002b882:	33 c0                	xor    eax,eax
1002b884:	eb 05                	jmp    0x1002b88b
1002b886:	1b c0                	sbb    eax,eax
1002b888:	83 c8 01             	or     eax,0x1
1002b88b:	85 c0                	test   eax,eax
1002b88d:	75 26                	jne    0x1002b8b5
1002b88f:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002b892:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002b898:	83 c4 04             	add    esp,0x4
1002b89b:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
1002b8a1:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002b8a8:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002b8ae:	5f                   	pop    edi
1002b8af:	5e                   	pop    esi
1002b8b0:	5b                   	pop    ebx
1002b8b1:	5d                   	pop    ebp
1002b8b2:	c2 04 00             	ret    0x4
1002b8b5:	68 6c a0 1a 10       	push   0x101aa06c
1002b8ba:	53                   	push   ebx
1002b8bb:	e8 e0 f2 fd ff       	call   0x1000aba0
1002b8c0:	83 c4 08             	add    esp,0x8
1002b8c3:	85 c0                	test   eax,eax
1002b8c5:	74 26                	je     0x1002b8ed
1002b8c7:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002b8ca:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002b8d0:	83 c4 04             	add    esp,0x4
1002b8d3:	89 86 14 01 00 00    	mov    DWORD PTR [esi+0x114],eax
1002b8d9:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002b8e0:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002b8e6:	5f                   	pop    edi
1002b8e7:	5e                   	pop    esi
1002b8e8:	5b                   	pop    ebx
1002b8e9:	5d                   	pop    ebp
1002b8ea:	c2 04 00             	ret    0x4
1002b8ed:	68 78 a0 1a 10       	push   0x101aa078
1002b8f2:	53                   	push   ebx
1002b8f3:	e8 a8 f2 fd ff       	call   0x1000aba0
1002b8f8:	83 c4 08             	add    esp,0x8
1002b8fb:	85 c0                	test   eax,eax
1002b8fd:	74 26                	je     0x1002b925
1002b8ff:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002b902:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002b908:	83 c4 04             	add    esp,0x4
1002b90b:	89 86 18 01 00 00    	mov    DWORD PTR [esi+0x118],eax
1002b911:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002b918:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002b91e:	5f                   	pop    edi
1002b91f:	5e                   	pop    esi
1002b920:	5b                   	pop    ebx
1002b921:	5d                   	pop    ebp
1002b922:	c2 04 00             	ret    0x4
1002b925:	68 84 a0 1a 10       	push   0x101aa084
1002b92a:	53                   	push   ebx
1002b92b:	e8 70 f2 fd ff       	call   0x1000aba0
1002b930:	83 c4 08             	add    esp,0x8
1002b933:	85 c0                	test   eax,eax
1002b935:	74 26                	je     0x1002b95d
1002b937:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002b93a:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002b940:	83 c4 04             	add    esp,0x4
1002b943:	89 86 1c 01 00 00    	mov    DWORD PTR [esi+0x11c],eax
1002b949:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002b950:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002b956:	5f                   	pop    edi
1002b957:	5e                   	pop    esi
1002b958:	5b                   	pop    ebx
1002b959:	5d                   	pop    ebp
1002b95a:	c2 04 00             	ret    0x4
1002b95d:	68 90 a0 1a 10       	push   0x101aa090
1002b962:	53                   	push   ebx
1002b963:	e8 38 f2 fd ff       	call   0x1000aba0
1002b968:	83 c4 08             	add    esp,0x8
1002b96b:	85 c0                	test   eax,eax
1002b96d:	74 26                	je     0x1002b995
1002b96f:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002b972:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002b978:	83 c4 04             	add    esp,0x4
1002b97b:	89 86 20 01 00 00    	mov    DWORD PTR [esi+0x120],eax
1002b981:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002b988:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002b98e:	5f                   	pop    edi
1002b98f:	5e                   	pop    esi
1002b990:	5b                   	pop    ebx
1002b991:	5d                   	pop    ebp
1002b992:	c2 04 00             	ret    0x4
1002b995:	68 9c a0 1a 10       	push   0x101aa09c
1002b99a:	53                   	push   ebx
1002b99b:	e8 00 f2 fd ff       	call   0x1000aba0
1002b9a0:	83 c4 08             	add    esp,0x8
1002b9a3:	85 c0                	test   eax,eax
1002b9a5:	74 26                	je     0x1002b9cd
1002b9a7:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002b9aa:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002b9b0:	83 c4 04             	add    esp,0x4
1002b9b3:	89 86 24 01 00 00    	mov    DWORD PTR [esi+0x124],eax
1002b9b9:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002b9c0:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002b9c6:	5f                   	pop    edi
1002b9c7:	5e                   	pop    esi
1002b9c8:	5b                   	pop    ebx
1002b9c9:	5d                   	pop    ebp
1002b9ca:	c2 04 00             	ret    0x4
1002b9cd:	68 a8 a0 1a 10       	push   0x101aa0a8
1002b9d2:	53                   	push   ebx
1002b9d3:	e8 c8 f1 fd ff       	call   0x1000aba0
1002b9d8:	83 c4 08             	add    esp,0x8
1002b9db:	85 c0                	test   eax,eax
1002b9dd:	74 26                	je     0x1002ba05
1002b9df:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002b9e2:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002b9e8:	83 c4 04             	add    esp,0x4
1002b9eb:	89 86 28 01 00 00    	mov    DWORD PTR [esi+0x128],eax
1002b9f1:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002b9f8:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002b9fe:	5f                   	pop    edi
1002b9ff:	5e                   	pop    esi
1002ba00:	5b                   	pop    ebx
1002ba01:	5d                   	pop    ebp
1002ba02:	c2 04 00             	ret    0x4
1002ba05:	68 b4 a0 1a 10       	push   0x101aa0b4
1002ba0a:	53                   	push   ebx
1002ba0b:	e8 90 f1 fd ff       	call   0x1000aba0
1002ba10:	83 c4 08             	add    esp,0x8
1002ba13:	85 c0                	test   eax,eax
1002ba15:	74 26                	je     0x1002ba3d
1002ba17:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002ba1a:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002ba20:	83 c4 04             	add    esp,0x4
1002ba23:	89 86 2c 01 00 00    	mov    DWORD PTR [esi+0x12c],eax
1002ba29:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002ba30:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002ba36:	5f                   	pop    edi
1002ba37:	5e                   	pop    esi
1002ba38:	5b                   	pop    ebx
1002ba39:	5d                   	pop    ebp
1002ba3a:	c2 04 00             	ret    0x4
1002ba3d:	68 c0 a0 1a 10       	push   0x101aa0c0
1002ba42:	53                   	push   ebx
1002ba43:	e8 58 f1 fd ff       	call   0x1000aba0
1002ba48:	83 c4 08             	add    esp,0x8
1002ba4b:	85 c0                	test   eax,eax
1002ba4d:	74 26                	je     0x1002ba75
1002ba4f:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002ba52:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002ba58:	83 c4 04             	add    esp,0x4
1002ba5b:	89 86 30 01 00 00    	mov    DWORD PTR [esi+0x130],eax
1002ba61:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002ba68:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002ba6e:	5f                   	pop    edi
1002ba6f:	5e                   	pop    esi
1002ba70:	5b                   	pop    ebx
1002ba71:	5d                   	pop    ebp
1002ba72:	c2 04 00             	ret    0x4
1002ba75:	68 cc a0 1a 10       	push   0x101aa0cc
1002ba7a:	53                   	push   ebx
1002ba7b:	e8 20 f1 fd ff       	call   0x1000aba0
1002ba80:	83 c4 08             	add    esp,0x8
1002ba83:	85 c0                	test   eax,eax
1002ba85:	74 26                	je     0x1002baad
1002ba87:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002ba8a:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002ba90:	83 c4 04             	add    esp,0x4
1002ba93:	89 86 34 01 00 00    	mov    DWORD PTR [esi+0x134],eax
1002ba99:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002baa0:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002baa6:	5f                   	pop    edi
1002baa7:	5e                   	pop    esi
1002baa8:	5b                   	pop    ebx
1002baa9:	5d                   	pop    ebp
1002baaa:	c2 04 00             	ret    0x4
1002baad:	68 d8 a0 1a 10       	push   0x101aa0d8
1002bab2:	53                   	push   ebx
1002bab3:	e8 e8 f0 fd ff       	call   0x1000aba0
1002bab8:	83 c4 08             	add    esp,0x8
1002babb:	85 c0                	test   eax,eax
1002babd:	74 20                	je     0x1002badf
1002babf:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002bac2:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002bac8:	83 c4 04             	add    esp,0x4
1002bacb:	89 86 38 01 00 00    	mov    DWORD PTR [esi+0x138],eax
1002bad1:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002bad8:	5f                   	pop    edi
1002bad9:	5e                   	pop    esi
1002bada:	5b                   	pop    ebx
1002badb:	5d                   	pop    ebp
1002badc:	c2 04 00             	ret    0x4
1002badf:	68 e4 a0 1a 10       	push   0x101aa0e4
1002bae4:	53                   	push   ebx
1002bae5:	e8 b6 f0 fd ff       	call   0x1000aba0
1002baea:	83 c4 08             	add    esp,0x8
1002baed:	85 c0                	test   eax,eax
1002baef:	74 26                	je     0x1002bb17
1002baf1:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002baf4:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002bafa:	83 c4 04             	add    esp,0x4
1002bafd:	89 86 3c 01 00 00    	mov    DWORD PTR [esi+0x13c],eax
1002bb03:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002bb0a:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002bb10:	5f                   	pop    edi
1002bb11:	5e                   	pop    esi
1002bb12:	5b                   	pop    ebx
1002bb13:	5d                   	pop    ebp
1002bb14:	c2 04 00             	ret    0x4
1002bb17:	68 f0 a0 1a 10       	push   0x101aa0f0
1002bb1c:	53                   	push   ebx
1002bb1d:	e8 7e f0 fd ff       	call   0x1000aba0
1002bb22:	83 c4 08             	add    esp,0x8
1002bb25:	85 c0                	test   eax,eax
1002bb27:	74 26                	je     0x1002bb4f
1002bb29:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002bb2c:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002bb32:	83 c4 04             	add    esp,0x4
1002bb35:	89 86 40 01 00 00    	mov    DWORD PTR [esi+0x140],eax
1002bb3b:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002bb42:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002bb48:	5f                   	pop    edi
1002bb49:	5e                   	pop    esi
1002bb4a:	5b                   	pop    ebx
1002bb4b:	5d                   	pop    ebp
1002bb4c:	c2 04 00             	ret    0x4
1002bb4f:	68 fc a0 1a 10       	push   0x101aa0fc
1002bb54:	53                   	push   ebx
1002bb55:	e8 46 f0 fd ff       	call   0x1000aba0
1002bb5a:	83 c4 08             	add    esp,0x8
1002bb5d:	85 c0                	test   eax,eax
1002bb5f:	74 26                	je     0x1002bb87
1002bb61:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002bb64:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002bb6a:	83 c4 04             	add    esp,0x4
1002bb6d:	89 86 44 01 00 00    	mov    DWORD PTR [esi+0x144],eax
1002bb73:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002bb7a:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002bb80:	5f                   	pop    edi
1002bb81:	5e                   	pop    esi
1002bb82:	5b                   	pop    ebx
1002bb83:	5d                   	pop    ebp
1002bb84:	c2 04 00             	ret    0x4
1002bb87:	68 68 c9 1a 10       	push   0x101ac968
1002bb8c:	53                   	push   ebx
1002bb8d:	e8 0e f0 fd ff       	call   0x1000aba0
1002bb92:	83 c4 08             	add    esp,0x8
1002bb95:	85 c0                	test   eax,eax
1002bb97:	74 26                	je     0x1002bbbf
1002bb99:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002bb9c:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002bba2:	83 c4 04             	add    esp,0x4
1002bba5:	89 86 48 01 00 00    	mov    DWORD PTR [esi+0x148],eax
1002bbab:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002bbb2:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002bbb8:	5f                   	pop    edi
1002bbb9:	5e                   	pop    esi
1002bbba:	5b                   	pop    ebx
1002bbbb:	5d                   	pop    ebp
1002bbbc:	c2 04 00             	ret    0x4
1002bbbf:	68 74 c9 1a 10       	push   0x101ac974
1002bbc4:	53                   	push   ebx
1002bbc5:	e8 d6 ef fd ff       	call   0x1000aba0
1002bbca:	83 c4 08             	add    esp,0x8
1002bbcd:	85 c0                	test   eax,eax
1002bbcf:	74 26                	je     0x1002bbf7
1002bbd1:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002bbd4:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002bbda:	83 c4 04             	add    esp,0x4
1002bbdd:	89 86 4c 01 00 00    	mov    DWORD PTR [esi+0x14c],eax
1002bbe3:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002bbea:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002bbf0:	5f                   	pop    edi
1002bbf1:	5e                   	pop    esi
1002bbf2:	5b                   	pop    ebx
1002bbf3:	5d                   	pop    ebp
1002bbf4:	c2 04 00             	ret    0x4
1002bbf7:	68 80 c9 1a 10       	push   0x101ac980
1002bbfc:	53                   	push   ebx
1002bbfd:	e8 9e ef fd ff       	call   0x1000aba0
1002bc02:	83 c4 08             	add    esp,0x8
1002bc05:	85 c0                	test   eax,eax
1002bc07:	74 26                	je     0x1002bc2f
1002bc09:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002bc0c:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002bc12:	83 c4 04             	add    esp,0x4
1002bc15:	89 86 50 01 00 00    	mov    DWORD PTR [esi+0x150],eax
1002bc1b:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002bc22:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002bc28:	5f                   	pop    edi
1002bc29:	5e                   	pop    esi
1002bc2a:	5b                   	pop    ebx
1002bc2b:	5d                   	pop    ebp
1002bc2c:	c2 04 00             	ret    0x4
1002bc2f:	68 8c c9 1a 10       	push   0x101ac98c
1002bc34:	53                   	push   ebx
1002bc35:	e8 66 ef fd ff       	call   0x1000aba0
1002bc3a:	83 c4 08             	add    esp,0x8
1002bc3d:	85 c0                	test   eax,eax
1002bc3f:	74 26                	je     0x1002bc67
1002bc41:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002bc44:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002bc4a:	83 c4 04             	add    esp,0x4
1002bc4d:	89 86 54 01 00 00    	mov    DWORD PTR [esi+0x154],eax
1002bc53:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002bc5a:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002bc60:	5f                   	pop    edi
1002bc61:	5e                   	pop    esi
1002bc62:	5b                   	pop    ebx
1002bc63:	5d                   	pop    ebp
1002bc64:	c2 04 00             	ret    0x4
1002bc67:	68 98 c9 1a 10       	push   0x101ac998
1002bc6c:	53                   	push   ebx
1002bc6d:	e8 2e ef fd ff       	call   0x1000aba0
1002bc72:	83 c4 08             	add    esp,0x8
1002bc75:	85 c0                	test   eax,eax
1002bc77:	74 26                	je     0x1002bc9f
1002bc79:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002bc7c:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002bc82:	83 c4 04             	add    esp,0x4
1002bc85:	89 86 58 01 00 00    	mov    DWORD PTR [esi+0x158],eax
1002bc8b:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002bc92:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002bc98:	5f                   	pop    edi
1002bc99:	5e                   	pop    esi
1002bc9a:	5b                   	pop    ebx
1002bc9b:	5d                   	pop    ebp
1002bc9c:	c2 04 00             	ret    0x4
1002bc9f:	68 a4 c9 1a 10       	push   0x101ac9a4
1002bca4:	53                   	push   ebx
1002bca5:	e8 f6 ee fd ff       	call   0x1000aba0
1002bcaa:	83 c4 08             	add    esp,0x8
1002bcad:	85 c0                	test   eax,eax
1002bcaf:	74 26                	je     0x1002bcd7
1002bcb1:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002bcb4:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002bcba:	83 c4 04             	add    esp,0x4
1002bcbd:	89 86 5c 01 00 00    	mov    DWORD PTR [esi+0x15c],eax
1002bcc3:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002bcca:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002bcd0:	5f                   	pop    edi
1002bcd1:	5e                   	pop    esi
1002bcd2:	5b                   	pop    ebx
1002bcd3:	5d                   	pop    ebp
1002bcd4:	c2 04 00             	ret    0x4
1002bcd7:	68 b0 c9 1a 10       	push   0x101ac9b0
1002bcdc:	53                   	push   ebx
1002bcdd:	e8 be ee fd ff       	call   0x1000aba0
1002bce2:	83 c4 08             	add    esp,0x8
1002bce5:	85 c0                	test   eax,eax
1002bce7:	74 26                	je     0x1002bd0f
1002bce9:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002bcec:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002bcf2:	83 c4 04             	add    esp,0x4
1002bcf5:	89 86 60 01 00 00    	mov    DWORD PTR [esi+0x160],eax
1002bcfb:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002bd02:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002bd08:	5f                   	pop    edi
1002bd09:	5e                   	pop    esi
1002bd0a:	5b                   	pop    ebx
1002bd0b:	5d                   	pop    ebp
1002bd0c:	c2 04 00             	ret    0x4
1002bd0f:	68 bc c9 1a 10       	push   0x101ac9bc
1002bd14:	53                   	push   ebx
1002bd15:	e8 86 ee fd ff       	call   0x1000aba0
1002bd1a:	83 c4 08             	add    esp,0x8
1002bd1d:	85 c0                	test   eax,eax
1002bd1f:	74 26                	je     0x1002bd47
1002bd21:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002bd24:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002bd2a:	83 c4 04             	add    esp,0x4
1002bd2d:	89 86 64 01 00 00    	mov    DWORD PTR [esi+0x164],eax
1002bd33:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002bd3a:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002bd40:	5f                   	pop    edi
1002bd41:	5e                   	pop    esi
1002bd42:	5b                   	pop    ebx
1002bd43:	5d                   	pop    ebp
1002bd44:	c2 04 00             	ret    0x4
1002bd47:	68 c8 c9 1a 10       	push   0x101ac9c8
1002bd4c:	53                   	push   ebx
1002bd4d:	e8 4e ee fd ff       	call   0x1000aba0
1002bd52:	83 c4 08             	add    esp,0x8
1002bd55:	85 c0                	test   eax,eax
1002bd57:	74 26                	je     0x1002bd7f
1002bd59:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002bd5c:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002bd62:	83 c4 04             	add    esp,0x4
1002bd65:	89 86 68 01 00 00    	mov    DWORD PTR [esi+0x168],eax
1002bd6b:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002bd72:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002bd78:	5f                   	pop    edi
1002bd79:	5e                   	pop    esi
1002bd7a:	5b                   	pop    ebx
1002bd7b:	5d                   	pop    ebp
1002bd7c:	c2 04 00             	ret    0x4
1002bd7f:	68 d4 c9 1a 10       	push   0x101ac9d4
1002bd84:	53                   	push   ebx
1002bd85:	e8 16 ee fd ff       	call   0x1000aba0
1002bd8a:	83 c4 08             	add    esp,0x8
1002bd8d:	85 c0                	test   eax,eax
1002bd8f:	74 26                	je     0x1002bdb7
1002bd91:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002bd94:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002bd9a:	83 c4 04             	add    esp,0x4
1002bd9d:	89 86 6c 01 00 00    	mov    DWORD PTR [esi+0x16c],eax
1002bda3:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002bdaa:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002bdb0:	5f                   	pop    edi
1002bdb1:	5e                   	pop    esi
1002bdb2:	5b                   	pop    ebx
1002bdb3:	5d                   	pop    ebp
1002bdb4:	c2 04 00             	ret    0x4
1002bdb7:	68 e0 c9 1a 10       	push   0x101ac9e0
1002bdbc:	53                   	push   ebx
1002bdbd:	e8 de ed fd ff       	call   0x1000aba0
1002bdc2:	83 c4 08             	add    esp,0x8
1002bdc5:	85 c0                	test   eax,eax
1002bdc7:	74 26                	je     0x1002bdef
1002bdc9:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002bdcc:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002bdd2:	83 c4 04             	add    esp,0x4
1002bdd5:	89 86 70 01 00 00    	mov    DWORD PTR [esi+0x170],eax
1002bddb:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002bde2:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002bde8:	5f                   	pop    edi
1002bde9:	5e                   	pop    esi
1002bdea:	5b                   	pop    ebx
1002bdeb:	5d                   	pop    ebp
1002bdec:	c2 04 00             	ret    0x4
1002bdef:	68 ec c9 1a 10       	push   0x101ac9ec
1002bdf4:	53                   	push   ebx
1002bdf5:	e8 a6 ed fd ff       	call   0x1000aba0
1002bdfa:	83 c4 08             	add    esp,0x8
1002bdfd:	85 c0                	test   eax,eax
1002bdff:	74 26                	je     0x1002be27
1002be01:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002be04:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002be0a:	83 c4 04             	add    esp,0x4
1002be0d:	89 86 74 01 00 00    	mov    DWORD PTR [esi+0x174],eax
1002be13:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002be1a:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002be20:	5f                   	pop    edi
1002be21:	5e                   	pop    esi
1002be22:	5b                   	pop    ebx
1002be23:	5d                   	pop    ebp
1002be24:	c2 04 00             	ret    0x4
1002be27:	68 f8 c9 1a 10       	push   0x101ac9f8
1002be2c:	53                   	push   ebx
1002be2d:	e8 6e ed fd ff       	call   0x1000aba0
1002be32:	83 c4 08             	add    esp,0x8
1002be35:	85 c0                	test   eax,eax
1002be37:	74 26                	je     0x1002be5f
1002be39:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002be3c:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002be42:	83 c4 04             	add    esp,0x4
1002be45:	89 86 78 01 00 00    	mov    DWORD PTR [esi+0x178],eax
1002be4b:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002be52:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002be58:	5f                   	pop    edi
1002be59:	5e                   	pop    esi
1002be5a:	5b                   	pop    ebx
1002be5b:	5d                   	pop    ebp
1002be5c:	c2 04 00             	ret    0x4
1002be5f:	68 04 ca 1a 10       	push   0x101aca04
1002be64:	53                   	push   ebx
1002be65:	e8 36 ed fd ff       	call   0x1000aba0
1002be6a:	83 c4 08             	add    esp,0x8
1002be6d:	85 c0                	test   eax,eax
1002be6f:	74 26                	je     0x1002be97
1002be71:	ff 77 08             	push   DWORD PTR [edi+0x8]
1002be74:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1002be7a:	83 c4 04             	add    esp,0x4
1002be7d:	89 86 7c 01 00 00    	mov    DWORD PTR [esi+0x17c],eax
1002be83:	c7 47 0c 01 00 00 00 	mov    DWORD PTR [edi+0xc],0x1
1002be8a:	ff 86 88 01 00 00    	inc    DWORD PTR [esi+0x188]
1002be90:	5f                   	pop    edi
1002be91:	5e                   	pop    esi
1002be92:	5b                   	pop    ebx
1002be93:	5d                   	pop    ebp
1002be94:	c2 04 00             	ret    0x4
1002be97:	57                   	push   edi
1002be98:	8b ce                	mov    ecx,esi
1002be9a:	e8 01 1d fe ff       	call   0x1000dba0
1002be9f:	5f                   	pop    edi
1002bea0:	5e                   	pop    esi
1002bea1:	5b                   	pop    ebx
1002bea2:	5d                   	pop    ebp
1002bea3:	c2 04 00             	ret    0x4
