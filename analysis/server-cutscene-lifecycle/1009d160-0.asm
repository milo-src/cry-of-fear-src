
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009d160 <.text+0x9c160>:
1009d160:	56                   	push   esi
1009d161:	8b f1                	mov    esi,ecx
1009d163:	8b 06                	mov    eax,DWORD PTR [esi]
1009d165:	ff 50 30             	call   DWORD PTR [eax+0x30]
1009d168:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d16b:	83 c0 08             	add    eax,0x8
1009d16e:	50                   	push   eax
1009d16f:	56                   	push   esi
1009d170:	e8 6b ce 07 00       	call   0x10119fe0
1009d175:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d178:	83 c4 08             	add    esp,0x8
1009d17b:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009d182:	00 00 00 
1009d185:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d188:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1009d18f:	00 00 00 
1009d192:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009d195:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1009d19c:	10 
1009d19d:	83 c1 74             	add    ecx,0x74
1009d1a0:	66 0f d6 01          	movq   QWORD PTR [ecx],xmm0
1009d1a4:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1009d1a9:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1009d1ac:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d1af:	81 b8 60 01 00 00 b8 	cmp    DWORD PTR [eax+0x160],0xb8
1009d1b6:	00 00 00 
1009d1b9:	74 0d                	je     0x1009d1c8
1009d1bb:	c7 80 60 01 00 00 46 	mov    DWORD PTR [eax+0x160],0x46
1009d1c2:	00 00 00 
1009d1c5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009d1c8:	83 b8 d8 01 00 00 00 	cmp    DWORD PTR [eax+0x1d8],0x0
1009d1cf:	74 16                	je     0x1009d1e7
1009d1d1:	8b 06                	mov    eax,DWORD PTR [esi]
1009d1d3:	51                   	push   ecx
1009d1d4:	8b ce                	mov    ecx,esi
1009d1d6:	c7 46 78 30 4d 09 10 	mov    DWORD PTR [esi+0x78],0x10094d30
1009d1dd:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1009d1e4:	ff 50 08             	call   DWORD PTR [eax+0x8]
1009d1e7:	83 be f0 03 00 00 01 	cmp    DWORD PTR [esi+0x3f0],0x1
1009d1ee:	7d 0a                	jge    0x1009d1fa
1009d1f0:	c7 86 f0 03 00 00 01 	mov    DWORD PTR [esi+0x3f0],0x1
1009d1f7:	00 00 00 
1009d1fa:	5e                   	pop    esi
1009d1fb:	c3                   	ret
