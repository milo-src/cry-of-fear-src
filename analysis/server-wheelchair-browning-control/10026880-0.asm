
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10026880 <.text+0x25880>:
10026880:	56                   	push   esi
10026881:	8b f1                	mov    esi,ecx
10026883:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10026889:	8b 86 dc 01 00 00    	mov    eax,DWORD PTR [esi+0x1dc]
1002688f:	8b 94 81 40 25 00 00 	mov    edx,DWORD PTR [ecx+eax*4+0x2540]
10026896:	85 d2                	test   edx,edx
10026898:	0f 8e fe 00 00 00    	jle    0x1002699c
1002689e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100268a3:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
100268aa:	00 
100268ab:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
100268ae:	0f 87 e8 00 00 00    	ja     0x1002699c
100268b4:	8b 86 28 01 00 00    	mov    eax,DWORD PTR [esi+0x128]
100268ba:	83 f8 01             	cmp    eax,0x1
100268bd:	0f 84 d9 00 00 00    	je     0x1002699c
100268c3:	83 f8 02             	cmp    eax,0x2
100268c6:	0f 8f d0 00 00 00    	jg     0x1002699c
100268cc:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
100268d3:	0f 85 c3 00 00 00    	jne    0x1002699c
100268d9:	b8 0d 00 00 00       	mov    eax,0xd
100268de:	2b 86 e4 01 00 00    	sub    eax,DWORD PTR [esi+0x1e4]
100268e4:	3b c2                	cmp    eax,edx
100268e6:	7d 08                	jge    0x100268f0
100268e8:	85 c0                	test   eax,eax
100268ea:	0f 84 ac 00 00 00    	je     0x1002699c
100268f0:	c7 86 38 01 00 00 00 	mov    DWORD PTR [esi+0x138],0x0
100268f7:	00 00 00 
100268fa:	c7 86 28 01 00 00 02 	mov    DWORD PTR [esi+0x128],0x2
10026901:	00 00 00 
10026904:	85 c9                	test   ecx,ecx
10026906:	74 38                	je     0x10026940
10026908:	81 c1 90 03 00 00    	add    ecx,0x390
1002690e:	e8 6d 0e ff ff       	call   0x10017780
10026913:	85 c0                	test   eax,eax
10026915:	74 29                	je     0x10026940
10026917:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1002691d:	68 54 b6 1a 10       	push   0x101ab654
10026922:	81 c1 90 03 00 00    	add    ecx,0x390
10026928:	e8 73 0e ff ff       	call   0x100177a0
1002692d:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10026930:	50                   	push   eax
10026931:	e8 ca 1e ff ff       	call   0x10018800
10026936:	83 c4 04             	add    esp,0x4
10026939:	8b c8                	mov    ecx,eax
1002693b:	e8 d0 02 06 00       	call   0x10086c10
10026940:	6a 00                	push   0x0
10026942:	6a 00                	push   0x0
10026944:	51                   	push   ecx
10026945:	c7 04 24 00 00 40 40 	mov    DWORD PTR [esp],0x40400000
1002694c:	8b ce                	mov    ecx,esi
1002694e:	6a 03                	push   0x3
10026950:	6a 0d                	push   0xd
10026952:	c7 86 e4 01 00 00 00 	mov    DWORD PTR [esi+0x1e4],0x0
10026959:	00 00 00 
1002695c:	e8 ff 5b 0f 00       	call   0x1011c560
10026961:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10026967:	6a 64                	push   0x64
10026969:	6a 00                	push   0x0
1002696b:	83 ec 08             	sub    esp,0x8
1002696e:	c6 86 f8 01 00 00 01 	mov    BYTE PTR [esi+0x1f8],0x1
10026975:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10026978:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002697f:	3f 
10026980:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10026987:	68 9c b5 1a 10       	push   0x101ab59c
1002698c:	6a 01                	push   0x1
1002698e:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10026994:	e8 57 60 0d 00       	call   0x100fc9f0
10026999:	83 c4 1c             	add    esp,0x1c
1002699c:	5e                   	pop    esi
1002699d:	c3                   	ret
