
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10035d60 <.text+0x34d60>:
10035d60:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10035d65:	ba b8 dc 1a 10       	mov    edx,0x101adcb8
10035d6a:	56                   	push   esi
10035d6b:	8b f1                	mov    esi,ecx
10035d6d:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
10035d73:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10035d76:	89 10                	mov    DWORD PTR [eax],edx
10035d78:	8b 06                	mov    eax,DWORD PTR [esi]
10035d7a:	ff 50 30             	call   DWORD PTR [eax+0x30]
10035d7d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10035d80:	68 f4 9a 1a 10       	push   0x101a9af4
10035d85:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10035d8b:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10035d91:	c7 86 68 01 00 00 0f 	mov    DWORD PTR [esi+0x168],0xf
10035d98:	00 00 00 
10035d9b:	83 c4 08             	add    esp,0x8
10035d9e:	c6 86 07 01 00 00 01 	mov    BYTE PTR [esi+0x107],0x1
10035da5:	b9 f4 9a 1a 10       	mov    ecx,0x101a9af4
10035daa:	c6 86 3c 01 00 00 01 	mov    BYTE PTR [esi+0x13c],0x1
10035db1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10035db6:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10035dbc:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
10035dc2:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10035dc5:	c7 86 f8 01 00 00 00 	mov    DWORD PTR [esi+0x1f8],0x0
10035dcc:	00 00 00 
10035dcf:	8b 81 48 02 00 00    	mov    eax,DWORD PTR [ecx+0x248]
10035dd5:	89 86 04 02 00 00    	mov    DWORD PTR [esi+0x204],eax
10035ddb:	8b 81 4c 02 00 00    	mov    eax,DWORD PTR [ecx+0x24c]
10035de1:	8b ce                	mov    ecx,esi
10035de3:	89 86 00 02 00 00    	mov    DWORD PTR [esi+0x200],eax
10035de9:	5e                   	pop    esi
10035dea:	e9 61 73 0e 00       	jmp    0x1011d150
