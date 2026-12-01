
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c2c60 <.text+0xc1c60>:
100c2c60:	56                   	push   esi
100c2c61:	8b f1                	mov    esi,ecx
100c2c63:	57                   	push   edi
100c2c64:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100c2c67:	8b b8 0c 02 00 00    	mov    edi,DWORD PTR [eax+0x20c]
100c2c6d:	8b 06                	mov    eax,DWORD PTR [esi]
100c2c6f:	ff 90 48 02 00 00    	call   DWORD PTR [eax+0x248]
100c2c75:	50                   	push   eax
100c2c76:	8b 06                	mov    eax,DWORD PTR [esi]
100c2c78:	6a 00                	push   0x0
100c2c7a:	51                   	push   ecx
100c2c7b:	8b ce                	mov    ecx,esi
100c2c7d:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100c2c84:	8b 80 4c 02 00 00    	mov    eax,DWORD PTR [eax+0x24c]
100c2c8a:	ff d0                	call   eax
100c2c8c:	51                   	push   ecx
100c2c8d:	d9 1c 24             	fstp   DWORD PTR [esp]
100c2c90:	6a 01                	push   0x1
100c2c92:	6a 00                	push   0x0
100c2c94:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100c2c9a:	83 c4 08             	add    esp,0x8
100c2c9d:	8b 04 85 84 77 21 10 	mov    eax,DWORD PTR [eax*4+0x10217784]
100c2ca4:	50                   	push   eax
100c2ca5:	6a 02                	push   0x2
100c2ca7:	57                   	push   edi
100c2ca8:	e8 43 9d 03 00       	call   0x100fc9f0
100c2cad:	83 c4 1c             	add    esp,0x1c
100c2cb0:	5f                   	pop    edi
100c2cb1:	5e                   	pop    esi
100c2cb2:	c3                   	ret
