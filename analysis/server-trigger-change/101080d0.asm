
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101080d0 <.text+0x1070d0>:
101080d0:	55                   	push   ebp
101080d1:	8b ec                	mov    ebp,esp
101080d3:	56                   	push   esi
101080d4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
101080d7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101080da:	85 f6                	test   esi,esi
101080dc:	75 13                	jne    0x101080f1
101080de:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
101080e4:	85 c0                	test   eax,eax
101080e6:	74 06                	je     0x101080ee
101080e8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
101080ee:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
101080f1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
101080f7:	85 c9                	test   ecx,ecx
101080f9:	74 07                	je     0x10108102
101080fb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
101080fe:	85 c0                	test   eax,eax
10108100:	75 27                	jne    0x10108129
10108102:	68 f0 00 00 00       	push   0xf0
10108107:	51                   	push   ecx
10108108:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1010810e:	83 c4 08             	add    esp,0x8
10108111:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10108114:	85 c0                	test   eax,eax
10108116:	74 0c                	je     0x10108124
10108118:	c7 00 d0 3d 1e 10    	mov    DWORD PTR [eax],0x101e3dd0
1010811e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108121:	5e                   	pop    esi
10108122:	5d                   	pop    ebp
10108123:	c3                   	ret
10108124:	33 c0                	xor    eax,eax
10108126:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108129:	5e                   	pop    esi
1010812a:	5d                   	pop    ebp
1010812b:	c3                   	ret
