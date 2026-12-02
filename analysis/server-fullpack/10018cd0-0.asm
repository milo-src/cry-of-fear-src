
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10018cd0 <.text+0x17cd0>:
10018cd0:	55                   	push   ebp
10018cd1:	8b ec                	mov    ebp,esp
10018cd3:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10018cd6:	85 c9                	test   ecx,ecx
10018cd8:	7e 38                	jle    0x10018d12
10018cda:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10018cdf:	3b 88 90 00 00 00    	cmp    ecx,DWORD PTR [eax+0x90]
10018ce5:	7f 2b                	jg     0x10018d12
10018ce7:	51                   	push   ecx
10018ce8:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
10018cee:	83 c4 04             	add    esp,0x4
10018cf1:	85 c0                	test   eax,eax
10018cf3:	74 1d                	je     0x10018d12
10018cf5:	83 38 00             	cmp    DWORD PTR [eax],0x0
10018cf8:	75 18                	jne    0x10018d12
10018cfa:	f7 80 28 02 00 00 08 	test   DWORD PTR [eax+0x228],0x2008
10018d01:	20 00 00 
10018d04:	74 0c                	je     0x10018d12
10018d06:	83 e8 80             	sub    eax,0xffffff80
10018d09:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10018d0c:	5d                   	pop    ebp
10018d0d:	e9 ce 98 ff ff       	jmp    0x100125e0
10018d12:	33 c0                	xor    eax,eax
10018d14:	5d                   	pop    ebp
10018d15:	c3                   	ret
