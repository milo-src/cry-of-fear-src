
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10050050 <.text+0x4f050>:
10050050:	55                   	push   ebp
10050051:	8b ec                	mov    ebp,esp
10050053:	56                   	push   esi
10050054:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10050057:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1005005a:	85 f6                	test   esi,esi
1005005c:	75 13                	jne    0x10050071
1005005e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10050064:	85 c0                	test   eax,eax
10050066:	74 06                	je     0x1005006e
10050068:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1005006e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10050071:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10050077:	85 c9                	test   ecx,ecx
10050079:	74 07                	je     0x10050082
1005007b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1005007e:	85 c0                	test   eax,eax
10050080:	75 27                	jne    0x100500a9
10050082:	68 f8 01 00 00       	push   0x1f8
10050087:	51                   	push   ecx
10050088:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1005008e:	83 c4 08             	add    esp,0x8
10050091:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10050094:	85 c0                	test   eax,eax
10050096:	74 0c                	je     0x100500a4
10050098:	c7 00 24 20 1b 10    	mov    DWORD PTR [eax],0x101b2024
1005009e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100500a1:	5e                   	pop    esi
100500a2:	5d                   	pop    ebp
100500a3:	c3                   	ret
100500a4:	33 c0                	xor    eax,eax
100500a6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100500a9:	5e                   	pop    esi
100500aa:	5d                   	pop    ebp
100500ab:	c3                   	ret
