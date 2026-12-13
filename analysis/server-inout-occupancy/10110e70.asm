
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10110e70 <.text+0x10fe70>:
10110e70:	56                   	push   esi
10110e71:	8b f1                	mov    esi,ecx
10110e73:	e8 08 ac ff ff       	call   0x1010ba80
10110e78:	6a 00                	push   0x0
10110e7a:	e8 f1 6b ff ff       	call   0x10107a70
10110e7f:	83 c4 04             	add    esp,0x4
10110e82:	89 86 88 01 00 00    	mov    DWORD PTR [esi+0x188],eax
10110e88:	8d 88 e4 00 00 00    	lea    ecx,[eax+0xe4]
10110e8e:	6a 00                	push   0x0
10110e90:	e8 ab 68 f0 ff       	call   0x10017740
10110e95:	8b 86 88 01 00 00    	mov    eax,DWORD PTR [esi+0x188]
10110e9b:	b9 54 22 1e 10       	mov    ecx,0x101e2254
10110ea0:	c7 80 e0 00 00 00 00 	mov    DWORD PTR [eax+0xe0],0x0
10110ea7:	00 00 00 
10110eaa:	8b 86 88 01 00 00    	mov    eax,DWORD PTR [esi+0x188]
10110eb0:	89 b0 dc 00 00 00    	mov    DWORD PTR [eax+0xdc],esi
10110eb6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10110ebb:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10110ec1:	8b 86 88 01 00 00    	mov    eax,DWORD PTR [esi+0x188]
10110ec7:	5e                   	pop    esi
10110ec8:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10110ecb:	89 08                	mov    DWORD PTR [eax],ecx
10110ecd:	c3                   	ret
