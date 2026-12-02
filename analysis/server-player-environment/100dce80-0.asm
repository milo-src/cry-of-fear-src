
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100dce80 <.text+0xdbe80>:
100dce80:	55                   	push   ebp
100dce81:	8b ec                	mov    ebp,esp
100dce83:	83 ec 08             	sub    esp,0x8
100dce86:	56                   	push   esi
100dce87:	8b f1                	mov    esi,ecx
100dce89:	89 75 fc             	mov    DWORD PTR [ebp-0x4],esi
100dce8c:	f7 86 0c 03 00 00 00 	test   DWORD PTR [esi+0x30c],0xffffc000
100dce93:	c0 ff ff 
100dce96:	0f 84 36 01 00 00    	je     0x100dcfd2
100dce9c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100dcea1:	f3 0f 10 05 80 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1380
100dcea8:	10 
100dcea9:	f3 0f 10 10          	movss  xmm2,DWORD PTR [eax]
100dcead:	0f 28 ca             	movaps xmm1,xmm2
100dceb0:	f3 0f 5c 8e 9c 24 00 	subss  xmm1,DWORD PTR [esi+0x249c]
100dceb7:	00 
100dceb8:	0f 54 0d 80 1f 1a 10 	andps  xmm1,XMMWORD PTR ds:0x101a1f80
100dcebf:	0f 2f c1             	comiss xmm0,xmm1
100dcec2:	0f 87 0a 01 00 00    	ja     0x100dcfd2
100dcec8:	57                   	push   edi
100dcec9:	f3 0f 11 96 9c 24 00 	movss  DWORD PTR [esi+0x249c],xmm2
100dced0:	00 
100dced1:	33 ff                	xor    edi,edi
100dced3:	b8 00 80 00 00       	mov    eax,0x8000
100dced8:	8b cf                	mov    ecx,edi
100dceda:	d3 e0                	shl    eax,cl
100dcedc:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
100dcedf:	85 86 0c 03 00 00    	test   DWORD PTR [esi+0x30c],eax
100dcee5:	0f 84 dc 00 00 00    	je     0x100dcfc7
100dceeb:	83 ff 07             	cmp    edi,0x7
100dceee:	77 67                	ja     0x100dcf57
100dcef0:	ff 24 bd d8 cf 0d 10 	jmp    DWORD PTR [edi*4+0x100dcfd8]
100dcef7:	b1 02                	mov    cl,0x2
100dcef9:	eb 5e                	jmp    0x100dcf59
100dcefb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100dcefe:	8b 16                	mov    edx,DWORD PTR [esi]
100dcf00:	6a 00                	push   0x0
100dcf02:	51                   	push   ecx
100dcf03:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100dcf0a:	8b ce                	mov    ecx,esi
100dcf0c:	50                   	push   eax
100dcf0d:	50                   	push   eax
100dcf0e:	ff 52 64             	call   DWORD PTR [edx+0x64]
100dcf11:	b1 05                	mov    cl,0x5
100dcf13:	eb 44                	jmp    0x100dcf59
100dcf15:	8b 86 c0 24 00 00    	mov    eax,DWORD PTR [esi+0x24c0]
100dcf1b:	8b 8e c4 24 00 00    	mov    ecx,DWORD PTR [esi+0x24c4]
100dcf21:	3b c1                	cmp    eax,ecx
100dcf23:	7e 2e                	jle    0x100dcf53
100dcf25:	2b c1                	sub    eax,ecx
100dcf27:	be 0a 00 00 00       	mov    esi,0xa
100dcf2c:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100dcf2f:	3b c6                	cmp    eax,esi
100dcf31:	6a 00                	push   0x0
100dcf33:	0f 4c f0             	cmovl  esi,eax
100dcf36:	51                   	push   ecx
100dcf37:	8b 01                	mov    eax,DWORD PTR [ecx]
100dcf39:	66 0f 6e c6          	movd   xmm0,esi
100dcf3d:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100dcf40:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100dcf45:	ff 50 68             	call   DWORD PTR [eax+0x68]
100dcf48:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100dcf4b:	01 b0 c4 24 00 00    	add    DWORD PTR [eax+0x24c4],esi
100dcf51:	8b f0                	mov    esi,eax
100dcf53:	b1 04                	mov    cl,0x4
100dcf55:	eb 02                	jmp    0x100dcf59
100dcf57:	32 c9                	xor    cl,cl
100dcf59:	8a 84 37 10 03 00 00 	mov    al,BYTE PTR [edi+esi*1+0x310]
100dcf60:	84 c0                	test   al,al
100dcf62:	74 5c                	je     0x100dcfc0
100dcf64:	83 ff 01             	cmp    edi,0x1
100dcf67:	75 06                	jne    0x100dcf6f
100dcf69:	3c 02                	cmp    al,0x2
100dcf6b:	72 0d                	jb     0x100dcf7a
100dcf6d:	eb 31                	jmp    0x100dcfa0
100dcf6f:	8a c8                	mov    cl,al
100dcf71:	83 ff 02             	cmp    edi,0x2
100dcf74:	75 24                	jne    0x100dcf9a
100dcf76:	3c 05                	cmp    al,0x5
100dcf78:	73 20                	jae    0x100dcf9a
100dcf7a:	83 be d0 22 00 00 00 	cmp    DWORD PTR [esi+0x22d0],0x0
100dcf81:	8a c8                	mov    cl,al
100dcf83:	74 15                	je     0x100dcf9a
100dcf85:	c6 84 37 10 03 00 00 	mov    BYTE PTR [edi+esi*1+0x310],0x0
100dcf8c:	00 
100dcf8d:	ff 8e d0 22 00 00    	dec    DWORD PTR [esi+0x22d0]
100dcf93:	8a 8c 37 10 03 00 00 	mov    cl,BYTE PTR [edi+esi*1+0x310]
100dcf9a:	8a c1                	mov    al,cl
100dcf9c:	84 c0                	test   al,al
100dcf9e:	74 0b                	je     0x100dcfab
100dcfa0:	2c 01                	sub    al,0x1
100dcfa2:	88 84 37 10 03 00 00 	mov    BYTE PTR [edi+esi*1+0x310],al
100dcfa9:	75 1c                	jne    0x100dcfc7
100dcfab:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
100dcfae:	f7 d0                	not    eax
100dcfb0:	c6 84 37 10 03 00 00 	mov    BYTE PTR [edi+esi*1+0x310],0x0
100dcfb7:	00 
100dcfb8:	21 86 0c 03 00 00    	and    DWORD PTR [esi+0x30c],eax
100dcfbe:	eb 07                	jmp    0x100dcfc7
100dcfc0:	88 8c 37 10 03 00 00 	mov    BYTE PTR [edi+esi*1+0x310],cl
100dcfc7:	47                   	inc    edi
100dcfc8:	83 ff 08             	cmp    edi,0x8
100dcfcb:	0f 8c 02 ff ff ff    	jl     0x100dced3
100dcfd1:	5f                   	pop    edi
100dcfd2:	5e                   	pop    esi
100dcfd3:	8b e5                	mov    esp,ebp
100dcfd5:	5d                   	pop    ebp
100dcfd6:	c3                   	ret
