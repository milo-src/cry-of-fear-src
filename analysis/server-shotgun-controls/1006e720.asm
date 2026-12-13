
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006e720 <.text+0x6d720>:
1006e720:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006e725:	ba 74 90 1b 10       	mov    edx,0x101b9074
1006e72a:	56                   	push   esi
1006e72b:	8b f1                	mov    esi,ecx
1006e72d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
1006e733:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006e736:	89 10                	mov    DWORD PTR [eax],edx
1006e738:	8b 06                	mov    eax,DWORD PTR [esi]
1006e73a:	ff 50 30             	call   DWORD PTR [eax+0x30]
1006e73d:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
1006e743:	c7 86 68 01 00 00 04 	mov    DWORD PTR [esi+0x168],0x4
1006e74a:	00 00 00 
1006e74d:	85 c9                	test   ecx,ecx
1006e74f:	74 10                	je     0x1006e761
1006e751:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006e756:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1006e75c:	03 c1                	add    eax,ecx
1006e75e:	50                   	push   eax
1006e75f:	eb 05                	jmp    0x1006e766
1006e761:	68 84 90 1b 10       	push   0x101b9084
1006e766:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006e769:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006e76f:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1006e775:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1006e778:	83 c4 08             	add    esp,0x8
1006e77b:	c7 86 58 01 00 00 09 	mov    DWORD PTR [esi+0x158],0x9
1006e782:	00 00 00 
1006e785:	c7 86 5c 01 00 00 9a 	mov    DWORD PTR [esi+0x15c],0x29a
1006e78c:	02 00 00 
1006e78f:	c6 86 3c 01 00 00 01 	mov    BYTE PTR [esi+0x13c],0x1
1006e796:	f3 0f 10 82 68 01 00 	movss  xmm0,DWORD PTR [edx+0x168]
1006e79d:	00 
1006e79e:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
1006e7a5:	76 06                	jbe    0x1006e7ad
1006e7a7:	f3 0f 2c c0          	cvttss2si eax,xmm0
1006e7ab:	eb 1c                	jmp    0x1006e7c9
1006e7ad:	0f 2e 05 60 1f 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1f60
1006e7b4:	9f                   	lahf
1006e7b5:	f6 c4 44             	test   ah,0x44
1006e7b8:	7a 0a                	jp     0x1006e7c4
1006e7ba:	c7 86 e4 01 00 00 66 	mov    DWORD PTR [esi+0x1e4],0xfffffd66
1006e7c1:	fd ff ff 
1006e7c4:	b8 05 00 00 00       	mov    eax,0x5
1006e7c9:	89 86 f4 01 00 00    	mov    DWORD PTR [esi+0x1f4],eax
1006e7cf:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
1006e7d6:	75 20                	jne    0x1006e7f8
1006e7d8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
1006e7df:	00 
1006e7e0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006e7e5:	b9 ac 90 1b 10       	mov    ecx,0x101b90ac
1006e7ea:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1006e7f0:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
1006e7f6:	74 e8                	je     0x1006e7e0
1006e7f8:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
1006e7fe:	85 c0                	test   eax,eax
1006e800:	74 06                	je     0x1006e808
1006e802:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
1006e808:	c7 82 60 01 00 00 63 	mov    DWORD PTR [edx+0x160],0x63
1006e80f:	00 00 00 
1006e812:	b9 84 90 1b 10       	mov    ecx,0x101b9084
1006e817:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1006e81c:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1006e822:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
1006e828:	8b ce                	mov    ecx,esi
1006e82a:	5e                   	pop    esi
1006e82b:	e9 20 e9 0a 00       	jmp    0x1011d150
