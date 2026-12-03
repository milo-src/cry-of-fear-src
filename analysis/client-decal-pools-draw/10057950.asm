
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10057950 <.text+0x56950>:
10057950:	8b 0d 50 f3 1b 10    	mov    ecx,DWORD PTR ds:0x101bf350
10057956:	8b c1                	mov    eax,ecx
10057958:	8b 15 48 f3 1b 10    	mov    edx,DWORD PTR ds:0x101bf348
1005795e:	c1 e0 05             	shl    eax,0x5
10057961:	05 68 13 1c 10       	add    eax,0x101c1368
10057966:	81 fa 00 04 00 00    	cmp    edx,0x400
1005796c:	7d 07                	jge    0x10057975
1005796e:	42                   	inc    edx
1005796f:	89 15 48 f3 1b 10    	mov    DWORD PTR ds:0x101bf348,edx
10057975:	41                   	inc    ecx
10057976:	33 d2                	xor    edx,edx
10057978:	81 f9 00 04 00 00    	cmp    ecx,0x400
1005797e:	0f 44 ca             	cmove  ecx,edx
10057981:	89 0d 50 f3 1b 10    	mov    DWORD PTR ds:0x101bf350,ecx
10057987:	c3                   	ret
