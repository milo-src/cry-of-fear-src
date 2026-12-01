
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10086120 <.text+0x85120>:
10086120:	55                   	push   ebp
10086121:	8b ec                	mov    ebp,esp
10086123:	56                   	push   esi
10086124:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10086127:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008612a:	85 f6                	test   esi,esi
1008612c:	75 13                	jne    0x10086141
1008612e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10086134:	85 c0                	test   eax,eax
10086136:	74 06                	je     0x1008613e
10086138:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1008613e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10086141:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10086147:	85 c9                	test   ecx,ecx
10086149:	74 07                	je     0x10086152
1008614b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1008614e:	85 c0                	test   eax,eax
10086150:	75 27                	jne    0x10086179
10086152:	68 dc 00 00 00       	push   0xdc
10086157:	51                   	push   ecx
10086158:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1008615e:	83 c4 08             	add    esp,0x8
10086161:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10086164:	85 c0                	test   eax,eax
10086166:	74 0c                	je     0x10086174
10086168:	c7 00 1c eb 1b 10    	mov    DWORD PTR [eax],0x101beb1c
1008616e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10086171:	5e                   	pop    esi
10086172:	5d                   	pop    ebp
10086173:	c3                   	ret
10086174:	33 c0                	xor    eax,eax
10086176:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10086179:	5e                   	pop    esi
1008617a:	5d                   	pop    ebp
1008617b:	c3                   	ret
