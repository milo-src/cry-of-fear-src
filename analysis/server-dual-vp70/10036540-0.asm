
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10036540 <.text+0x35540>:
10036540:	53                   	push   ebx
10036541:	56                   	push   esi
10036542:	57                   	push   edi
10036543:	8b f9                	mov    edi,ecx
10036545:	bb 14 25 00 00       	mov    ebx,0x2514
1003654a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
10036550:	8b 87 60 01 00 00    	mov    eax,DWORD PTR [edi+0x160]
10036556:	8b 34 03             	mov    esi,DWORD PTR [ebx+eax*1]
10036559:	85 f6                	test   esi,esi
1003655b:	74 3b                	je     0x10036598
1003655d:	0f 1f 00             	nop    DWORD PTR [eax]
10036560:	8b 06                	mov    eax,DWORD PTR [esi]
10036562:	8b ce                	mov    ecx,esi
10036564:	ff 90 74 01 00 00    	call   DWORD PTR [eax+0x174]
1003656a:	85 c0                	test   eax,eax
1003656c:	74 20                	je     0x1003658e
1003656e:	8b 88 68 01 00 00    	mov    ecx,DWORD PTR [eax+0x168]
10036574:	3b 8f 04 02 00 00    	cmp    ecx,DWORD PTR [edi+0x204]
1003657a:	75 12                	jne    0x1003658e
1003657c:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
10036582:	8b 89 dc 05 00 00    	mov    ecx,DWORD PTR [ecx+0x5dc]
10036588:	89 88 e4 01 00 00    	mov    DWORD PTR [eax+0x1e4],ecx
1003658e:	8b b6 64 01 00 00    	mov    esi,DWORD PTR [esi+0x164]
10036594:	85 f6                	test   esi,esi
10036596:	75 c8                	jne    0x10036560
10036598:	83 c3 04             	add    ebx,0x4
1003659b:	81 fb 2c 25 00 00    	cmp    ebx,0x252c
100365a1:	7c ad                	jl     0x10036550
100365a3:	bb 14 25 00 00       	mov    ebx,0x2514
100365a8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
100365af:	00 
100365b0:	8b b7 60 01 00 00    	mov    esi,DWORD PTR [edi+0x160]
100365b6:	8b 34 33             	mov    esi,DWORD PTR [ebx+esi*1]
100365b9:	85 f6                	test   esi,esi
100365bb:	74 3b                	je     0x100365f8
100365bd:	0f 1f 00             	nop    DWORD PTR [eax]
100365c0:	8b 06                	mov    eax,DWORD PTR [esi]
100365c2:	8b ce                	mov    ecx,esi
100365c4:	ff 90 74 01 00 00    	call   DWORD PTR [eax+0x174]
100365ca:	85 c0                	test   eax,eax
100365cc:	74 20                	je     0x100365ee
100365ce:	8b 88 68 01 00 00    	mov    ecx,DWORD PTR [eax+0x168]
100365d4:	3b 8f 00 02 00 00    	cmp    ecx,DWORD PTR [edi+0x200]
100365da:	75 12                	jne    0x100365ee
100365dc:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
100365e2:	8b 89 e0 05 00 00    	mov    ecx,DWORD PTR [ecx+0x5e0]
100365e8:	89 88 e4 01 00 00    	mov    DWORD PTR [eax+0x1e4],ecx
100365ee:	8b b6 64 01 00 00    	mov    esi,DWORD PTR [esi+0x164]
100365f4:	85 f6                	test   esi,esi
100365f6:	75 c8                	jne    0x100365c0
100365f8:	83 c3 04             	add    ebx,0x4
100365fb:	81 fb 2c 25 00 00    	cmp    ebx,0x252c
10036601:	7c ad                	jl     0x100365b0
10036603:	5f                   	pop    edi
10036604:	5e                   	pop    esi
10036605:	5b                   	pop    ebx
10036606:	c3                   	ret
