
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10092260 <.text+0x91260>:
10092260:	55                   	push   ebp
10092261:	8b ec                	mov    ebp,esp
10092263:	56                   	push   esi
10092264:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10092267:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1009226a:	85 f6                	test   esi,esi
1009226c:	75 13                	jne    0x10092281
1009226e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10092274:	85 c0                	test   eax,eax
10092276:	74 06                	je     0x1009227e
10092278:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1009227e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10092281:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10092287:	85 c9                	test   ecx,ecx
10092289:	74 07                	je     0x10092292
1009228b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1009228e:	85 c0                	test   eax,eax
10092290:	75 27                	jne    0x100922b9
10092292:	68 dc 00 00 00       	push   0xdc
10092297:	51                   	push   ecx
10092298:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1009229e:	83 c4 08             	add    esp,0x8
100922a1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100922a4:	85 c0                	test   eax,eax
100922a6:	74 0c                	je     0x100922b4
100922a8:	c7 00 90 2f 1c 10    	mov    DWORD PTR [eax],0x101c2f90
100922ae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100922b1:	5e                   	pop    esi
100922b2:	5d                   	pop    ebp
100922b3:	c3                   	ret
100922b4:	33 c0                	xor    eax,eax
100922b6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100922b9:	5e                   	pop    esi
100922ba:	5d                   	pop    ebp
100922bb:	c3                   	ret
