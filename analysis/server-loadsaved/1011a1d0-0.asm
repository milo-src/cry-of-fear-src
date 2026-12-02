
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011a1d0 <.text+0x1191d0>:
1011a1d0:	55                   	push   ebp
1011a1d1:	8b ec                	mov    ebp,esp
1011a1d3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011a1d8:	56                   	push   esi
1011a1d9:	be 01 00 00 00       	mov    esi,0x1
1011a1de:	39 b0 90 00 00 00    	cmp    DWORD PTR [eax+0x90],esi
1011a1e4:	7c 30                	jl     0x1011a216
1011a1e6:	57                   	push   edi
1011a1e7:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1011a1ea:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
1011a1f0:	56                   	push   esi
1011a1f1:	e8 8a f4 ff ff       	call   0x10119680
1011a1f6:	83 c4 04             	add    esp,0x4
1011a1f9:	85 c0                	test   eax,eax
1011a1fb:	74 0a                	je     0x1011a207
1011a1fd:	50                   	push   eax
1011a1fe:	57                   	push   edi
1011a1ff:	e8 7c ff ff ff       	call   0x1011a180
1011a204:	83 c4 08             	add    esp,0x8
1011a207:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011a20c:	46                   	inc    esi
1011a20d:	3b b0 90 00 00 00    	cmp    esi,DWORD PTR [eax+0x90]
1011a213:	7e db                	jle    0x1011a1f0
1011a215:	5f                   	pop    edi
1011a216:	5e                   	pop    esi
1011a217:	5d                   	pop    ebp
1011a218:	c3                   	ret
