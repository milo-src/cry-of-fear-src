
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10091240 <.text+0x90240>:
10091240:	55                   	push   ebp
10091241:	8b ec                	mov    ebp,esp
10091243:	56                   	push   esi
10091244:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10091247:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1009124a:	85 f6                	test   esi,esi
1009124c:	75 13                	jne    0x10091261
1009124e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10091254:	85 c0                	test   eax,eax
10091256:	74 06                	je     0x1009125e
10091258:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1009125e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091261:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10091267:	85 c9                	test   ecx,ecx
10091269:	74 07                	je     0x10091272
1009126b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1009126e:	85 c0                	test   eax,eax
10091270:	75 27                	jne    0x10091299
10091272:	68 dc 00 00 00       	push   0xdc
10091277:	51                   	push   ecx
10091278:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1009127e:	83 c4 08             	add    esp,0x8
10091281:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10091284:	85 c0                	test   eax,eax
10091286:	74 0c                	je     0x10091294
10091288:	c7 00 50 5b 1c 10    	mov    DWORD PTR [eax],0x101c5b50
1009128e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091291:	5e                   	pop    esi
10091292:	5d                   	pop    ebp
10091293:	c3                   	ret
10091294:	33 c0                	xor    eax,eax
10091296:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091299:	5e                   	pop    esi
1009129a:	5d                   	pop    ebp
1009129b:	c3                   	ret
