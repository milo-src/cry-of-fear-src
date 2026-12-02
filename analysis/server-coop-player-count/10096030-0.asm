
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10096030 <.text+0x95030>:
10096030:	55                   	push   ebp
10096031:	8b ec                	mov    ebp,esp
10096033:	53                   	push   ebx
10096034:	56                   	push   esi
10096035:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10096038:	ba dc a7 1c 10       	mov    edx,0x101ca7dc
1009603d:	57                   	push   edi
1009603e:	8b f9                	mov    edi,ecx
10096040:	8b 5e 04             	mov    ebx,DWORD PTR [esi+0x4]
10096043:	8b c3                	mov    eax,ebx
10096045:	8a 08                	mov    cl,BYTE PTR [eax]
10096047:	3a 0a                	cmp    cl,BYTE PTR [edx]
10096049:	75 1a                	jne    0x10096065
1009604b:	84 c9                	test   cl,cl
1009604d:	74 12                	je     0x10096061
1009604f:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
10096052:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
10096055:	75 0e                	jne    0x10096065
10096057:	83 c0 02             	add    eax,0x2
1009605a:	83 c2 02             	add    edx,0x2
1009605d:	84 c9                	test   cl,cl
1009605f:	75 e4                	jne    0x10096045
10096061:	33 c0                	xor    eax,eax
10096063:	eb 05                	jmp    0x1009606a
10096065:	1b c0                	sbb    eax,eax
10096067:	83 c8 01             	or     eax,0x1
1009606a:	85 c0                	test   eax,eax
1009606c:	75 20                	jne    0x1009608e
1009606e:	ff 76 08             	push   DWORD PTR [esi+0x8]
10096071:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10096077:	83 c4 04             	add    esp,0x4
1009607a:	89 87 dc 00 00 00    	mov    DWORD PTR [edi+0xdc],eax
10096080:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10096087:	5f                   	pop    edi
10096088:	5e                   	pop    esi
10096089:	5b                   	pop    ebx
1009608a:	5d                   	pop    ebp
1009608b:	c2 04 00             	ret    0x4
1009608e:	b9 ec a7 1c 10       	mov    ecx,0x101ca7ec
10096093:	8b c3                	mov    eax,ebx
10096095:	8a 10                	mov    dl,BYTE PTR [eax]
10096097:	3a 11                	cmp    dl,BYTE PTR [ecx]
10096099:	75 1a                	jne    0x100960b5
1009609b:	84 d2                	test   dl,dl
1009609d:	74 12                	je     0x100960b1
1009609f:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100960a2:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100960a5:	75 0e                	jne    0x100960b5
100960a7:	83 c0 02             	add    eax,0x2
100960aa:	83 c1 02             	add    ecx,0x2
100960ad:	84 d2                	test   dl,dl
100960af:	75 e4                	jne    0x10096095
100960b1:	33 c0                	xor    eax,eax
100960b3:	eb 05                	jmp    0x100960ba
100960b5:	1b c0                	sbb    eax,eax
100960b7:	83 c8 01             	or     eax,0x1
100960ba:	85 c0                	test   eax,eax
100960bc:	75 20                	jne    0x100960de
100960be:	ff 76 08             	push   DWORD PTR [esi+0x8]
100960c1:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
100960c7:	83 c4 04             	add    esp,0x4
100960ca:	89 87 e0 00 00 00    	mov    DWORD PTR [edi+0xe0],eax
100960d0:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
100960d7:	5f                   	pop    edi
100960d8:	5e                   	pop    esi
100960d9:	5b                   	pop    ebx
100960da:	5d                   	pop    ebp
100960db:	c2 04 00             	ret    0x4
100960de:	b9 fc a7 1c 10       	mov    ecx,0x101ca7fc
100960e3:	8b c3                	mov    eax,ebx
100960e5:	8a 10                	mov    dl,BYTE PTR [eax]
100960e7:	3a 11                	cmp    dl,BYTE PTR [ecx]
100960e9:	75 1a                	jne    0x10096105
100960eb:	84 d2                	test   dl,dl
100960ed:	74 12                	je     0x10096101
100960ef:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
100960f2:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
100960f5:	75 0e                	jne    0x10096105
100960f7:	83 c0 02             	add    eax,0x2
100960fa:	83 c1 02             	add    ecx,0x2
100960fd:	84 d2                	test   dl,dl
100960ff:	75 e4                	jne    0x100960e5
10096101:	33 c0                	xor    eax,eax
10096103:	eb 05                	jmp    0x1009610a
10096105:	1b c0                	sbb    eax,eax
10096107:	83 c8 01             	or     eax,0x1
1009610a:	85 c0                	test   eax,eax
1009610c:	75 20                	jne    0x1009612e
1009610e:	ff 76 08             	push   DWORD PTR [esi+0x8]
10096111:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10096117:	83 c4 04             	add    esp,0x4
1009611a:	89 87 e4 00 00 00    	mov    DWORD PTR [edi+0xe4],eax
10096120:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10096127:	5f                   	pop    edi
10096128:	5e                   	pop    esi
10096129:	5b                   	pop    ebx
1009612a:	5d                   	pop    ebp
1009612b:	c2 04 00             	ret    0x4
1009612e:	68 0c a8 1c 10       	push   0x101ca80c
10096133:	53                   	push   ebx
10096134:	e8 67 4a f7 ff       	call   0x1000aba0
10096139:	83 c4 08             	add    esp,0x8
1009613c:	85 c0                	test   eax,eax
1009613e:	74 20                	je     0x10096160
10096140:	ff 76 08             	push   DWORD PTR [esi+0x8]
10096143:	ff 15 54 30 22 10    	call   DWORD PTR ds:0x10223054
10096149:	83 c4 04             	add    esp,0x4
1009614c:	89 87 e8 00 00 00    	mov    DWORD PTR [edi+0xe8],eax
10096152:	c7 46 0c 01 00 00 00 	mov    DWORD PTR [esi+0xc],0x1
10096159:	5f                   	pop    edi
1009615a:	5e                   	pop    esi
1009615b:	5b                   	pop    ebx
1009615c:	5d                   	pop    ebp
1009615d:	c2 04 00             	ret    0x4
10096160:	56                   	push   esi
10096161:	8b cf                	mov    ecx,edi
10096163:	e8 38 7a f7 ff       	call   0x1000dba0
10096168:	5f                   	pop    edi
10096169:	5e                   	pop    esi
1009616a:	5b                   	pop    ebx
1009616b:	5d                   	pop    ebp
1009616c:	c2 04 00             	ret    0x4
