
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c34b0 <.text+0xc24b0>:
100c34b0:	55                   	push   ebp
100c34b1:	8b ec                	mov    ebp,esp
100c34b3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100c34b6:	57                   	push   edi
100c34b7:	8b f9                	mov    edi,ecx
100c34b9:	c7 87 2c 02 00 00 01 	mov    DWORD PTR [edi+0x22c],0x1
100c34c0:	00 00 00 
100c34c3:	83 38 24             	cmp    DWORD PTR [eax],0x24
100c34c6:	74 0b                	je     0x100c34d3
100c34c8:	50                   	push   eax
100c34c9:	e8 92 87 f4 ff       	call   0x1000bc60
100c34ce:	5f                   	pop    edi
100c34cf:	5d                   	pop    ebp
100c34d0:	c2 04 00             	ret    0x4
100c34d3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100c34d6:	56                   	push   esi
100c34d7:	8b b0 0c 02 00 00    	mov    esi,DWORD PTR [eax+0x20c]
100c34dd:	8b 07                	mov    eax,DWORD PTR [edi]
100c34df:	ff 90 48 02 00 00    	call   DWORD PTR [eax+0x248]
100c34e5:	50                   	push   eax
100c34e6:	8b 07                	mov    eax,DWORD PTR [edi]
100c34e8:	6a 00                	push   0x0
100c34ea:	51                   	push   ecx
100c34eb:	8b cf                	mov    ecx,edi
100c34ed:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100c34f4:	8b 80 4c 02 00 00    	mov    eax,DWORD PTR [eax+0x24c]
100c34fa:	ff d0                	call   eax
100c34fc:	51                   	push   ecx
100c34fd:	d9 1c 24             	fstp   DWORD PTR [esp]
100c3500:	ff 35 78 77 21 10    	push   DWORD PTR ds:0x10217778
100c3506:	6a 01                	push   0x1
100c3508:	56                   	push   esi
100c3509:	e8 e2 94 03 00       	call   0x100fc9f0
100c350e:	83 c4 1c             	add    esp,0x1c
100c3511:	c7 87 18 02 00 00 1c 	mov    DWORD PTR [edi+0x218],0x1c
100c3518:	00 00 00 
100c351b:	c7 47 7c 70 30 0c 10 	mov    DWORD PTR [edi+0x7c],0x100c3070
100c3522:	5e                   	pop    esi
100c3523:	5f                   	pop    edi
100c3524:	5d                   	pop    ebp
100c3525:	c2 04 00             	ret    0x4
