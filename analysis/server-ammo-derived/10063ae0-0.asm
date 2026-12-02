
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10063ae0 <.text+0x62ae0>:
10063ae0:	55                   	push   ebp
10063ae1:	8b ec                	mov    ebp,esp
10063ae3:	56                   	push   esi
10063ae4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10063ae7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10063aea:	85 f6                	test   esi,esi
10063aec:	75 13                	jne    0x10063b01
10063aee:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10063af4:	85 c0                	test   eax,eax
10063af6:	74 06                	je     0x10063afe
10063af8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10063afe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10063b01:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10063b07:	85 c9                	test   ecx,ecx
10063b09:	74 07                	je     0x10063b12
10063b0b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10063b0e:	85 c0                	test   eax,eax
10063b10:	75 27                	jne    0x10063b39
10063b12:	68 e0 00 00 00       	push   0xe0
10063b17:	51                   	push   ecx
10063b18:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10063b1e:	83 c4 08             	add    esp,0x8
10063b21:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10063b24:	85 c0                	test   eax,eax
10063b26:	74 0c                	je     0x10063b34
10063b28:	c7 00 2c 73 1b 10    	mov    DWORD PTR [eax],0x101b732c
10063b2e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10063b31:	5e                   	pop    esi
10063b32:	5d                   	pop    ebp
10063b33:	c3                   	ret
10063b34:	33 c0                	xor    eax,eax
10063b36:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10063b39:	5e                   	pop    esi
10063b3a:	5d                   	pop    ebp
10063b3b:	c3                   	ret
