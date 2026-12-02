
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101105d0 <.text+0x10f5d0>:
101105d0:	56                   	push   esi
101105d1:	8b f1                	mov    esi,ecx
101105d3:	ba 96 24 1a 10       	mov    edx,0x101a2496
101105d8:	57                   	push   edi
101105d9:	53                   	push   ebx
101105da:	8d be 80 01 00 00    	lea    edi,[esi+0x180]
101105e0:	8b c7                	mov    eax,edi
101105e2:	8a 18                	mov    bl,BYTE PTR [eax]
101105e4:	3a 1a                	cmp    bl,BYTE PTR [edx]
101105e6:	75 1a                	jne    0x10110602
101105e8:	84 db                	test   bl,bl
101105ea:	74 12                	je     0x101105fe
101105ec:	8a 48 01             	mov    cl,BYTE PTR [eax+0x1]
101105ef:	3a 4a 01             	cmp    cl,BYTE PTR [edx+0x1]
101105f2:	75 0e                	jne    0x10110602
101105f4:	83 c0 02             	add    eax,0x2
101105f7:	83 c2 02             	add    edx,0x2
101105fa:	84 c9                	test   cl,cl
101105fc:	75 e4                	jne    0x101105e2
101105fe:	33 c0                	xor    eax,eax
10110600:	eb 05                	jmp    0x10110607
10110602:	1b c0                	sbb    eax,eax
10110604:	83 c8 01             	or     eax,0x1
10110607:	5b                   	pop    ebx
10110608:	85 c0                	test   eax,eax
1011060a:	75 10                	jne    0x1011061c
1011060c:	68 f8 27 1e 10       	push   0x101e27f8
10110611:	6a 01                	push   0x1
10110613:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10110619:	83 c4 08             	add    esp,0x8
1011061c:	b9 96 24 1a 10       	mov    ecx,0x101a2496
10110621:	8d 86 a0 01 00 00    	lea    eax,[esi+0x1a0]
10110627:	8a 10                	mov    dl,BYTE PTR [eax]
10110629:	3a 11                	cmp    dl,BYTE PTR [ecx]
1011062b:	75 1a                	jne    0x10110647
1011062d:	84 d2                	test   dl,dl
1011062f:	74 12                	je     0x10110643
10110631:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10110634:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10110637:	75 0e                	jne    0x10110647
10110639:	83 c0 02             	add    eax,0x2
1011063c:	83 c1 02             	add    ecx,0x2
1011063f:	84 d2                	test   dl,dl
10110641:	75 e4                	jne    0x10110627
10110643:	33 c0                	xor    eax,eax
10110645:	eb 05                	jmp    0x1011064c
10110647:	1b c0                	sbb    eax,eax
10110649:	83 c8 01             	or     eax,0x1
1011064c:	85 c0                	test   eax,eax
1011064e:	75 11                	jne    0x10110661
10110650:	57                   	push   edi
10110651:	68 24 28 1e 10       	push   0x101e2824
10110656:	6a 01                	push   0x1
10110658:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1011065e:	83 c4 0c             	add    esp,0xc
10110661:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10110664:	83 b8 d0 01 00 00 00 	cmp    DWORD PTR [eax+0x1d0],0x0
1011066b:	74 0a                	je     0x10110677
1011066d:	c7 86 80 00 00 00 f0 	mov    DWORD PTR [esi+0x80],0x10115af0
10110674:	5a 11 10 
10110677:	8b ce                	mov    ecx,esi
10110679:	e8 02 b4 ff ff       	call   0x1010ba80
1011067e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10110681:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
10110688:	75 07                	jne    0x10110691
1011068a:	c7 46 7c e0 35 11 10 	mov    DWORD PTR [esi+0x7c],0x101135e0
10110691:	5f                   	pop    edi
10110692:	5e                   	pop    esi
10110693:	c3                   	ret
