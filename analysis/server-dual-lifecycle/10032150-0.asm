
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10032150 <.text+0x31150>:
10032150:	55                   	push   ebp
10032151:	8b ec                	mov    ebp,esp
10032153:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10032156:	48                   	dec    eax
10032157:	83 f8 14             	cmp    eax,0x14
1003215a:	0f 87 96 00 00 00    	ja     0x100321f6
10032160:	0f b6 80 28 22 03 10 	movzx  eax,BYTE PTR [eax+0x10032228]
10032167:	ff 24 85 fc 21 03 10 	jmp    DWORD PTR [eax*4+0x100321fc]
1003216e:	b8 05 00 00 00       	mov    eax,0x5
10032173:	5d                   	pop    ebp
10032174:	c3                   	ret
10032175:	80 7d 0c 00          	cmp    BYTE PTR [ebp+0xc],0x0
10032179:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1003217c:	74 09                	je     0x10032187
1003217e:	83 b8 dc 05 00 00 00 	cmp    DWORD PTR [eax+0x5dc],0x0
10032185:	eb 07                	jmp    0x1003218e
10032187:	83 b8 e0 05 00 00 00 	cmp    DWORD PTR [eax+0x5e0],0x0
1003218e:	74 5f                	je     0x100321ef
10032190:	b8 0c 00 00 00       	mov    eax,0xc
10032195:	5d                   	pop    ebp
10032196:	c3                   	ret
10032197:	b8 01 00 00 00       	mov    eax,0x1
1003219c:	5d                   	pop    ebp
1003219d:	c3                   	ret
1003219e:	80 7d 0c 00          	cmp    BYTE PTR [ebp+0xc],0x0
100321a2:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
100321a5:	74 10                	je     0x100321b7
100321a7:	83 b8 dc 05 00 00 00 	cmp    DWORD PTR [eax+0x5dc],0x0
100321ae:	74 10                	je     0x100321c0
100321b0:	b8 0b 00 00 00       	mov    eax,0xb
100321b5:	5d                   	pop    ebp
100321b6:	c3                   	ret
100321b7:	83 b8 e0 05 00 00 00 	cmp    DWORD PTR [eax+0x5e0],0x0
100321be:	75 f0                	jne    0x100321b0
100321c0:	b8 0e 00 00 00       	mov    eax,0xe
100321c5:	5d                   	pop    ebp
100321c6:	c3                   	ret
100321c7:	b8 06 00 00 00       	mov    eax,0x6
100321cc:	5d                   	pop    ebp
100321cd:	c3                   	ret
100321ce:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
100321d1:	6a 0d                	push   0xd
100321d3:	e8 38 e1 0a 00       	call   0x100e0310
100321d8:	85 c0                	test   eax,eax
100321da:	74 1a                	je     0x100321f6
100321dc:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100321df:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
100321e6:	74 07                	je     0x100321ef
100321e8:	b8 0a 00 00 00       	mov    eax,0xa
100321ed:	5d                   	pop    ebp
100321ee:	c3                   	ret
100321ef:	b8 0d 00 00 00       	mov    eax,0xd
100321f4:	5d                   	pop    ebp
100321f5:	c3                   	ret
100321f6:	83 c8 ff             	or     eax,0xffffffff
100321f9:	5d                   	pop    ebp
100321fa:	c3                   	ret
