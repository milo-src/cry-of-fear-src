
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b9830 <.text+0xb8830>:
100b9830:	55                   	push   ebp
100b9831:	8b ec                	mov    ebp,esp
100b9833:	56                   	push   esi
100b9834:	57                   	push   edi
100b9835:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
100b9838:	8b f1                	mov    esi,ecx
100b983a:	57                   	push   edi
100b983b:	e8 c0 e7 f5 ff       	call   0x10018000
100b9840:	85 c0                	test   eax,eax
100b9842:	75 06                	jne    0x100b984a
100b9844:	5f                   	pop    edi
100b9845:	5e                   	pop    esi
100b9846:	5d                   	pop    ebp
100b9847:	c2 04 00             	ret    0x4
100b984a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100b984d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b9852:	6a 0c                	push   0xc
100b9854:	68 38 6c 21 10       	push   0x10216c38
100b9859:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
100b985f:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b9865:	56                   	push   esi
100b9866:	68 9c 2e 1d 10       	push   0x101d2e9c
100b986b:	85 d2                	test   edx,edx
100b986d:	74 10                	je     0x100b987f
100b986f:	03 c2                	add    eax,edx
100b9871:	8b cf                	mov    ecx,edi
100b9873:	50                   	push   eax
100b9874:	e8 47 15 06 00       	call   0x1011adc0
100b9879:	5f                   	pop    edi
100b987a:	5e                   	pop    esi
100b987b:	5d                   	pop    ebp
100b987c:	c2 04 00             	ret    0x4
100b987f:	03 01                	add    eax,DWORD PTR [ecx]
100b9881:	8b cf                	mov    ecx,edi
100b9883:	50                   	push   eax
100b9884:	e8 37 15 06 00       	call   0x1011adc0
100b9889:	5f                   	pop    edi
100b988a:	5e                   	pop    esi
100b988b:	5d                   	pop    ebp
100b988c:	c2 04 00             	ret    0x4
