
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100500e0 <.text+0x4f0e0>:
100500e0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100500e5:	56                   	push   esi
100500e6:	8b f1                	mov    esi,ecx
100500e8:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
100500ec:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
100500f3:	00 
100500f4:	0f 2f c1             	comiss xmm0,xmm1
100500f7:	0f 87 94 00 00 00    	ja     0x10050191
100500fd:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
10050104:	00 
10050105:	0f 2f c1             	comiss xmm0,xmm1
10050108:	0f 87 83 00 00 00    	ja     0x10050191
1005010e:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
10050115:	00 
10050116:	0f 2f c1             	comiss xmm0,xmm1
10050119:	77 76                	ja     0x10050191
1005011b:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10050122:	75 6d                	jne    0x10050191
10050124:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
1005012b:	75 64                	jne    0x10050191
1005012d:	68 57 02 00 00       	push   0x257
10050132:	6a 00                	push   0x0
10050134:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1005013a:	83 c4 08             	add    esp,0x8
1005013d:	83 f8 32             	cmp    eax,0x32
10050140:	75 4f                	jne    0x10050191
10050142:	6a 02                	push   0x2
10050144:	6a 00                	push   0x0
10050146:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1005014c:	83 c4 08             	add    esp,0x8
1005014f:	83 e8 00             	sub    eax,0x0
10050152:	74 2d                	je     0x10050181
10050154:	83 e8 01             	sub    eax,0x1
10050157:	74 16                	je     0x1005016f
10050159:	83 e8 01             	sub    eax,0x1
1005015c:	75 33                	jne    0x10050191
1005015e:	50                   	push   eax
1005015f:	8b 06                	mov    eax,DWORD PTR [esi]
10050161:	8b ce                	mov    ecx,esi
10050163:	6a 01                	push   0x1
10050165:	6a 0a                	push   0xa
10050167:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005016d:	5e                   	pop    esi
1005016e:	c3                   	ret
1005016f:	8b 06                	mov    eax,DWORD PTR [esi]
10050171:	8b ce                	mov    ecx,esi
10050173:	6a 00                	push   0x0
10050175:	6a 01                	push   0x1
10050177:	6a 09                	push   0x9
10050179:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1005017f:	5e                   	pop    esi
10050180:	c3                   	ret
10050181:	8b 06                	mov    eax,DWORD PTR [esi]
10050183:	8b ce                	mov    ecx,esi
10050185:	6a 00                	push   0x0
10050187:	6a 01                	push   0x1
10050189:	6a 08                	push   0x8
1005018b:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10050191:	5e                   	pop    esi
10050192:	c3                   	ret
