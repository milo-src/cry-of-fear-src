
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003cf90 <.text+0x3bf90>:
1003cf90:	55                   	push   ebp
1003cf91:	8b ec                	mov    ebp,esp
1003cf93:	56                   	push   esi
1003cf94:	8b f1                	mov    esi,ecx
1003cf96:	f6 86 ec 02 00 00 80 	test   BYTE PTR [esi+0x2ec],0x80
1003cf9d:	74 1c                	je     0x1003cfbb
1003cf9f:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1003cfa2:	e8 c9 dc 04 00       	call   0x1008ac70
1003cfa7:	85 c0                	test   eax,eax
1003cfa9:	0f 84 3e 01 00 00    	je     0x1003d0ed
1003cfaf:	8b ce                	mov    ecx,esi
1003cfb1:	e8 8a a9 04 00       	call   0x10087940
1003cfb6:	5e                   	pop    esi
1003cfb7:	5d                   	pop    ebp
1003cfb8:	c2 08 00             	ret    0x8
1003cfbb:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1003cfbe:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
1003cfc4:	85 c0                	test   eax,eax
1003cfc6:	75 0e                	jne    0x1003cfd6
1003cfc8:	50                   	push   eax
1003cfc9:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1003cfcf:	83 c4 04             	add    esp,0x4
1003cfd2:	85 c0                	test   eax,eax
1003cfd4:	74 4a                	je     0x1003d020
1003cfd6:	57                   	push   edi
1003cfd7:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
1003cfda:	85 ff                	test   edi,edi
1003cfdc:	74 41                	je     0x1003d01f
1003cfde:	8b 07                	mov    eax,DWORD PTR [edi]
1003cfe0:	8b cf                	mov    ecx,edi
1003cfe2:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1003cfe8:	85 c0                	test   eax,eax
1003cfea:	74 33                	je     0x1003d01f
1003cfec:	f7 86 00 02 00 00 00 	test   DWORD PTR [esi+0x200],0x4000000
1003cff3:	00 00 04 
1003cff6:	74 08                	je     0x1003d000
1003cff8:	ff 87 70 06 00 00    	inc    DWORD PTR [edi+0x670]
1003cffe:	eb 06                	jmp    0x1003d006
1003d000:	ff 87 74 06 00 00    	inc    DWORD PTR [edi+0x674]
1003d006:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003d009:	57                   	push   edi
1003d00a:	8b 08                	mov    ecx,DWORD PTR [eax]
1003d00c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003d011:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1003d017:	51                   	push   ecx
1003d018:	8b ce                	mov    ecx,esi
1003d01a:	e8 a1 1f 08 00       	call   0x100befc0
1003d01f:	5f                   	pop    edi
1003d020:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003d023:	81 8e ec 02 00 00 80 	or     DWORD PTR [esi+0x2ec],0x80
1003d02a:	00 00 00 
1003d02d:	6a 64                	push   0x64
1003d02f:	6a 00                	push   0x0
1003d031:	83 ec 08             	sub    esp,0x8
1003d034:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003d03b:	3f 
1003d03c:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003d043:	68 68 40 1a 10       	push   0x101a4068
1003d048:	6a 01                	push   0x1
1003d04a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003d050:	e8 9b f9 0b 00       	call   0x100fc9f0
1003d055:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003d058:	83 c4 1c             	add    esp,0x1c
1003d05b:	81 8e 80 01 00 00 00 	or     DWORD PTR [esi+0x180],0x100
1003d062:	01 00 00 
1003d065:	c7 86 28 02 00 00 08 	mov    DWORD PTR [esi+0x228],0x8
1003d06c:	00 00 00 
1003d06f:	8b 80 9c 01 00 00    	mov    eax,DWORD PTR [eax+0x19c]
1003d075:	85 c0                	test   eax,eax
1003d077:	75 0e                	jne    0x1003d087
1003d079:	50                   	push   eax
1003d07a:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1003d080:	83 c4 04             	add    esp,0x4
1003d083:	85 c0                	test   eax,eax
1003d085:	74 0f                	je     0x1003d096
1003d087:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1003d08a:	85 c9                	test   ecx,ecx
1003d08c:	74 08                	je     0x1003d096
1003d08e:	8b 01                	mov    eax,DWORD PTR [ecx]
1003d090:	ff 76 04             	push   DWORD PTR [esi+0x4]
1003d093:	ff 50 54             	call   DWORD PTR [eax+0x54]
1003d096:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1003d099:	8b ce                	mov    ecx,esi
1003d09b:	e8 d0 db 04 00       	call   0x1008ac70
1003d0a0:	85 c0                	test   eax,eax
1003d0a2:	0f 85 07 ff ff ff    	jne    0x1003cfaf
1003d0a8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003d0ab:	f6 80 a8 01 00 00 20 	test   BYTE PTR [eax+0x1a8],0x20
1003d0b2:	74 14                	je     0x1003d0c8
1003d0b4:	8b 06                	mov    eax,DWORD PTR [esi]
1003d0b6:	8b ce                	mov    ecx,esi
1003d0b8:	c7 46 7c 00 00 00 00 	mov    DWORD PTR [esi+0x7c],0x0
1003d0bf:	ff 90 44 01 00 00    	call   DWORD PTR [eax+0x144]
1003d0c5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003d0c8:	f3 0f 10 05 20 b0 1a 	movss  xmm0,DWORD PTR ds:0x101ab020
1003d0cf:	10 
1003d0d0:	0f 2f 80 64 01 00 00 	comiss xmm0,DWORD PTR [eax+0x164]
1003d0d7:	76 0a                	jbe    0x1003d0e3
1003d0d9:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
1003d0e0:	00 00 00 
1003d0e3:	c7 86 28 02 00 00 08 	mov    DWORD PTR [esi+0x228],0x8
1003d0ea:	00 00 00 
1003d0ed:	5e                   	pop    esi
1003d0ee:	5d                   	pop    ebp
1003d0ef:	c2 08 00             	ret    0x8
