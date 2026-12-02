
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011c0c0 <.text+0x11b0c0>:
1011c0c0:	55                   	push   ebp
1011c0c1:	8b ec                	mov    ebp,esp
1011c0c3:	56                   	push   esi
1011c0c4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1011c0c7:	ff 76 30             	push   DWORD PTR [esi+0x30]
1011c0ca:	e8 01 d1 ff ff       	call   0x101191d0
1011c0cf:	83 c4 04             	add    esp,0x4
1011c0d2:	85 c0                	test   eax,eax
1011c0d4:	0f 84 bd 00 00 00    	je     0x1011c197
1011c0da:	83 7e 0c 00          	cmp    DWORD PTR [esi+0xc],0x0
1011c0de:	0f 85 b3 00 00 00    	jne    0x1011c197
1011c0e4:	8b 56 30             	mov    edx,DWORD PTR [esi+0x30]
1011c0e7:	b9 0c 01 00 00       	mov    ecx,0x10c
1011c0ec:	85 d2                	test   edx,edx
1011c0ee:	8d 82 8c 01 00 00    	lea    eax,[edx+0x18c]
1011c0f4:	0f 45 c8             	cmovne ecx,eax
1011c0f7:	83 39 04             	cmp    DWORD PTR [ecx],0x4
1011c0fa:	74 19                	je     0x1011c115
1011c0fc:	85 d2                	test   edx,edx
1011c0fe:	8d 82 88 01 00 00    	lea    eax,[edx+0x188]
1011c104:	b9 08 01 00 00       	mov    ecx,0x108
1011c109:	0f 45 c8             	cmovne ecx,eax
1011c10c:	83 39 0d             	cmp    DWORD PTR [ecx],0xd
1011c10f:	0f 85 82 00 00 00    	jne    0x1011c197
1011c115:	57                   	push   edi
1011c116:	33 ff                	xor    edi,edi
1011c118:	85 d2                	test   edx,edx
1011c11a:	74 26                	je     0x1011c142
1011c11c:	52                   	push   edx
1011c11d:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
1011c123:	83 c4 04             	add    esp,0x4
1011c126:	85 c0                	test   eax,eax
1011c128:	74 18                	je     0x1011c142
1011c12a:	8b 46 30             	mov    eax,DWORD PTR [esi+0x30]
1011c12d:	85 c0                	test   eax,eax
1011c12f:	75 0e                	jne    0x1011c13f
1011c131:	50                   	push   eax
1011c132:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1011c138:	83 c4 04             	add    esp,0x4
1011c13b:	85 c0                	test   eax,eax
1011c13d:	74 03                	je     0x1011c142
1011c13f:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
1011c142:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1011c145:	83 e8 05             	sub    eax,0x5
1011c148:	74 37                	je     0x1011c181
1011c14a:	83 e8 01             	sub    eax,0x1
1011c14d:	74 19                	je     0x1011c168
1011c14f:	6a 02                	push   0x2
1011c151:	83 e8 03             	sub    eax,0x3
1011c154:	57                   	push   edi
1011c155:	e8 36 ff ff ff       	call   0x1011c090
1011c15a:	50                   	push   eax
1011c15b:	56                   	push   esi
1011c15c:	e8 bf ca ff ff       	call   0x10118c20
1011c161:	83 c4 10             	add    esp,0x10
1011c164:	5f                   	pop    edi
1011c165:	5e                   	pop    esi
1011c166:	5d                   	pop    ebp
1011c167:	c3                   	ret
1011c168:	68 00 00 00 02       	push   0x2000000
1011c16d:	57                   	push   edi
1011c16e:	e8 1d ff ff ff       	call   0x1011c090
1011c173:	50                   	push   eax
1011c174:	56                   	push   esi
1011c175:	e8 a6 ca ff ff       	call   0x10118c20
1011c17a:	83 c4 10             	add    esp,0x10
1011c17d:	5f                   	pop    edi
1011c17e:	5e                   	pop    esi
1011c17f:	5d                   	pop    ebp
1011c180:	c3                   	ret
1011c181:	68 80 00 00 00       	push   0x80
1011c186:	57                   	push   edi
1011c187:	e8 04 ff ff ff       	call   0x1011c090
1011c18c:	50                   	push   eax
1011c18d:	56                   	push   esi
1011c18e:	e8 1d bf ff ff       	call   0x101180b0
1011c193:	83 c4 10             	add    esp,0x10
1011c196:	5f                   	pop    edi
1011c197:	5e                   	pop    esi
1011c198:	5d                   	pop    ebp
1011c199:	c3                   	ret
