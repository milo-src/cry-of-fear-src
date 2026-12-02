
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003c940 <.text+0x3b940>:
1003c940:	55                   	push   ebp
1003c941:	8b ec                	mov    ebp,esp
1003c943:	83 ec 0c             	sub    esp,0xc
1003c946:	8d 45 f4             	lea    eax,[ebp-0xc]
1003c949:	56                   	push   esi
1003c94a:	8b f1                	mov    esi,ecx
1003c94c:	51                   	push   ecx
1003c94d:	c7 04 24 b6 7e b2 3d 	mov    DWORD PTR [esp],0x3db27eb6
1003c954:	50                   	push   eax
1003c955:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003c95b:	e8 40 35 0a 00       	call   0x100dfea0
1003c960:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c965:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
1003c96c:	00 
1003c96d:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
1003c970:	77 5d                	ja     0x1003c9cf
1003c972:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
1003c979:	75 54                	jne    0x1003c9cf
1003c97b:	80 be 78 01 00 00 00 	cmp    BYTE PTR [esi+0x178],0x0
1003c982:	8b ce                	mov    ecx,esi
1003c984:	8b 06                	mov    eax,DWORD PTR [esi]
1003c986:	6a 00                	push   0x0
1003c988:	6a 01                	push   0x1
1003c98a:	74 04                	je     0x1003c990
1003c98c:	6a 10                	push   0x10
1003c98e:	eb 02                	jmp    0x1003c992
1003c990:	6a 00                	push   0x0
1003c992:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
1003c998:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003c99e:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003c9a1:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
1003c9a7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003c9aa:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003c9b0:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1003c9b6:	83 c4 04             	add    esp,0x4
1003c9b9:	50                   	push   eax
1003c9ba:	e8 d1 29 fd ff       	call   0x1000f390
1003c9bf:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003c9c4:	83 c4 08             	add    esp,0x8
1003c9c7:	d8 00                	fadd   DWORD PTR [eax]
1003c9c9:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
1003c9cf:	5e                   	pop    esi
1003c9d0:	8b e5                	mov    esp,ebp
1003c9d2:	5d                   	pop    ebp
1003c9d3:	c3                   	ret
