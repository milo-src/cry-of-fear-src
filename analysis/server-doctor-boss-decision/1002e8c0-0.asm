
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002e8c0 <.text+0x2d8c0>:
1002e8c0:	55                   	push   ebp
1002e8c1:	8b ec                	mov    ebp,esp
1002e8c3:	53                   	push   ebx
1002e8c4:	8b d9                	mov    ebx,ecx
1002e8c6:	56                   	push   esi
1002e8c7:	8b 03                	mov    eax,DWORD PTR [ebx]
1002e8c9:	ff 90 6c 01 00 00    	call   DWORD PTR [eax+0x16c]
1002e8cf:	8b cb                	mov    ecx,ebx
1002e8d1:	e8 9a 31 09 00       	call   0x100c1a70
1002e8d6:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1002e8d9:	8b 33                	mov    esi,DWORD PTR [ebx]
1002e8db:	8b cb                	mov    ecx,ebx
1002e8dd:	e8 6e e6 ff ff       	call   0x1002cf50
1002e8e2:	50                   	push   eax
1002e8e3:	8b cb                	mov    ecx,ebx
1002e8e5:	ff 96 b0 01 00 00    	call   DWORD PTR [esi+0x1b0]
1002e8eb:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1002e8ee:	8b cb                	mov    ecx,ebx
1002e8f0:	e8 bb 00 fe ff       	call   0x1000e9b0
1002e8f5:	50                   	push   eax
1002e8f6:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1002e8f9:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002e8ff:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1002e905:	83 c4 04             	add    esp,0x4
1002e908:	50                   	push   eax
1002e909:	e8 82 0a fe ff       	call   0x1000f390
1002e90e:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002e913:	83 c4 08             	add    esp,0x8
1002e916:	d8 00                	fadd   DWORD PTR [eax]
1002e918:	5e                   	pop    esi
1002e919:	d9 9b 78 03 00 00    	fstp   DWORD PTR [ebx+0x378]
1002e91f:	5b                   	pop    ebx
1002e920:	5d                   	pop    ebp
1002e921:	c2 04 00             	ret    0x4
