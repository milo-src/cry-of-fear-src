
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c7640 <.text+0xc6640>:
100c7640:	55                   	push   ebp
100c7641:	8b ec                	mov    ebp,esp
100c7643:	57                   	push   edi
100c7644:	e8 27 2e 04 00       	call   0x1010a470
100c7649:	8b f8                	mov    edi,eax
100c764b:	ff 15 a4 11 1a 10    	call   DWORD PTR ds:0x101a11a4
100c7651:	85 c0                	test   eax,eax
100c7653:	74 0c                	je     0x100c7661
100c7655:	ff 15 a4 11 1a 10    	call   DWORD PTR ds:0x101a11a4
100c765b:	8b c8                	mov    ecx,eax
100c765d:	8b 10                	mov    edx,DWORD PTR [eax]
100c765f:	ff 12                	call   DWORD PTR [edx]
100c7661:	83 ff 04             	cmp    edi,0x4
100c7664:	5f                   	pop    edi
100c7665:	7c 3a                	jl     0x100c76a1
100c7667:	0f 10 05 98 62 1d 10 	movups xmm0,XMMWORD PTR ds:0x101d6298
100c766e:	8b 4d 14             	mov    ecx,DWORD PTR [ebp+0x14]
100c7671:	0f 11 01             	movups XMMWORD PTR [ecx],xmm0
100c7674:	f3 0f 7e 05 a8 62 1d 	movq   xmm0,QWORD PTR ds:0x101d62a8
100c767b:	10 
100c767c:	66 0f d6 41 10       	movq   QWORD PTR [ecx+0x10],xmm0
100c7681:	a1 b0 62 1d 10       	mov    eax,ds:0x101d62b0
100c7686:	89 41 18             	mov    DWORD PTR [ecx+0x18],eax
100c7689:	66 a1 b4 62 1d 10    	mov    ax,ds:0x101d62b4
100c768f:	66 89 41 1c          	mov    WORD PTR [ecx+0x1c],ax
100c7693:	a0 b6 62 1d 10       	mov    al,ds:0x101d62b6
100c7698:	88 41 1e             	mov    BYTE PTR [ecx+0x1e],al
100c769b:	33 c0                	xor    eax,eax
100c769d:	5d                   	pop    ebp
100c769e:	c2 10 00             	ret    0x10
100c76a1:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100c76a4:	85 c0                	test   eax,eax
100c76a6:	74 0a                	je     0x100c76b2
100c76a8:	81 a0 28 02 00 00 7f 	and    DWORD PTR [eax+0x228],0xffffff7f
100c76af:	ff ff ff 
100c76b2:	50                   	push   eax
100c76b3:	b9 88 37 22 10       	mov    ecx,0x10223788
100c76b8:	e8 53 9c f3 ff       	call   0x10001310
100c76bd:	b8 01 00 00 00       	mov    eax,0x1
100c76c2:	5d                   	pop    ebp
100c76c3:	c2 10 00             	ret    0x10
