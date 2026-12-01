
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100406c0 <.text+0x3f6c0>:
100406c0:	55                   	push   ebp
100406c1:	8b ec                	mov    ebp,esp
100406c3:	56                   	push   esi
100406c4:	8b f1                	mov    esi,ecx
100406c6:	8b 06                	mov    eax,DWORD PTR [esi]
100406c8:	ff 90 9c 00 00 00    	call   DWORD PTR [eax+0x9c]
100406ce:	f3 0f 10 4d 0c       	movss  xmm1,DWORD PTR [ebp+0xc]
100406d3:	85 c0                	test   eax,eax
100406d5:	74 0d                	je     0x100406e4
100406d7:	0f 2f 0d 2c b9 1a 10 	comiss xmm1,DWORD PTR ds:0x101ab92c
100406de:	0f 83 81 00 00 00    	jae    0x10040765
100406e4:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
100406e9:	0f 2f 05 d8 1d 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1dd8
100406f0:	76 73                	jbe    0x10040765
100406f2:	0f 2f 0d 84 13 1a 10 	comiss xmm1,DWORD PTR ds:0x101a1384
100406f9:	76 6a                	jbe    0x10040765
100406fb:	f3 0f 10 05 d8 fe 1a 	movss  xmm0,DWORD PTR ds:0x101afed8
10040702:	10 
10040703:	0f 2f c1             	comiss xmm0,xmm1
10040706:	72 5d                	jb     0x10040765
10040708:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004070d:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10040711:	0f 2f 86 bc 03 00 00 	comiss xmm0,DWORD PTR [esi+0x3bc]
10040718:	72 4b                	jb     0x10040765
1004071a:	8b 06                	mov    eax,DWORD PTR [esi]
1004071c:	8b ce                	mov    ecx,esi
1004071e:	ff 90 9c 00 00 00    	call   DWORD PTR [eax+0x9c]
10040724:	85 c0                	test   eax,eax
10040726:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004072b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1004072f:	74 1a                	je     0x1004074b
10040731:	f3 0f 58 05 24 97 1a 	addss  xmm0,DWORD PTR ds:0x101a9724
10040738:	10 
10040739:	b8 01 00 00 00       	mov    eax,0x1
1004073e:	f3 0f 11 86 bc 03 00 	movss  DWORD PTR [esi+0x3bc],xmm0
10040745:	00 
10040746:	5e                   	pop    esi
10040747:	5d                   	pop    ebp
10040748:	c2 08 00             	ret    0x8
1004074b:	f3 0f 58 05 80 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1380
10040752:	10 
10040753:	b8 01 00 00 00       	mov    eax,0x1
10040758:	f3 0f 11 86 bc 03 00 	movss  DWORD PTR [esi+0x3bc],xmm0
1004075f:	00 
10040760:	5e                   	pop    esi
10040761:	5d                   	pop    ebp
10040762:	c2 08 00             	ret    0x8
10040765:	33 c0                	xor    eax,eax
10040767:	5e                   	pop    esi
10040768:	5d                   	pop    ebp
10040769:	c2 08 00             	ret    0x8
