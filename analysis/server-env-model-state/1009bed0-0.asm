
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009bed0 <.text+0x9aed0>:
1009bed0:	56                   	push   esi
1009bed1:	8b f1                	mov    esi,ecx
1009bed3:	57                   	push   edi
1009bed4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009bed7:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
1009bede:	74 08                	je     0x1009bee8
1009bee0:	8b be 14 01 00 00    	mov    edi,DWORD PTR [esi+0x114]
1009bee6:	eb 06                	jmp    0x1009beee
1009bee8:	8b be 10 01 00 00    	mov    edi,DWORD PTR [esi+0x110]
1009beee:	85 ff                	test   edi,edi
1009bef0:	0f 84 b8 00 00 00    	je     0x1009bfae
1009bef6:	e8 e5 dd 00 00       	call   0x100a9ce0
1009befb:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009bf00:	8b ce                	mov    ecx,esi
1009bf02:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009bf08:	03 c7                	add    eax,edi
1009bf0a:	50                   	push   eax
1009bf0b:	e8 a0 2a f7 ff       	call   0x1000e9b0
1009bf10:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009bf13:	89 81 2c 01 00 00    	mov    DWORD PTR [ecx+0x12c],eax
1009bf19:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009bf1c:	83 b8 2c 01 00 00 ff 	cmp    DWORD PTR [eax+0x12c],0xffffffff
1009bf23:	75 45                	jne    0x1009bf6a
1009bf25:	8b 90 d0 01 00 00    	mov    edx,DWORD PTR [eax+0x1d0]
1009bf2b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009bf30:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
1009bf36:	8d 04 39             	lea    eax,[ecx+edi*1]
1009bf39:	50                   	push   eax
1009bf3a:	85 d2                	test   edx,edx
1009bf3c:	74 0b                	je     0x1009bf49
1009bf3e:	8d 04 0a             	lea    eax,[edx+ecx*1]
1009bf41:	50                   	push   eax
1009bf42:	68 94 11 1c 10       	push   0x101c1194
1009bf47:	eb 06                	jmp    0x1009bf4f
1009bf49:	51                   	push   ecx
1009bf4a:	68 bc 11 1c 10       	push   0x101c11bc
1009bf4f:	6a 04                	push   0x4
1009bf51:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1009bf57:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009bf5a:	83 c4 10             	add    esp,0x10
1009bf5d:	c7 80 2c 01 00 00 00 	mov    DWORD PTR [eax+0x12c],0x0
1009bf64:	00 00 00 
1009bf67:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009bf6a:	8b ce                	mov    ecx,esi
1009bf6c:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
1009bf73:	00 00 00 
1009bf76:	e8 65 2a f7 ff       	call   0x1000e9e0
1009bf7b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009bf7e:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
1009bf85:	74 15                	je     0x1009bf9c
1009bf87:	33 c0                	xor    eax,eax
1009bf89:	83 be 1c 01 00 00 01 	cmp    DWORD PTR [esi+0x11c],0x1
1009bf90:	5f                   	pop    edi
1009bf91:	0f 94 c0             	sete   al
1009bf94:	89 86 fc 00 00 00    	mov    DWORD PTR [esi+0xfc],eax
1009bf9a:	5e                   	pop    esi
1009bf9b:	c3                   	ret
1009bf9c:	33 c0                	xor    eax,eax
1009bf9e:	83 be 18 01 00 00 01 	cmp    DWORD PTR [esi+0x118],0x1
1009bfa5:	0f 94 c0             	sete   al
1009bfa8:	89 86 fc 00 00 00    	mov    DWORD PTR [esi+0xfc],eax
1009bfae:	5f                   	pop    edi
1009bfaf:	5e                   	pop    esi
1009bfb0:	c3                   	ret
