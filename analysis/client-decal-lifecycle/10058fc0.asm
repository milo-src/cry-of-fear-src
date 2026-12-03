
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10058fc0 <.text+0x57fc0>:
10058fc0:	55                   	push   ebp
10058fc1:	8b ec                	mov    ebp,esp
10058fc3:	81 ec 04 01 00 00    	sub    esp,0x104
10058fc9:	a1 00 06 19 10       	mov    eax,ds:0x10190600
10058fce:	33 c5                	xor    eax,ebp
10058fd0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10058fd3:	a1 44 e9 1b 10       	mov    eax,ds:0x101be944
10058fd8:	53                   	push   ebx
10058fd9:	56                   	push   esi
10058fda:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10058fdd:	57                   	push   edi
10058fde:	33 ff                	xor    edi,edi
10058fe0:	85 c0                	test   eax,eax
10058fe2:	7e 46                	jle    0x1005902a
10058fe4:	bb 48 e9 1b 10       	mov    ebx,0x101be948
10058fe9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
10058ff0:	8b c6                	mov    eax,esi
10058ff2:	8b cb                	mov    ecx,ebx
10058ff4:	8a 11                	mov    dl,BYTE PTR [ecx]
10058ff6:	3a 10                	cmp    dl,BYTE PTR [eax]
10058ff8:	75 1a                	jne    0x10059014
10058ffa:	84 d2                	test   dl,dl
10058ffc:	74 12                	je     0x10059010
10058ffe:	8a 51 01             	mov    dl,BYTE PTR [ecx+0x1]
10059001:	3a 50 01             	cmp    dl,BYTE PTR [eax+0x1]
10059004:	75 0e                	jne    0x10059014
10059006:	83 c1 02             	add    ecx,0x2
10059009:	83 c0 02             	add    eax,0x2
1005900c:	84 d2                	test   dl,dl
1005900e:	75 e4                	jne    0x10058ff4
10059010:	33 c0                	xor    eax,eax
10059012:	eb 05                	jmp    0x10059019
10059014:	1b c0                	sbb    eax,eax
10059016:	83 c8 01             	or     eax,0x1
10059019:	85 c0                	test   eax,eax
1005901b:	74 39                	je     0x10059056
1005901d:	a1 44 e9 1b 10       	mov    eax,ds:0x101be944
10059022:	47                   	inc    edi
10059023:	83 c3 14             	add    ebx,0x14
10059026:	3b f8                	cmp    edi,eax
10059028:	7c c6                	jl     0x10058ff0
1005902a:	3d 80 00 00 00       	cmp    eax,0x80
1005902f:	7c 40                	jl     0x10059071
10059031:	68 80 00 00 00       	push   0x80
10059036:	68 c4 c2 14 10       	push   0x1014c2c4
1005903b:	e8 c0 43 02 00       	call   0x1007d400
10059040:	83 c4 08             	add    esp,0x8
10059043:	33 c0                	xor    eax,eax
10059045:	5f                   	pop    edi
10059046:	5e                   	pop    esi
10059047:	5b                   	pop    ebx
10059048:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1005904b:	33 cd                	xor    ecx,ebp
1005904d:	e8 6e b2 05 00       	call   0x100b42c0
10059052:	8b e5                	mov    esp,ebp
10059054:	5d                   	pop    ebp
10059055:	c3                   	ret
10059056:	8d 04 bf             	lea    eax,[edi+edi*4]
10059059:	8b 04 85 58 e9 1b 10 	mov    eax,DWORD PTR [eax*4+0x101be958]
10059060:	5f                   	pop    edi
10059061:	5e                   	pop    esi
10059062:	5b                   	pop    ebx
10059063:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10059066:	33 cd                	xor    ecx,ebp
10059068:	e8 53 b2 05 00       	call   0x100b42c0
1005906d:	8b e5                	mov    esp,ebp
1005906f:	5d                   	pop    ebp
10059070:	c3                   	ret
10059071:	56                   	push   esi
10059072:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
10059078:	68 f4 c2 14 10       	push   0x1014c2f4
1005907d:	50                   	push   eax
1005907e:	e8 7d 38 fb ff       	call   0x1000c900
10059083:	6a 00                	push   0x0
10059085:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
1005908b:	6a 01                	push   0x1
1005908d:	50                   	push   eax
1005908e:	e8 9d 05 01 00       	call   0x10069630
10059093:	8b f8                	mov    edi,eax
10059095:	83 c4 18             	add    esp,0x18
10059098:	85 ff                	test   edi,edi
1005909a:	75 27                	jne    0x100590c3
1005909c:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
100590a2:	50                   	push   eax
100590a3:	68 08 c3 14 10       	push   0x1014c308
100590a8:	e8 53 43 02 00       	call   0x1007d400
100590ad:	83 c4 08             	add    esp,0x8
100590b0:	33 c0                	xor    eax,eax
100590b2:	5f                   	pop    edi
100590b3:	5e                   	pop    esi
100590b4:	5b                   	pop    ebx
100590b5:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100590b8:	33 cd                	xor    ecx,ebp
100590ba:	e8 01 b2 05 00       	call   0x100b42c0
100590bf:	8b e5                	mov    esp,ebp
100590c1:	5d                   	pop    ebp
100590c2:	c3                   	ret
100590c3:	8b 0d 44 e9 1b 10    	mov    ecx,DWORD PTR ds:0x101be944
100590c9:	8d 1c 89             	lea    ebx,[ecx+ecx*4]
100590cc:	c1 e3 02             	shl    ebx,0x2
100590cf:	8b c3                	mov    eax,ebx
100590d1:	2b c6                	sub    eax,esi
100590d3:	8d 90 48 e9 1b 10    	lea    edx,[eax+0x101be948]
100590d9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
100590e0:	8a 06                	mov    al,BYTE PTR [esi]
100590e2:	8d 76 01             	lea    esi,[esi+0x1]
100590e5:	88 44 32 ff          	mov    BYTE PTR [edx+esi*1-0x1],al
100590e9:	84 c0                	test   al,al
100590eb:	75 f3                	jne    0x100590e0
100590ed:	41                   	inc    ecx
100590ee:	89 bb 58 e9 1b 10    	mov    DWORD PTR [ebx+0x101be958],edi
100590f4:	89 0d 44 e9 1b 10    	mov    DWORD PTR ds:0x101be944,ecx
100590fa:	8b c7                	mov    eax,edi
100590fc:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100590ff:	5f                   	pop    edi
10059100:	5e                   	pop    esi
10059101:	33 cd                	xor    ecx,ebp
10059103:	5b                   	pop    ebx
10059104:	e8 b7 b1 05 00       	call   0x100b42c0
10059109:	8b e5                	mov    esp,ebp
1005910b:	5d                   	pop    ebp
1005910c:	c3                   	ret
