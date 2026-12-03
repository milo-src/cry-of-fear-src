
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002a9a0 <.text+0x299a0>:
1002a9a0:	56                   	push   esi
1002a9a1:	8b f1                	mov    esi,ecx
1002a9a3:	e8 a8 03 00 00       	call   0x1002ad50
1002a9a8:	85 c0                	test   eax,eax
1002a9aa:	75 4d                	jne    0x1002a9f9
1002a9ac:	6a 05                	push   0x5
1002a9ae:	6a fb                	push   0xfffffffb
1002a9b0:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002a9b6:	83 c4 08             	add    esp,0x8
1002a9b9:	83 c0 64             	add    eax,0x64
1002a9bc:	50                   	push   eax
1002a9bd:	6a 00                	push   0x0
1002a9bf:	83 ec 08             	sub    esp,0x8
1002a9c2:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002a9c9:	3f 
1002a9ca:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002a9d1:	6a 01                	push   0x1
1002a9d3:	6a 00                	push   0x0
1002a9d5:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002a9db:	83 c4 08             	add    esp,0x8
1002a9de:	8b 04 85 9c 20 21 10 	mov    eax,DWORD PTR [eax*4+0x1021209c]
1002a9e5:	50                   	push   eax
1002a9e6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002a9e9:	6a 02                	push   0x2
1002a9eb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002a9f1:	e8 fa 1f 0d 00       	call   0x100fc9f0
1002a9f6:	83 c4 1c             	add    esp,0x1c
1002a9f9:	5e                   	pop    esi
1002a9fa:	c3                   	ret
