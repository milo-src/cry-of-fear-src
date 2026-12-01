
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10040330 <.text+0x3f330>:
10040330:	55                   	push   ebp
10040331:	8b ec                	mov    ebp,esp
10040333:	56                   	push   esi
10040334:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10040337:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1004033a:	85 f6                	test   esi,esi
1004033c:	75 13                	jne    0x10040351
1004033e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10040344:	85 c0                	test   eax,eax
10040346:	74 06                	je     0x1004034e
10040348:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1004034e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10040351:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10040357:	85 c9                	test   ecx,ecx
10040359:	74 07                	je     0x10040362
1004035b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1004035e:	85 c0                	test   eax,eax
10040360:	75 27                	jne    0x10040389
10040362:	68 c0 03 00 00       	push   0x3c0
10040367:	51                   	push   ecx
10040368:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1004036e:	83 c4 08             	add    esp,0x8
10040371:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10040374:	85 c0                	test   eax,eax
10040376:	74 0c                	je     0x10040384
10040378:	c7 00 7c fb 1a 10    	mov    DWORD PTR [eax],0x101afb7c
1004037e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10040381:	5e                   	pop    esi
10040382:	5d                   	pop    ebp
10040383:	c3                   	ret
10040384:	33 c0                	xor    eax,eax
10040386:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10040389:	5e                   	pop    esi
1004038a:	5d                   	pop    ebp
1004038b:	c3                   	ret
