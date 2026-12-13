
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10050950 <.text+0x4f950>:
10050950:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10050955:	ba fc 21 1b 10       	mov    edx,0x101b21fc
1005095a:	56                   	push   esi
1005095b:	8b f1                	mov    esi,ecx
1005095d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
10050963:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10050966:	89 10                	mov    DWORD PTR [eax],edx
10050968:	8b 06                	mov    eax,DWORD PTR [esi]
1005096a:	ff 50 30             	call   DWORD PTR [eax+0x30]
1005096d:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
10050973:	85 c9                	test   ecx,ecx
10050975:	74 10                	je     0x10050987
10050977:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1005097c:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10050982:	03 c1                	add    eax,ecx
10050984:	50                   	push   eax
10050985:	eb 05                	jmp    0x1005098c
10050987:	68 0c 22 1b 10       	push   0x101b220c
1005098c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005098f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10050995:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1005099b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005099e:	83 c4 08             	add    esp,0x8
100509a1:	c7 86 68 01 00 00 0a 	mov    DWORD PTR [esi+0x168],0xa
100509a8:	00 00 00 
100509ab:	c7 80 a8 01 00 00 80 	mov    DWORD PTR [eax+0x1a8],0x80
100509b2:	00 00 00 
100509b5:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
100509bc:	c7 86 58 01 00 00 9a 	mov    DWORD PTR [esi+0x158],0x29a
100509c3:	02 00 00 
100509c6:	c7 86 5c 01 00 00 9a 	mov    DWORD PTR [esi+0x15c],0x29a
100509cd:	02 00 00 
100509d0:	75 26                	jne    0x100509f8
100509d2:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
100509d6:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
100509dd:	00 00 00 
100509e0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100509e5:	b9 34 22 1b 10       	mov    ecx,0x101b2234
100509ea:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100509f0:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
100509f6:	74 e8                	je     0x100509e0
100509f8:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
100509fe:	85 c0                	test   eax,eax
10050a00:	74 06                	je     0x10050a08
10050a02:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
10050a08:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10050a0b:	b9 0c 22 1b 10       	mov    ecx,0x101b220c
10050a10:	c7 80 60 01 00 00 f5 	mov    DWORD PTR [eax+0x160],0xf5
10050a17:	00 00 00 
10050a1a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10050a1f:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10050a25:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
10050a2b:	8b ce                	mov    ecx,esi
10050a2d:	5e                   	pop    esi
10050a2e:	e9 1d c7 0c 00       	jmp    0x1011d150
