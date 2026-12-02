
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101081f0 <.text+0x1071f0>:
101081f0:	55                   	push   ebp
101081f1:	8b ec                	mov    ebp,esp
101081f3:	56                   	push   esi
101081f4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
101081f7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101081fa:	85 f6                	test   esi,esi
101081fc:	75 13                	jne    0x10108211
101081fe:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10108204:	85 c0                	test   eax,eax
10108206:	74 06                	je     0x1010820e
10108208:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1010820e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108211:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10108217:	85 c9                	test   ecx,ecx
10108219:	74 07                	je     0x10108222
1010821b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1010821e:	85 c0                	test   eax,eax
10108220:	75 27                	jne    0x10108249
10108222:	68 80 01 00 00       	push   0x180
10108227:	51                   	push   ecx
10108228:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1010822e:	83 c4 08             	add    esp,0x8
10108231:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10108234:	85 c0                	test   eax,eax
10108236:	74 0c                	je     0x10108244
10108238:	c7 00 20 4c 1e 10    	mov    DWORD PTR [eax],0x101e4c20
1010823e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108241:	5e                   	pop    esi
10108242:	5d                   	pop    ebp
10108243:	c3                   	ret
10108244:	33 c0                	xor    eax,eax
10108246:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108249:	5e                   	pop    esi
1010824a:	5d                   	pop    ebp
1010824b:	c3                   	ret
