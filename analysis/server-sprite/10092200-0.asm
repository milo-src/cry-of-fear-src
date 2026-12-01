
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10092200 <.text+0x91200>:
10092200:	55                   	push   ebp
10092201:	8b ec                	mov    ebp,esp
10092203:	56                   	push   esi
10092204:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10092207:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1009220a:	85 f6                	test   esi,esi
1009220c:	75 13                	jne    0x10092221
1009220e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10092214:	85 c0                	test   eax,eax
10092216:	74 06                	je     0x1009221e
10092218:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1009221e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10092221:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10092227:	85 c9                	test   ecx,ecx
10092229:	74 07                	je     0x10092232
1009222b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1009222e:	85 c0                	test   eax,eax
10092230:	75 27                	jne    0x10092259
10092232:	68 e4 00 00 00       	push   0xe4
10092237:	51                   	push   ecx
10092238:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1009223e:	83 c4 08             	add    esp,0x8
10092241:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10092244:	85 c0                	test   eax,eax
10092246:	74 0c                	je     0x10092254
10092248:	c7 00 04 04 1c 10    	mov    DWORD PTR [eax],0x101c0404
1009224e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10092251:	5e                   	pop    esi
10092252:	5d                   	pop    ebp
10092253:	c3                   	ret
10092254:	33 c0                	xor    eax,eax
10092256:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10092259:	5e                   	pop    esi
1009225a:	5d                   	pop    ebp
1009225b:	c3                   	ret
