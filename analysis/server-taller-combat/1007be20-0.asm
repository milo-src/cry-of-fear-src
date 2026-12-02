
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007be20 <.text+0x7ae20>:
1007be20:	55                   	push   ebp
1007be21:	8b ec                	mov    ebp,esp
1007be23:	56                   	push   esi
1007be24:	8b f1                	mov    esi,ecx
1007be26:	f6 86 ec 02 00 00 80 	test   BYTE PTR [esi+0x2ec],0x80
1007be2d:	74 1c                	je     0x1007be4b
1007be2f:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1007be32:	e8 39 ee 00 00       	call   0x1008ac70
1007be37:	85 c0                	test   eax,eax
1007be39:	0f 84 3e 01 00 00    	je     0x1007bf7d
1007be3f:	8b ce                	mov    ecx,esi
1007be41:	e8 fa ba 00 00       	call   0x10087940
1007be46:	5e                   	pop    esi
1007be47:	5d                   	pop    ebp
1007be48:	c2 08 00             	ret    0x8
1007be4b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1007be4e:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
1007be54:	85 c0                	test   eax,eax
1007be56:	75 0e                	jne    0x1007be66
1007be58:	50                   	push   eax
1007be59:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1007be5f:	83 c4 04             	add    esp,0x4
1007be62:	85 c0                	test   eax,eax
1007be64:	74 4a                	je     0x1007beb0
1007be66:	57                   	push   edi
1007be67:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
1007be6a:	85 ff                	test   edi,edi
1007be6c:	74 41                	je     0x1007beaf
1007be6e:	8b 07                	mov    eax,DWORD PTR [edi]
1007be70:	8b cf                	mov    ecx,edi
1007be72:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1007be78:	85 c0                	test   eax,eax
1007be7a:	74 33                	je     0x1007beaf
1007be7c:	f7 86 00 02 00 00 00 	test   DWORD PTR [esi+0x200],0x4000000
1007be83:	00 00 04 
1007be86:	74 08                	je     0x1007be90
1007be88:	ff 87 70 06 00 00    	inc    DWORD PTR [edi+0x670]
1007be8e:	eb 06                	jmp    0x1007be96
1007be90:	ff 87 74 06 00 00    	inc    DWORD PTR [edi+0x674]
1007be96:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007be99:	57                   	push   edi
1007be9a:	8b 08                	mov    ecx,DWORD PTR [eax]
1007be9c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007bea1:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1007bea7:	51                   	push   ecx
1007bea8:	8b ce                	mov    ecx,esi
1007beaa:	e8 11 31 04 00       	call   0x100befc0
1007beaf:	5f                   	pop    edi
1007beb0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007beb3:	81 8e ec 02 00 00 80 	or     DWORD PTR [esi+0x2ec],0x80
1007beba:	00 00 00 
1007bebd:	6a 64                	push   0x64
1007bebf:	6a 00                	push   0x0
1007bec1:	83 ec 08             	sub    esp,0x8
1007bec4:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007becb:	3f 
1007becc:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007bed3:	68 68 40 1a 10       	push   0x101a4068
1007bed8:	6a 01                	push   0x1
1007beda:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007bee0:	e8 0b 0b 08 00       	call   0x100fc9f0
1007bee5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007bee8:	83 c4 1c             	add    esp,0x1c
1007beeb:	81 8e 80 01 00 00 00 	or     DWORD PTR [esi+0x180],0x100
1007bef2:	01 00 00 
1007bef5:	c7 86 28 02 00 00 08 	mov    DWORD PTR [esi+0x228],0x8
1007befc:	00 00 00 
1007beff:	8b 80 9c 01 00 00    	mov    eax,DWORD PTR [eax+0x19c]
1007bf05:	85 c0                	test   eax,eax
1007bf07:	75 0e                	jne    0x1007bf17
1007bf09:	50                   	push   eax
1007bf0a:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1007bf10:	83 c4 04             	add    esp,0x4
1007bf13:	85 c0                	test   eax,eax
1007bf15:	74 0f                	je     0x1007bf26
1007bf17:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1007bf1a:	85 c9                	test   ecx,ecx
1007bf1c:	74 08                	je     0x1007bf26
1007bf1e:	8b 01                	mov    eax,DWORD PTR [ecx]
1007bf20:	ff 76 04             	push   DWORD PTR [esi+0x4]
1007bf23:	ff 50 54             	call   DWORD PTR [eax+0x54]
1007bf26:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1007bf29:	8b ce                	mov    ecx,esi
1007bf2b:	e8 40 ed 00 00       	call   0x1008ac70
1007bf30:	85 c0                	test   eax,eax
1007bf32:	0f 85 07 ff ff ff    	jne    0x1007be3f
1007bf38:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007bf3b:	f6 80 a8 01 00 00 20 	test   BYTE PTR [eax+0x1a8],0x20
1007bf42:	74 14                	je     0x1007bf58
1007bf44:	8b 06                	mov    eax,DWORD PTR [esi]
1007bf46:	8b ce                	mov    ecx,esi
1007bf48:	c7 46 7c 00 00 00 00 	mov    DWORD PTR [esi+0x7c],0x0
1007bf4f:	ff 90 44 01 00 00    	call   DWORD PTR [eax+0x144]
1007bf55:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007bf58:	f3 0f 10 05 20 b0 1a 	movss  xmm0,DWORD PTR ds:0x101ab020
1007bf5f:	10 
1007bf60:	0f 2f 80 64 01 00 00 	comiss xmm0,DWORD PTR [eax+0x164]
1007bf67:	76 0a                	jbe    0x1007bf73
1007bf69:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
1007bf70:	00 00 00 
1007bf73:	c7 86 28 02 00 00 08 	mov    DWORD PTR [esi+0x228],0x8
1007bf7a:	00 00 00 
1007bf7d:	5e                   	pop    esi
1007bf7e:	5d                   	pop    ebp
1007bf7f:	c2 08 00             	ret    0x8
