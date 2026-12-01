
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10061c60 <.text+0x60c60>:
10061c60:	55                   	push   ebp
10061c61:	8b ec                	mov    ebp,esp
10061c63:	56                   	push   esi
10061c64:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10061c67:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10061c6a:	85 f6                	test   esi,esi
10061c6c:	75 13                	jne    0x10061c81
10061c6e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10061c74:	85 c0                	test   eax,eax
10061c76:	74 06                	je     0x10061c7e
10061c78:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10061c7e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10061c81:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10061c87:	85 c9                	test   ecx,ecx
10061c89:	74 07                	je     0x10061c92
10061c8b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10061c8e:	85 c0                	test   eax,eax
10061c90:	75 27                	jne    0x10061cb9
10061c92:	68 68 03 00 00       	push   0x368
10061c97:	51                   	push   ecx
10061c98:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10061c9e:	83 c4 08             	add    esp,0x8
10061ca1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10061ca4:	85 c0                	test   eax,eax
10061ca6:	74 0c                	je     0x10061cb4
10061ca8:	c7 00 80 66 1b 10    	mov    DWORD PTR [eax],0x101b6680
10061cae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10061cb1:	5e                   	pop    esi
10061cb2:	5d                   	pop    ebp
10061cb3:	c3                   	ret
10061cb4:	33 c0                	xor    eax,eax
10061cb6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10061cb9:	5e                   	pop    esi
10061cba:	5d                   	pop    ebp
10061cbb:	c3                   	ret
