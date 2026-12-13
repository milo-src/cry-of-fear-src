
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003cac0 <.text+0x3bac0>:
1003cac0:	56                   	push   esi
1003cac1:	6a 05                	push   0x5
1003cac3:	6a fb                	push   0xfffffffb
1003cac5:	8b f1                	mov    esi,ecx
1003cac7:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003cacd:	83 c4 08             	add    esp,0x8
1003cad0:	83 c0 64             	add    eax,0x64
1003cad3:	50                   	push   eax
1003cad4:	6a 00                	push   0x0
1003cad6:	83 ec 08             	sub    esp,0x8
1003cad9:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003cae0:	3f 
1003cae1:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003cae8:	6a 00                	push   0x0
1003caea:	6a 00                	push   0x0
1003caec:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003caf2:	83 c4 08             	add    esp,0x8
1003caf5:	8b 04 85 a8 22 21 10 	mov    eax,DWORD PTR [eax*4+0x102122a8]
1003cafc:	50                   	push   eax
1003cafd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003cb00:	6a 02                	push   0x2
1003cb02:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003cb08:	e8 e3 fe 0b 00       	call   0x100fc9f0
1003cb0d:	83 c4 1c             	add    esp,0x1c
1003cb10:	5e                   	pop    esi
1003cb11:	c3                   	ret
