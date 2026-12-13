
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1004bad0 <.text+0x4aad0>:
1004bad0:	56                   	push   esi
1004bad1:	8b f1                	mov    esi,ecx
1004bad3:	8b 06                	mov    eax,DWORD PTR [esi]
1004bad5:	ff 50 30             	call   DWORD PTR [eax+0x30]
1004bad8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004badb:	c7 80 0c 01 00 00 04 	mov    DWORD PTR [eax+0x10c],0x4
1004bae2:	00 00 00 
1004bae5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004bae8:	c7 80 08 01 00 00 07 	mov    DWORD PTR [eax+0x108],0x7
1004baef:	00 00 00 
1004baf2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004baf5:	83 c0 08             	add    eax,0x8
1004baf8:	50                   	push   eax
1004baf9:	56                   	push   esi
1004bafa:	e8 e1 e4 0c 00       	call   0x10119fe0
1004baff:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004bb02:	8d 81 e8 00 00 00    	lea    eax,[ecx+0xe8]
1004bb08:	50                   	push   eax
1004bb09:	8d 81 dc 00 00 00    	lea    eax,[ecx+0xdc]
1004bb0f:	50                   	push   eax
1004bb10:	51                   	push   ecx
1004bb11:	e8 1a e5 0c 00       	call   0x1011a030
1004bb16:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1004bb19:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004bb1e:	8b 8a b8 00 00 00    	mov    ecx,DWORD PTR [edx+0xb8]
1004bb24:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1004bb2a:	51                   	push   ecx
1004bb2b:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
1004bb31:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1004bb37:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004bb3a:	83 c4 1c             	add    esp,0x1c
1004bb3d:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
1004bb44:	00 00 00 
1004bb47:	5e                   	pop    esi
1004bb48:	c3                   	ret
