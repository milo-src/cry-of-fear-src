
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10028da0 <.text+0x27da0>:
10028da0:	55                   	push   ebp
10028da1:	8b ec                	mov    ebp,esp
10028da3:	56                   	push   esi
10028da4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10028da7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10028daa:	85 f6                	test   esi,esi
10028dac:	75 13                	jne    0x10028dc1
10028dae:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10028db4:	85 c0                	test   eax,eax
10028db6:	74 06                	je     0x10028dbe
10028db8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10028dbe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10028dc1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10028dc7:	85 c9                	test   ecx,ecx
10028dc9:	74 07                	je     0x10028dd2
10028dcb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10028dce:	85 c0                	test   eax,eax
10028dd0:	75 27                	jne    0x10028df9
10028dd2:	68 88 01 00 00       	push   0x188
10028dd7:	51                   	push   ecx
10028dd8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
10028dde:	83 c4 08             	add    esp,0x8
10028de1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10028de4:	85 c0                	test   eax,eax
10028de6:	74 0c                	je     0x10028df4
10028de8:	c7 00 58 c1 1a 10    	mov    DWORD PTR [eax],0x101ac158
10028dee:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10028df1:	5e                   	pop    esi
10028df2:	5d                   	pop    ebp
10028df3:	c3                   	ret
10028df4:	33 c0                	xor    eax,eax
10028df6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10028df9:	5e                   	pop    esi
10028dfa:	5d                   	pop    ebp
10028dfb:	c3                   	ret
