
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100648d0 <.text+0x638d0>:
100648d0:	55                   	push   ebp
100648d1:	8b ec                	mov    ebp,esp
100648d3:	81 ec 04 01 00 00    	sub    esp,0x104
100648d9:	a1 00 06 19 10       	mov    eax,ds:0x10190600
100648de:	33 c5                	xor    eax,ebp
100648e0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100648e3:	83 3d c8 26 4d 10 00 	cmp    DWORD PTR ds:0x104d26c8,0x0
100648ea:	56                   	push   esi
100648eb:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100648ee:	75 10                	jne    0x10064900
100648f0:	a1 8c fe 18 10       	mov    eax,ds:0x1018fe8c
100648f5:	a3 c8 26 4d 10       	mov    ds:0x104d26c8,eax
100648fa:	40                   	inc    eax
100648fb:	a3 8c fe 18 10       	mov    ds:0x1018fe8c,eax
10064900:	80 3d c7 26 4d 10 00 	cmp    BYTE PTR ds:0x104d26c7,0x0
10064907:	0f 85 1c 01 00 00    	jne    0x10064a29
1006490d:	c6 05 c7 26 4d 10 00 	mov    BYTE PTR ds:0x104d26c7,0x0
10064914:	85 f6                	test   esi,esi
10064916:	0f 84 0d 01 00 00    	je     0x10064a29
1006491c:	68 58 d8 14 10       	push   0x1014d858
10064921:	56                   	push   esi
10064922:	e8 c9 f3 06 00       	call   0x100d3cf0
10064927:	83 c4 08             	add    esp,0x8
1006492a:	ff 35 c8 26 4d 10    	push   DWORD PTR ds:0x104d26c8
10064930:	6a 00                	push   0x0
10064932:	85 c0                	test   eax,eax
10064934:	74 07                	je     0x1006493d
10064936:	68 60 d8 14 10       	push   0x1014d860
1006493b:	eb 05                	jmp    0x10064942
1006493d:	68 7c d8 14 10       	push   0x1014d87c
10064942:	e8 e9 4c 00 00       	call   0x10069630
10064947:	83 c4 0c             	add    esp,0xc
1006494a:	b9 dc a1 18 10       	mov    ecx,0x1018a1dc
1006494f:	8b d0                	mov    edx,eax
10064951:	57                   	push   edi
10064952:	8d 79 01             	lea    edi,[ecx+0x1]
10064955:	8a 01                	mov    al,BYTE PTR [ecx]
10064957:	41                   	inc    ecx
10064958:	84 c0                	test   al,al
1006495a:	75 f9                	jne    0x10064955
1006495c:	2b cf                	sub    ecx,edi
1006495e:	5f                   	pop    edi
1006495f:	83 f9 02             	cmp    ecx,0x2
10064962:	0f 86 ab 00 00 00    	jbe    0x10064a13
10064968:	33 c9                	xor    ecx,ecx
1006496a:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
10064970:	8a 81 dc a1 18 10    	mov    al,BYTE PTR [ecx+0x1018a1dc]
10064976:	8d 49 01             	lea    ecx,[ecx+0x1]
10064979:	88 84 0d fb fe ff ff 	mov    BYTE PTR [ebp+ecx*1-0x105],al
10064980:	84 c0                	test   al,al
10064982:	75 ec                	jne    0x10064970
10064984:	68 58 d8 14 10       	push   0x1014d858
10064989:	56                   	push   esi
1006498a:	e8 61 f3 06 00       	call   0x100d3cf0
1006498f:	83 c4 08             	add    esp,0x8
10064992:	85 c0                	test   eax,eax
10064994:	74 66                	je     0x100649fc
10064996:	33 c9                	xor    ecx,ecx
10064998:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
1006499f:	00 
100649a0:	8a 81 d8 a1 18 10    	mov    al,BYTE PTR [ecx+0x1018a1d8]
100649a6:	8d 49 01             	lea    ecx,[ecx+0x1]
100649a9:	88 84 0d fb fe ff ff 	mov    BYTE PTR [ebp+ecx*1-0x105],al
100649b0:	84 c0                	test   al,al
100649b2:	75 ec                	jne    0x100649a0
100649b4:	8d 8d fc fe ff ff    	lea    ecx,[ebp-0x104]
100649ba:	49                   	dec    ecx
100649bb:	0f 1f 44 00 00       	nop    DWORD PTR [eax+eax*1+0x0]
100649c0:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100649c3:	8d 49 01             	lea    ecx,[ecx+0x1]
100649c6:	84 c0                	test   al,al
100649c8:	75 f6                	jne    0x100649c0
100649ca:	a1 94 d8 14 10       	mov    eax,ds:0x1014d894
100649cf:	ff 35 c8 26 4d 10    	push   DWORD PTR ds:0x104d26c8
100649d5:	89 01                	mov    DWORD PTR [ecx],eax
100649d7:	a1 98 d8 14 10       	mov    eax,ds:0x1014d898
100649dc:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100649df:	66 a1 9c d8 14 10    	mov    ax,ds:0x1014d89c
100649e5:	66 89 41 08          	mov    WORD PTR [ecx+0x8],ax
100649e9:	a0 9e d8 14 10       	mov    al,ds:0x1014d89e
100649ee:	88 41 0a             	mov    BYTE PTR [ecx+0xa],al
100649f1:	8d 85 fc fe ff ff    	lea    eax,[ebp-0x104]
100649f7:	6a 00                	push   0x0
100649f9:	50                   	push   eax
100649fa:	eb 0d                	jmp    0x10064a09
100649fc:	ff 35 c8 26 4d 10    	push   DWORD PTR ds:0x104d26c8
10064a02:	6a 00                	push   0x0
10064a04:	68 dc a1 18 10       	push   0x1018a1dc
10064a09:	e8 22 4c 00 00       	call   0x10069630
10064a0e:	8b d0                	mov    edx,eax
10064a10:	83 c4 0c             	add    esp,0xc
10064a13:	0f b6 05 c7 26 4d 10 	movzx  eax,BYTE PTR ds:0x104d26c7
10064a1a:	85 d2                	test   edx,edx
10064a1c:	b9 01 00 00 00       	mov    ecx,0x1
10064a21:	0f 45 c1             	cmovne eax,ecx
10064a24:	a2 c7 26 4d 10       	mov    ds:0x104d26c7,al
10064a29:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10064a2c:	33 cd                	xor    ecx,ebp
10064a2e:	5e                   	pop    esi
10064a2f:	e8 8c f8 04 00       	call   0x100b42c0
10064a34:	8b e5                	mov    esp,ebp
10064a36:	5d                   	pop    ebp
10064a37:	c3                   	ret
