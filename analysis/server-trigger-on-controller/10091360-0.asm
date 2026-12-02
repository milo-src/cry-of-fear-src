
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10091360 <.text+0x90360>:
10091360:	55                   	push   ebp
10091361:	8b ec                	mov    ebp,esp
10091363:	56                   	push   esi
10091364:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10091367:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1009136a:	85 f6                	test   esi,esi
1009136c:	75 13                	jne    0x10091381
1009136e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10091374:	85 c0                	test   eax,eax
10091376:	74 06                	je     0x1009137e
10091378:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1009137e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091381:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10091387:	85 c9                	test   ecx,ecx
10091389:	74 07                	je     0x10091392
1009138b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1009138e:	85 c0                	test   eax,eax
10091390:	75 27                	jne    0x100913b9
10091392:	68 dc 00 00 00       	push   0xdc
10091397:	51                   	push   ecx
10091398:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1009139e:	83 c4 08             	add    esp,0x8
100913a1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100913a4:	85 c0                	test   eax,eax
100913a6:	74 0c                	je     0x100913b4
100913a8:	c7 00 a8 5e 1c 10    	mov    DWORD PTR [eax],0x101c5ea8
100913ae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100913b1:	5e                   	pop    esi
100913b2:	5d                   	pop    ebp
100913b3:	c3                   	ret
100913b4:	33 c0                	xor    eax,eax
100913b6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100913b9:	5e                   	pop    esi
100913ba:	5d                   	pop    ebp
100913bb:	c3                   	ret
