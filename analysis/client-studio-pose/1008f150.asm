
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008f150 <.text+0x8e150>:
1008f150:	55                   	push   ebp
1008f151:	8b ec                	mov    ebp,esp
1008f153:	83 ec 10             	sub    esp,0x10
1008f156:	56                   	push   esi
1008f157:	8b f1                	mov    esi,ecx
1008f159:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
1008f160:	57                   	push   edi
1008f161:	89 75 fc             	mov    DWORD PTR [ebp-0x4],esi
1008f164:	8b 56 44             	mov    edx,DWORD PTR [esi+0x44]
1008f167:	8b ba 90 00 00 00    	mov    edi,DWORD PTR [edx+0x90]
1008f16d:	8b 82 8c 00 00 00    	mov    eax,DWORD PTR [edx+0x8c]
1008f173:	03 fa                	add    edi,edx
1008f175:	89 46 5c             	mov    DWORD PTR [esi+0x5c],eax
1008f178:	83 ba 8c 00 00 00 00 	cmp    DWORD PTR [edx+0x8c],0x0
1008f17f:	0f 8e 7c 00 00 00    	jle    0x1008f201
1008f185:	53                   	push   ebx
1008f186:	8d 4e 60             	lea    ecx,[esi+0x60]
1008f189:	33 db                	xor    ebx,ebx
1008f18b:	81 c6 60 28 00 00    	add    esi,0x2860
1008f191:	89 4d f4             	mov    DWORD PTR [ebp-0xc],ecx
1008f194:	89 75 f0             	mov    DWORD PTR [ebp-0x10],esi
1008f197:	8b d1                	mov    edx,ecx
1008f199:	8b c7                	mov    eax,edi
1008f19b:	2b d7                	sub    edx,edi
1008f19d:	0f 1f 00             	nop    DWORD PTR [eax]
1008f1a0:	8a 08                	mov    cl,BYTE PTR [eax]
1008f1a2:	8d 40 01             	lea    eax,[eax+0x1]
1008f1a5:	88 4c 02 ff          	mov    BYTE PTR [edx+eax*1-0x1],cl
1008f1a9:	84 c9                	test   cl,cl
1008f1ab:	75 f3                	jne    0x1008f1a0
1008f1ad:	03 f3                	add    esi,ebx
1008f1af:	8d 86 00 e8 ff ff    	lea    eax,[esi-0x1800]
1008f1b5:	50                   	push   eax
1008f1b6:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1008f1b9:	8b 80 a8 40 00 00    	mov    eax,DWORD PTR [eax+0x40a8]
1008f1bf:	03 c3                	add    eax,ebx
1008f1c1:	50                   	push   eax
1008f1c2:	e8 c9 1f 00 00       	call   0x10091190
1008f1c7:	56                   	push   esi
1008f1c8:	8b 75 fc             	mov    esi,DWORD PTR [ebp-0x4]
1008f1cb:	8b 86 ac 40 00 00    	mov    eax,DWORD PTR [esi+0x40ac]
1008f1d1:	03 c3                	add    eax,ebx
1008f1d3:	50                   	push   eax
1008f1d4:	e8 b7 1f 00 00       	call   0x10091190
1008f1d9:	8b 46 44             	mov    eax,DWORD PTR [esi+0x44]
1008f1dc:	83 c4 10             	add    esp,0x10
1008f1df:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
1008f1e2:	83 c7 70             	add    edi,0x70
1008f1e5:	8b 4d f4             	mov    ecx,DWORD PTR [ebp-0xc]
1008f1e8:	42                   	inc    edx
1008f1e9:	8b 75 f0             	mov    esi,DWORD PTR [ebp-0x10]
1008f1ec:	83 c1 20             	add    ecx,0x20
1008f1ef:	83 c3 30             	add    ebx,0x30
1008f1f2:	89 55 f8             	mov    DWORD PTR [ebp-0x8],edx
1008f1f5:	89 4d f4             	mov    DWORD PTR [ebp-0xc],ecx
1008f1f8:	3b 90 8c 00 00 00    	cmp    edx,DWORD PTR [eax+0x8c]
1008f1fe:	7c 97                	jl     0x1008f197
1008f200:	5b                   	pop    ebx
1008f201:	5f                   	pop    edi
1008f202:	5e                   	pop    esi
1008f203:	8b e5                	mov    esp,ebp
1008f205:	5d                   	pop    ebp
1008f206:	c3                   	ret
