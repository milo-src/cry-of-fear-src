
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10020ff0 <.text+0x1fff0>:
10020ff0:	55                   	push   ebp
10020ff1:	8b ec                	mov    ebp,esp
10020ff3:	56                   	push   esi
10020ff4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10020ff7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10020ffa:	85 f6                	test   esi,esi
10020ffc:	75 13                	jne    0x10021011
10020ffe:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10021004:	85 c0                	test   eax,eax
10021006:	74 06                	je     0x1002100e
10021008:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1002100e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10021011:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10021017:	85 c9                	test   ecx,ecx
10021019:	74 07                	je     0x10021022
1002101b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1002101e:	85 c0                	test   eax,eax
10021020:	75 27                	jne    0x10021049
10021022:	68 f8 01 00 00       	push   0x1f8
10021027:	51                   	push   ecx
10021028:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1002102e:	83 c4 08             	add    esp,0x8
10021031:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10021034:	85 c0                	test   eax,eax
10021036:	74 0c                	je     0x10021044
10021038:	c7 00 3c a1 1a 10    	mov    DWORD PTR [eax],0x101aa13c
1002103e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10021041:	5e                   	pop    esi
10021042:	5d                   	pop    ebp
10021043:	c3                   	ret
10021044:	33 c0                	xor    eax,eax
10021046:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10021049:	5e                   	pop    esi
1002104a:	5d                   	pop    ebp
1002104b:	c3                   	ret
