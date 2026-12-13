
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10063a80 <.text+0x62a80>:
10063a80:	55                   	push   ebp
10063a81:	8b ec                	mov    ebp,esp
10063a83:	56                   	push   esi
10063a84:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10063a87:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10063a8a:	85 f6                	test   esi,esi
10063a8c:	75 13                	jne    0x10063aa1
10063a8e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10063a94:	85 c0                	test   eax,eax
10063a96:	74 06                	je     0x10063a9e
10063a98:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10063a9e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10063aa1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10063aa7:	85 c9                	test   ecx,ecx
10063aa9:	74 07                	je     0x10063ab2
10063aab:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10063aae:	85 c0                	test   eax,eax
10063ab0:	75 27                	jne    0x10063ad9
10063ab2:	68 08 02 00 00       	push   0x208
10063ab7:	51                   	push   ecx
10063ab8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10063abe:	83 c4 08             	add    esp,0x8
10063ac1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10063ac4:	85 c0                	test   eax,eax
10063ac6:	74 0c                	je     0x10063ad4
10063ac8:	c7 00 3c 70 1b 10    	mov    DWORD PTR [eax],0x101b703c
10063ace:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10063ad1:	5e                   	pop    esi
10063ad2:	5d                   	pop    ebp
10063ad3:	c3                   	ret
10063ad4:	33 c0                	xor    eax,eax
10063ad6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10063ad9:	5e                   	pop    esi
10063ada:	5d                   	pop    ebp
10063adb:	c3                   	ret
