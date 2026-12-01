
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10018800 <.text+0x17800>:
10018800:	55                   	push   ebp
10018801:	8b ec                	mov    ebp,esp
10018803:	56                   	push   esi
10018804:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10018807:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1001880a:	85 f6                	test   esi,esi
1001880c:	75 13                	jne    0x10018821
1001880e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10018814:	85 c0                	test   eax,eax
10018816:	74 06                	je     0x1001881e
10018818:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1001881e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10018821:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10018827:	85 c9                	test   ecx,ecx
10018829:	74 07                	je     0x10018832
1001882b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1001882e:	85 c0                	test   eax,eax
10018830:	75 27                	jne    0x10018859
10018832:	68 88 03 00 00       	push   0x388
10018837:	51                   	push   ecx
10018838:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1001883e:	83 c4 08             	add    esp,0x8
10018841:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10018844:	85 c0                	test   eax,eax
10018846:	74 0c                	je     0x10018854
10018848:	c7 00 dc 7f 1a 10    	mov    DWORD PTR [eax],0x101a7fdc
1001884e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10018851:	5e                   	pop    esi
10018852:	5d                   	pop    ebp
10018853:	c3                   	ret
10018854:	33 c0                	xor    eax,eax
10018856:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10018859:	5e                   	pop    esi
1001885a:	5d                   	pop    ebp
1001885b:	c3                   	ret
