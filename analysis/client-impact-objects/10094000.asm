
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10094000 <.text+0x93000>:
10094000:	55                   	push   ebp
10094001:	8b ec                	mov    ebp,esp
10094003:	8b 01                	mov    eax,DWORD PTR [ecx]
10094005:	56                   	push   esi
10094006:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10094009:	89 46 08             	mov    DWORD PTR [esi+0x8],eax
1009400c:	89 31                	mov    DWORD PTR [ecx],esi
1009400e:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
10094014:	d9 5e 04             	fstp   DWORD PTR [esi+0x4]
10094017:	5e                   	pop    esi
10094018:	5d                   	pop    ebp
10094019:	c2 04 00             	ret    0x4
