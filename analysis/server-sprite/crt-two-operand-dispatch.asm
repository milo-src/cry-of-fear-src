
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10187535 <.text+0x186535>:
10187535:	80 7a 0e 05          	cmp    BYTE PTR [edx+0xe],0x5
10187539:	75 11                	jne    0x1018754c
1018753b:	66 8b 9d 5c ff ff ff 	mov    bx,WORD PTR [ebp-0xa4]
10187542:	80 cf 02             	or     bh,0x2
10187545:	80 e7 fe             	and    bh,0xfe
10187548:	b3 3f                	mov    bl,0x3f
1018754a:	eb 04                	jmp    0x10187550
1018754c:	66 bb 3f 13          	mov    bx,0x133f
10187550:	66 89 9d 5e ff ff ff 	mov    WORD PTR [ebp-0xa2],bx
10187557:	d9 ad 5e ff ff ff    	fldcw  WORD PTR [ebp-0xa2]
1018755d:	bb 1e 1c 1f 10       	mov    ebx,0x101f1c1e
10187562:	d9 e5                	fxam
10187564:	89 95 6c ff ff ff    	mov    DWORD PTR [ebp-0x94],edx
1018756a:	9b dd bd 60 ff ff ff 	fstsw  WORD PTR [ebp-0xa0]
10187571:	c6 85 70 ff ff ff 00 	mov    BYTE PTR [ebp-0x90],0x0
10187578:	d9 c9                	fxch   st(1)
1018757a:	8a 8d 61 ff ff ff    	mov    cl,BYTE PTR [ebp-0x9f]
10187580:	d9 e5                	fxam
10187582:	9b dd bd 60 ff ff ff 	fstsw  WORD PTR [ebp-0xa0]
10187589:	d9 c9                	fxch   st(1)
1018758b:	8a ad 61 ff ff ff    	mov    ch,BYTE PTR [ebp-0x9f]
10187591:	d0 e5                	shl    ch,1
10187593:	d0 fd                	sar    ch,1
10187595:	d0 c5                	rol    ch,1
10187597:	8a c5                	mov    al,ch
10187599:	24 0f                	and    al,0xf
1018759b:	d7                   	xlat   BYTE PTR ds:[ebx]
1018759c:	8a e0                	mov    ah,al
1018759e:	d0 e1                	shl    cl,1
101875a0:	d0 f9                	sar    cl,1
101875a2:	d0 c1                	rol    cl,1
101875a4:	8a c1                	mov    al,cl
101875a6:	24 0f                	and    al,0xf
101875a8:	d7                   	xlat   BYTE PTR ds:[ebx]
101875a9:	d0 e4                	shl    ah,1
101875ab:	d0 e4                	shl    ah,1
101875ad:	0a c4                	or     al,ah
101875af:	0f be c0             	movsx  eax,al
101875b2:	81 e1 04 04 00 00    	and    ecx,0x404
101875b8:	8b da                	mov    ebx,edx
101875ba:	03 d8                	add    ebx,eax
101875bc:	83 c3 10             	add    ebx,0x10
101875bf:	50                   	push   eax
101875c0:	52                   	push   edx
101875c1:	51                   	push   ecx
101875c2:	8b 0b                	mov    ecx,DWORD PTR [ebx]
101875c4:	ff 15 b4 11 1a 10    	call   DWORD PTR ds:0x101a11b4
101875ca:	59                   	pop    ecx
101875cb:	5a                   	pop    edx
101875cc:	58                   	pop    eax
101875cd:	ff 23                	jmp    DWORD PTR [ebx]
