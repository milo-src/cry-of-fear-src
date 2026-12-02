
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100858a0 <.text+0x848a0>:
100858a0:	55                   	push   ebp
100858a1:	8b ec                	mov    ebp,esp
100858a3:	51                   	push   ecx
100858a4:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
100858aa:	33 c9                	xor    ecx,ecx
100858ac:	83 3d 40 02 19 10 01 	cmp    DWORD PTR ds:0x10190240,0x1
100858b3:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
100858b6:	89 0d 44 02 19 10    	mov    DWORD PTR ds:0x10190244,ecx
100858bc:	0f 8e 89 00 00 00    	jle    0x1008594b
100858c2:	57                   	push   edi
100858c3:	8b 3d 3c 02 19 10    	mov    edi,DWORD PTR ds:0x1019023c
100858c9:	8b 07                	mov    eax,DWORD PTR [edi]
100858cb:	85 c0                	test   eax,eax
100858cd:	74 77                	je     0x10085946
100858cf:	6b c0 34             	imul   eax,eax,0x34
100858d2:	83 c0 04             	add    eax,0x4
100858d5:	03 c7                	add    eax,edi
100858d7:	74 6d                	je     0x10085946
100858d9:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
100858de:	56                   	push   esi
100858df:	90                   	nop
100858e0:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [eax+0x4]
100858e5:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
100858e9:	0f 2f c8             	comiss xmm1,xmm0
100858ec:	76 37                	jbe    0x10085925
100858ee:	6b c9 34             	imul   ecx,ecx,0x34
100858f1:	8b 34 39             	mov    esi,DWORD PTR [ecx+edi*1]
100858f4:	6b d6 34             	imul   edx,esi,0x34
100858f7:	8b 04 3a             	mov    eax,DWORD PTR [edx+edi*1]
100858fa:	89 04 39             	mov    DWORD PTR [ecx+edi*1],eax
100858fd:	a1 3c 02 19 10       	mov    eax,ds:0x1019023c
10085902:	8b 0d 48 02 19 10    	mov    ecx,DWORD PTR ds:0x10190248
10085908:	89 0c 02             	mov    DWORD PTR [edx+eax*1],ecx
1008590b:	ff 0d 4c 50 54 10    	dec    DWORD PTR ds:0x1054504c
10085911:	8b 0d 44 02 19 10    	mov    ecx,DWORD PTR ds:0x10190244
10085917:	8b 3d 3c 02 19 10    	mov    edi,DWORD PTR ds:0x1019023c
1008591d:	89 35 48 02 19 10    	mov    DWORD PTR ds:0x10190248,esi
10085923:	eb 0c                	jmp    0x10085931
10085925:	6b c1 34             	imul   eax,ecx,0x34
10085928:	8b 0c 38             	mov    ecx,DWORD PTR [eax+edi*1]
1008592b:	89 0d 44 02 19 10    	mov    DWORD PTR ds:0x10190244,ecx
10085931:	6b c1 34             	imul   eax,ecx,0x34
10085934:	8b 04 38             	mov    eax,DWORD PTR [eax+edi*1]
10085937:	85 c0                	test   eax,eax
10085939:	74 0a                	je     0x10085945
1008593b:	6b c0 34             	imul   eax,eax,0x34
1008593e:	83 c0 04             	add    eax,0x4
10085941:	03 c7                	add    eax,edi
10085943:	75 9b                	jne    0x100858e0
10085945:	5e                   	pop    esi
10085946:	5f                   	pop    edi
10085947:	8b e5                	mov    esp,ebp
10085949:	5d                   	pop    ebp
1008594a:	c3                   	ret
1008594b:	68 2c 10 15 10       	push   0x1015102c
10085950:	89 0d 08 50 54 10    	mov    DWORD PTR ds:0x10545008,ecx
10085956:	ff 15 a8 26 1b 10    	call   DWORD PTR ds:0x101b26a8
1008595c:	83 c4 04             	add    esp,0x4
1008595f:	8b e5                	mov    esp,ebp
10085961:	5d                   	pop    ebp
10085962:	c3                   	ret
