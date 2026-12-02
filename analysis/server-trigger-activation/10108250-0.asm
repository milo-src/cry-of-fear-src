
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108250 <.text+0x107250>:
10108250:	55                   	push   ebp
10108251:	8b ec                	mov    ebp,esp
10108253:	56                   	push   esi
10108254:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108257:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1010825a:	85 f6                	test   esi,esi
1010825c:	75 13                	jne    0x10108271
1010825e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10108264:	85 c0                	test   eax,eax
10108266:	74 06                	je     0x1010826e
10108268:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1010826e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108271:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10108277:	85 c9                	test   ecx,ecx
10108279:	74 07                	je     0x10108282
1010827b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1010827e:	85 c0                	test   eax,eax
10108280:	75 27                	jne    0x101082a9
10108282:	68 80 01 00 00       	push   0x180
10108287:	51                   	push   ecx
10108288:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1010828e:	83 c4 08             	add    esp,0x8
10108291:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10108294:	85 c0                	test   eax,eax
10108296:	74 0c                	je     0x101082a4
10108298:	c7 00 78 22 1e 10    	mov    DWORD PTR [eax],0x101e2278
1010829e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101082a1:	5e                   	pop    esi
101082a2:	5d                   	pop    ebp
101082a3:	c3                   	ret
101082a4:	33 c0                	xor    eax,eax
101082a6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
101082a9:	5e                   	pop    esi
101082aa:	5d                   	pop    ebp
101082ab:	c3                   	ret
