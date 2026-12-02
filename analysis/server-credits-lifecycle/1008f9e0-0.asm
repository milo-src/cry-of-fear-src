
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008f9e0 <.text+0x8e9e0>:
1008f9e0:	55                   	push   ebp
1008f9e1:	8b ec                	mov    ebp,esp
1008f9e3:	56                   	push   esi
1008f9e4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008f9e7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008f9ea:	85 f6                	test   esi,esi
1008f9ec:	75 13                	jne    0x1008fa01
1008f9ee:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1008f9f4:	85 c0                	test   eax,eax
1008f9f6:	74 06                	je     0x1008f9fe
1008f9f8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1008f9fe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008fa01:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1008fa07:	85 c9                	test   ecx,ecx
1008fa09:	74 07                	je     0x1008fa12
1008fa0b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1008fa0e:	85 c0                	test   eax,eax
1008fa10:	75 27                	jne    0x1008fa39
1008fa12:	68 dc 00 00 00       	push   0xdc
1008fa17:	51                   	push   ecx
1008fa18:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1008fa1e:	83 c4 08             	add    esp,0x8
1008fa21:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1008fa24:	85 c0                	test   eax,eax
1008fa26:	74 0c                	je     0x1008fa34
1008fa28:	c7 00 70 8a 1c 10    	mov    DWORD PTR [eax],0x101c8a70
1008fa2e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008fa31:	5e                   	pop    esi
1008fa32:	5d                   	pop    ebp
1008fa33:	c3                   	ret
1008fa34:	33 c0                	xor    eax,eax
1008fa36:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008fa39:	5e                   	pop    esi
1008fa3a:	5d                   	pop    ebp
1008fa3b:	c3                   	ret
