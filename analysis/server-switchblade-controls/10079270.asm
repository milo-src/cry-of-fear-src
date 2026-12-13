
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10079270 <.text+0x78270>:
10079270:	55                   	push   ebp
10079271:	8b ec                	mov    ebp,esp
10079273:	56                   	push   esi
10079274:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10079277:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1007927a:	85 f6                	test   esi,esi
1007927c:	75 13                	jne    0x10079291
1007927e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10079284:	85 c0                	test   eax,eax
10079286:	74 06                	je     0x1007928e
10079288:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1007928e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10079291:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10079297:	85 c9                	test   ecx,ecx
10079299:	74 07                	je     0x100792a2
1007929b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1007929e:	85 c0                	test   eax,eax
100792a0:	75 27                	jne    0x100792c9
100792a2:	68 08 02 00 00       	push   0x208
100792a7:	51                   	push   ecx
100792a8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100792ae:	83 c4 08             	add    esp,0x8
100792b1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100792b4:	85 c0                	test   eax,eax
100792b6:	74 0c                	je     0x100792c4
100792b8:	c7 00 08 b8 1b 10    	mov    DWORD PTR [eax],0x101bb808
100792be:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100792c1:	5e                   	pop    esi
100792c2:	5d                   	pop    ebp
100792c3:	c3                   	ret
100792c4:	33 c0                	xor    eax,eax
100792c6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100792c9:	5e                   	pop    esi
100792ca:	5d                   	pop    ebp
100792cb:	c3                   	ret
