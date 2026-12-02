
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005cb40 <.text+0x5bb40>:
1005cb40:	55                   	push   ebp
1005cb41:	8b ec                	mov    ebp,esp
1005cb43:	56                   	push   esi
1005cb44:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1005cb47:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1005cb4a:	85 f6                	test   esi,esi
1005cb4c:	75 13                	jne    0x1005cb61
1005cb4e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1005cb54:	85 c0                	test   eax,eax
1005cb56:	74 06                	je     0x1005cb5e
1005cb58:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1005cb5e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1005cb61:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1005cb67:	85 c9                	test   ecx,ecx
1005cb69:	74 07                	je     0x1005cb72
1005cb6b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1005cb6e:	85 c0                	test   eax,eax
1005cb70:	75 27                	jne    0x1005cb99
1005cb72:	68 f8 01 00 00       	push   0x1f8
1005cb77:	51                   	push   ecx
1005cb78:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1005cb7e:	83 c4 08             	add    esp,0x8
1005cb81:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1005cb84:	85 c0                	test   eax,eax
1005cb86:	74 0c                	je     0x1005cb94
1005cb88:	c7 00 78 4b 1b 10    	mov    DWORD PTR [eax],0x101b4b78
1005cb8e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1005cb91:	5e                   	pop    esi
1005cb92:	5d                   	pop    ebp
1005cb93:	c3                   	ret
1005cb94:	33 c0                	xor    eax,eax
1005cb96:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1005cb99:	5e                   	pop    esi
1005cb9a:	5d                   	pop    ebp
1005cb9b:	c3                   	ret
