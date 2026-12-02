
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011d91f <.text+0x11c91f>:
1011d91f:	83 bf f0 01 00 00 00 	cmp    DWORD PTR [edi+0x1f0],0x0
1011d926:	0f 84 8a 00 00 00    	je     0x1011d9b6
1011d92c:	f3 0f 10 82 08 03 00 	movss  xmm0,DWORD PTR [edx+0x308]
1011d933:	00 
1011d934:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
1011d939:	e8 e2 d1 ff ff       	call   0x1011ab20
1011d93e:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
1011d941:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1011d946:	0f 2f 45 f8          	comiss xmm0,DWORD PTR [ebp-0x8]
1011d94a:	72 6a                	jb     0x1011d9b6
1011d94c:	8b 87 68 01 00 00    	mov    eax,DWORD PTR [edi+0x168]
1011d952:	6b d8 2c             	imul   ebx,eax,0x2c
1011d955:	f6 83 ac 18 23 10 20 	test   BYTE PTR [ebx+0x102318ac],0x20
1011d95c:	75 58                	jne    0x1011d9b6
1011d95e:	8b 9b a4 18 23 10    	mov    ebx,DWORD PTR [ebx+0x102318a4]
1011d964:	83 f8 17             	cmp    eax,0x17
1011d967:	75 08                	jne    0x1011d971
1011d969:	89 9f e4 01 00 00    	mov    DWORD PTR [edi+0x1e4],ebx
1011d96f:	eb 3b                	jmp    0x1011d9ac
1011d971:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1011d977:	8b 97 dc 01 00 00    	mov    edx,DWORD PTR [edi+0x1dc]
1011d97d:	8b b7 e4 01 00 00    	mov    esi,DWORD PTR [edi+0x1e4]
1011d983:	2b de                	sub    ebx,esi
1011d985:	8b 84 91 40 25 00 00 	mov    eax,DWORD PTR [ecx+edx*4+0x2540]
1011d98c:	3b d8                	cmp    ebx,eax
1011d98e:	0f 4d d8             	cmovge ebx,eax
1011d991:	8d 04 33             	lea    eax,[ebx+esi*1]
1011d994:	89 87 e4 01 00 00    	mov    DWORD PTR [edi+0x1e4],eax
1011d99a:	29 9c 91 40 25 00 00 	sub    DWORD PTR [ecx+edx*4+0x2540],ebx
1011d9a1:	8b 8f 60 01 00 00    	mov    ecx,DWORD PTR [edi+0x160]
1011d9a7:	e8 04 85 fd ff       	call   0x100f5eb0
1011d9ac:	c7 87 f0 01 00 00 00 	mov    DWORD PTR [edi+0x1f0],0x0
1011d9b3:	00 00 00 
