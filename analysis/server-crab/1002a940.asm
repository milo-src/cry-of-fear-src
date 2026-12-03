
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002a940 <.text+0x29940>:
1002a940:	56                   	push   esi
1002a941:	8b f1                	mov    esi,ecx
1002a943:	e8 08 04 00 00       	call   0x1002ad50
1002a948:	85 c0                	test   eax,eax
1002a94a:	75 4c                	jne    0x1002a998
1002a94c:	6a 09                	push   0x9
1002a94e:	50                   	push   eax
1002a94f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002a955:	83 c4 08             	add    esp,0x8
1002a958:	83 c0 5f             	add    eax,0x5f
1002a95b:	50                   	push   eax
1002a95c:	6a 00                	push   0x0
1002a95e:	83 ec 08             	sub    esp,0x8
1002a961:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002a968:	3f 
1002a969:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002a970:	6a 02                	push   0x2
1002a972:	6a 00                	push   0x0
1002a974:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002a97a:	83 c4 08             	add    esp,0x8
1002a97d:	8b 04 85 a4 20 21 10 	mov    eax,DWORD PTR [eax*4+0x102120a4]
1002a984:	50                   	push   eax
1002a985:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002a988:	6a 02                	push   0x2
1002a98a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002a990:	e8 5b 20 0d 00       	call   0x100fc9f0
1002a995:	83 c4 1c             	add    esp,0x1c
1002a998:	5e                   	pop    esi
1002a999:	c3                   	ret
