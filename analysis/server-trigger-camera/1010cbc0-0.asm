
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010cbc0 <.text+0x10bbc0>:
1010cbc0:	55                   	push   ebp
1010cbc1:	8b ec                	mov    ebp,esp
1010cbc3:	53                   	push   ebx
1010cbc4:	56                   	push   esi
1010cbc5:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1010cbc8:	8b d9                	mov    ebx,ecx
1010cbca:	57                   	push   edi
1010cbcb:	ba 30 7e 1d 10       	mov    edx,0x101d7e30
1010cbd0:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
1010cbd3:	8b c7                	mov    eax,edi
1010cbd5:	8a 08                	mov    cl,BYTE PTR [eax]
1010cbd7:	3a 0a                	cmp    cl,BYTE PTR [edx]
1010cbd9:	75 1a                	jne    0x1010cbf5
1010cbdb:	84 c9                	test   cl,cl
1010cbdd:	74 12                	je     0x1010cbf1
1010cbdf:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
1010cbe2:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
1010cbe5:	75 0e                	jne    0x1010cbf5
1010cbe7:	83 c0 02             	add    eax,0x2
1010cbea:	83 c2 02             	add    edx,0x2
1010cbed:	84 c9                	test   cl,cl
1010cbef:	75 e4                	jne    0x1010cbd5
1010cbf1:	33 c0                	xor    eax,eax
1010cbf3:	eb 05                	jmp    0x1010cbfa
1010cbf5:	1b c0                	sbb    eax,eax
1010cbf7:	83 c8 01             	or     eax,0x1
1010cbfa:	85 c0                	test   eax,eax
1010cbfc:	75 1f                	jne    0x1010cc1d
1010cbfe:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010cc01:	e8 e6 29 06 00       	call   0x1016f5ec
1010cc06:	83 c4 04             	add    esp,0x4
1010cc09:	d9 9b 04 01 00 00    	fstp   DWORD PTR [ebx+0x104]
1010cc0f:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010cc16:	5f                   	pop    edi
1010cc17:	5e                   	pop    esi
1010cc18:	5b                   	pop    ebx
1010cc19:	5d                   	pop    ebp
1010cc1a:	c2 04 00             	ret    0x4
1010cc1d:	b9 9c 42 1e 10       	mov    ecx,0x101e429c
1010cc22:	8b c7                	mov    eax,edi
1010cc24:	8a 10                	mov    dl,BYTE PTR [eax]
1010cc26:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010cc28:	75 1a                	jne    0x1010cc44
1010cc2a:	84 d2                	test   dl,dl
1010cc2c:	74 12                	je     0x1010cc40
1010cc2e:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010cc31:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010cc34:	75 0e                	jne    0x1010cc44
1010cc36:	83 c0 02             	add    eax,0x2
1010cc39:	83 c1 02             	add    ecx,0x2
1010cc3c:	84 d2                	test   dl,dl
1010cc3e:	75 e4                	jne    0x1010cc24
1010cc40:	33 c0                	xor    eax,eax
1010cc42:	eb 05                	jmp    0x1010cc49
1010cc44:	1b c0                	sbb    eax,eax
1010cc46:	83 c8 01             	or     eax,0x1
1010cc49:	85 c0                	test   eax,eax
1010cc4b:	75 20                	jne    0x1010cc6d
1010cc4d:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010cc50:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010cc56:	83 c4 04             	add    esp,0x4
1010cc59:	89 83 00 01 00 00    	mov    DWORD PTR [ebx+0x100],eax
1010cc5f:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010cc66:	5f                   	pop    edi
1010cc67:	5e                   	pop    esi
1010cc68:	5b                   	pop    ebx
1010cc69:	5d                   	pop    ebp
1010cc6a:	c2 04 00             	ret    0x4
1010cc6d:	b9 a4 42 1e 10       	mov    ecx,0x101e42a4
1010cc72:	8b c7                	mov    eax,edi
1010cc74:	8a 10                	mov    dl,BYTE PTR [eax]
1010cc76:	3a 11                	cmp    dl,BYTE PTR [ecx]
1010cc78:	75 1a                	jne    0x1010cc94
1010cc7a:	84 d2                	test   dl,dl
1010cc7c:	74 12                	je     0x1010cc90
1010cc7e:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
1010cc81:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
1010cc84:	75 0e                	jne    0x1010cc94
1010cc86:	83 c0 02             	add    eax,0x2
1010cc89:	83 c1 02             	add    ecx,0x2
1010cc8c:	84 d2                	test   dl,dl
1010cc8e:	75 e4                	jne    0x1010cc74
1010cc90:	33 c0                	xor    eax,eax
1010cc92:	eb 05                	jmp    0x1010cc99
1010cc94:	1b c0                	sbb    eax,eax
1010cc96:	83 c8 01             	or     eax,0x1
1010cc99:	85 c0                	test   eax,eax
1010cc9b:	75 1f                	jne    0x1010ccbc
1010cc9d:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010cca0:	e8 47 29 06 00       	call   0x1016f5ec
1010cca5:	83 c4 04             	add    esp,0x4
1010cca8:	d9 9b 1c 01 00 00    	fstp   DWORD PTR [ebx+0x11c]
1010ccae:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010ccb5:	5f                   	pop    edi
1010ccb6:	5e                   	pop    esi
1010ccb7:	5b                   	pop    ebx
1010ccb8:	5d                   	pop    ebp
1010ccb9:	c2 04 00             	ret    0x4
1010ccbc:	68 b4 42 1e 10       	push   0x101e42b4
1010ccc1:	57                   	push   edi
1010ccc2:	e8 d9 de ef ff       	call   0x1000aba0
1010ccc7:	83 c4 08             	add    esp,0x8
1010ccca:	85 c0                	test   eax,eax
1010cccc:	74 1f                	je     0x1010cced
1010ccce:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010ccd1:	e8 16 29 06 00       	call   0x1016f5ec
1010ccd6:	83 c4 04             	add    esp,0x4
1010ccd9:	d9 9b 20 01 00 00    	fstp   DWORD PTR [ebx+0x120]
1010ccdf:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010cce6:	5f                   	pop    edi
1010cce7:	5e                   	pop    esi
1010cce8:	5b                   	pop    ebx
1010cce9:	5d                   	pop    ebp
1010ccea:	c2 04 00             	ret    0x4
1010cced:	68 68 ff 1d 10       	push   0x101dff68
1010ccf2:	57                   	push   edi
1010ccf3:	e8 a8 de ef ff       	call   0x1000aba0
1010ccf8:	83 c4 08             	add    esp,0x8
1010ccfb:	85 c0                	test   eax,eax
1010ccfd:	74 20                	je     0x1010cd1f
1010ccff:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010cd02:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010cd08:	83 c4 04             	add    esp,0x4
1010cd0b:	89 83 28 01 00 00    	mov    DWORD PTR [ebx+0x128],eax
1010cd11:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010cd18:	5f                   	pop    edi
1010cd19:	5e                   	pop    esi
1010cd1a:	5b                   	pop    ebx
1010cd1b:	5d                   	pop    ebp
1010cd1c:	c2 04 00             	ret    0x4
1010cd1f:	68 c4 42 1e 10       	push   0x101e42c4
1010cd24:	57                   	push   edi
1010cd25:	e8 76 de ef ff       	call   0x1000aba0
1010cd2a:	83 c4 08             	add    esp,0x8
1010cd2d:	85 c0                	test   eax,eax
1010cd2f:	74 24                	je     0x1010cd55
1010cd31:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010cd34:	e8 b3 28 06 00       	call   0x1016f5ec
1010cd39:	83 c4 04             	add    esp,0x4
1010cd3c:	e8 0f 12 03 00       	call   0x1013df50
1010cd41:	89 83 44 01 00 00    	mov    DWORD PTR [ebx+0x144],eax
1010cd47:	5f                   	pop    edi
1010cd48:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010cd4f:	5e                   	pop    esi
1010cd50:	5b                   	pop    ebx
1010cd51:	5d                   	pop    ebp
1010cd52:	c2 04 00             	ret    0x4
1010cd55:	68 cc 42 1e 10       	push   0x101e42cc
1010cd5a:	57                   	push   edi
1010cd5b:	e8 40 de ef ff       	call   0x1000aba0
1010cd60:	83 c4 08             	add    esp,0x8
1010cd63:	85 c0                	test   eax,eax
1010cd65:	74 20                	je     0x1010cd87
1010cd67:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010cd6a:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010cd70:	83 c4 04             	add    esp,0x4
1010cd73:	89 83 48 01 00 00    	mov    DWORD PTR [ebx+0x148],eax
1010cd79:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010cd80:	5f                   	pop    edi
1010cd81:	5e                   	pop    esi
1010cd82:	5b                   	pop    ebx
1010cd83:	5d                   	pop    ebp
1010cd84:	c2 04 00             	ret    0x4
1010cd87:	68 a8 ff 1d 10       	push   0x101dffa8
1010cd8c:	57                   	push   edi
1010cd8d:	e8 0e de ef ff       	call   0x1000aba0
1010cd92:	83 c4 08             	add    esp,0x8
1010cd95:	85 c0                	test   eax,eax
1010cd97:	74 20                	je     0x1010cdb9
1010cd99:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010cd9c:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
1010cda2:	83 c4 04             	add    esp,0x4
1010cda5:	89 83 4c 01 00 00    	mov    DWORD PTR [ebx+0x14c],eax
1010cdab:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010cdb2:	5f                   	pop    edi
1010cdb3:	5e                   	pop    esi
1010cdb4:	5b                   	pop    ebx
1010cdb5:	5d                   	pop    ebp
1010cdb6:	c2 04 00             	ret    0x4
1010cdb9:	68 bc ff 1d 10       	push   0x101dffbc
1010cdbe:	57                   	push   edi
1010cdbf:	e8 dc dd ef ff       	call   0x1000aba0
1010cdc4:	83 c4 08             	add    esp,0x8
1010cdc7:	85 c0                	test   eax,eax
1010cdc9:	74 1f                	je     0x1010cdea
1010cdcb:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010cdce:	e8 8b e7 05 00       	call   0x1016b55e
1010cdd3:	83 c4 04             	add    esp,0x4
1010cdd6:	89 83 50 01 00 00    	mov    DWORD PTR [ebx+0x150],eax
1010cddc:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010cde3:	5f                   	pop    edi
1010cde4:	5e                   	pop    esi
1010cde5:	5b                   	pop    ebx
1010cde6:	5d                   	pop    ebp
1010cde7:	c2 04 00             	ret    0x4
1010cdea:	68 d8 42 1e 10       	push   0x101e42d8
1010cdef:	57                   	push   edi
1010cdf0:	e8 ab dd ef ff       	call   0x1000aba0
1010cdf5:	83 c4 08             	add    esp,0x8
1010cdf8:	85 c0                	test   eax,eax
1010cdfa:	74 1f                	je     0x1010ce1b
1010cdfc:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010cdff:	e8 5a e7 05 00       	call   0x1016b55e
1010ce04:	83 c4 04             	add    esp,0x4
1010ce07:	89 83 2c 01 00 00    	mov    DWORD PTR [ebx+0x12c],eax
1010ce0d:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010ce14:	5f                   	pop    edi
1010ce15:	5e                   	pop    esi
1010ce16:	5b                   	pop    ebx
1010ce17:	5d                   	pop    ebp
1010ce18:	c2 04 00             	ret    0x4
1010ce1b:	68 e8 42 1e 10       	push   0x101e42e8
1010ce20:	57                   	push   edi
1010ce21:	e8 7a dd ef ff       	call   0x1000aba0
1010ce26:	83 c4 08             	add    esp,0x8
1010ce29:	85 c0                	test   eax,eax
1010ce2b:	74 1f                	je     0x1010ce4c
1010ce2d:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010ce30:	e8 29 e7 05 00       	call   0x1016b55e
1010ce35:	83 c4 04             	add    esp,0x4
1010ce38:	89 83 30 01 00 00    	mov    DWORD PTR [ebx+0x130],eax
1010ce3e:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010ce45:	5f                   	pop    edi
1010ce46:	5e                   	pop    esi
1010ce47:	5b                   	pop    ebx
1010ce48:	5d                   	pop    ebp
1010ce49:	c2 04 00             	ret    0x4
1010ce4c:	68 f4 42 1e 10       	push   0x101e42f4
1010ce51:	57                   	push   edi
1010ce52:	e8 49 dd ef ff       	call   0x1000aba0
1010ce57:	83 c4 08             	add    esp,0x8
1010ce5a:	85 c0                	test   eax,eax
1010ce5c:	74 1f                	je     0x1010ce7d
1010ce5e:	ff 76 08             	push   DWORD PTR [esi+0x8]
1010ce61:	e8 f8 e6 05 00       	call   0x1016b55e
1010ce66:	83 c4 04             	add    esp,0x4
1010ce69:	89 83 34 01 00 00    	mov    DWORD PTR [ebx+0x134],eax
1010ce6f:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
1010ce76:	5f                   	pop    edi
1010ce77:	5e                   	pop    esi
1010ce78:	5b                   	pop    ebx
1010ce79:	5d                   	pop    ebp
1010ce7a:	c2 04 00             	ret    0x4
1010ce7d:	56                   	push   esi
1010ce7e:	8b cb                	mov    ecx,ebx
1010ce80:	e8 3b 55 ff ff       	call   0x101023c0
1010ce85:	5f                   	pop    edi
1010ce86:	5e                   	pop    esi
1010ce87:	5b                   	pop    ebx
1010ce88:	5d                   	pop    ebp
1010ce89:	c2 04 00             	ret    0x4
