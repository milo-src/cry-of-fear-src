
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007d160 <.text+0x7c160>:
1007d160:	55                   	push   ebp
1007d161:	8b ec                	mov    ebp,esp
1007d163:	56                   	push   esi
1007d164:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1007d167:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1007d16a:	85 f6                	test   esi,esi
1007d16c:	75 13                	jne    0x1007d181
1007d16e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1007d174:	85 c0                	test   eax,eax
1007d176:	74 06                	je     0x1007d17e
1007d178:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1007d17e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1007d181:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1007d187:	85 c9                	test   ecx,ecx
1007d189:	74 07                	je     0x1007d192
1007d18b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1007d18e:	85 c0                	test   eax,eax
1007d190:	75 27                	jne    0x1007d1b9
1007d192:	68 f8 00 00 00       	push   0xf8
1007d197:	51                   	push   ecx
1007d198:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1007d19e:	83 c4 08             	add    esp,0x8
1007d1a1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1007d1a4:	85 c0                	test   eax,eax
1007d1a6:	74 0c                	je     0x1007d1b4
1007d1a8:	c7 00 60 c6 1b 10    	mov    DWORD PTR [eax],0x101bc660
1007d1ae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1007d1b1:	5e                   	pop    esi
1007d1b2:	5d                   	pop    ebp
1007d1b3:	c3                   	ret
1007d1b4:	33 c0                	xor    eax,eax
1007d1b6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1007d1b9:	5e                   	pop    esi
1007d1ba:	5d                   	pop    ebp
1007d1bb:	c3                   	ret
