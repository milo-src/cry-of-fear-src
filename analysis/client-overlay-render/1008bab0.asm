
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008bab0 <.text+0x8aab0>:
1008bab0:	55                   	push   ebp
1008bab1:	8b ec                	mov    ebp,esp
1008bab3:	51                   	push   ecx
1008bab4:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
1008baba:	a1 78 d5 18 10       	mov    eax,ds:0x1018d578
1008babf:	8b 0d b0 58 54 10    	mov    ecx,DWORD PTR ds:0x105458b0
1008bac5:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1008bac8:	85 c0                	test   eax,eax
1008baca:	74 44                	je     0x1008bb10
1008bacc:	83 f9 03             	cmp    ecx,0x3
1008bacf:	75 3f                	jne    0x1008bb10
1008bad1:	85 c0                	test   eax,eax
1008bad3:	74 09                	je     0x1008bade
1008bad5:	83 b8 9c 00 00 00 0f 	cmp    DWORD PTR [eax+0x9c],0xf
1008badc:	75 2c                	jne    0x1008bb0a
1008bade:	a1 6c 58 54 10       	mov    eax,ds:0x1054586c
1008bae3:	83 e8 00             	sub    eax,0x0
1008bae6:	74 76                	je     0x1008bb5e
1008bae8:	83 e8 02             	sub    eax,0x2
1008baeb:	74 38                	je     0x1008bb25
1008baed:	83 e8 01             	sub    eax,0x1
1008baf0:	75 18                	jne    0x1008bb0a
1008baf2:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1008baf7:	0f 2f 05 b8 58 54 10 	comiss xmm0,DWORD PTR ds:0x105458b8
1008bafe:	76 5e                	jbe    0x1008bb5e
1008bb00:	c7 05 6c 58 54 10 01 	mov    DWORD PTR ds:0x1054586c,0x1
1008bb07:	00 00 00 
1008bb0a:	33 c0                	xor    eax,eax
1008bb0c:	8b e5                	mov    esp,ebp
1008bb0e:	5d                   	pop    ebp
1008bb0f:	c3                   	ret
1008bb10:	83 f9 07             	cmp    ecx,0x7
1008bb13:	75 c9                	jne    0x1008bade
1008bb15:	80 3d fc a3 18 10 00 	cmp    BYTE PTR ds:0x1018a3fc,0x0
1008bb1c:	74 ec                	je     0x1008bb0a
1008bb1e:	8d 41 fa             	lea    eax,[ecx-0x6]
1008bb21:	8b e5                	mov    esp,ebp
1008bb23:	5d                   	pop    ebp
1008bb24:	c3                   	ret
1008bb25:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1008bb2a:	0f 2f 05 b8 58 54 10 	comiss xmm0,DWORD PTR ds:0x105458b8
1008bb31:	76 2b                	jbe    0x1008bb5e
1008bb33:	c7 05 6c 58 54 10 00 	mov    DWORD PTR ds:0x1054586c,0x0
1008bb3a:	00 00 00 
1008bb3d:	f3 0f 11 05 54 06 55 	movss  DWORD PTR ds:0x10550654,xmm0
1008bb44:	10 
1008bb45:	c7 05 24 06 55 10 02 	mov    DWORD PTR ds:0x10550624,0x2
1008bb4c:	00 00 00 
1008bb4f:	83 f9 02             	cmp    ecx,0x2
1008bb52:	74 0a                	je     0x1008bb5e
1008bb54:	c7 05 24 06 55 10 00 	mov    DWORD PTR ds:0x10550624,0x0
1008bb5b:	00 00 00 
1008bb5e:	b8 01 00 00 00       	mov    eax,0x1
1008bb63:	8b e5                	mov    esp,ebp
1008bb65:	5d                   	pop    ebp
1008bb66:	c3                   	ret
