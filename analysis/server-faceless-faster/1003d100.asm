
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003d100 <.text+0x3c100>:
1003d100:	56                   	push   esi
1003d101:	57                   	push   edi
1003d102:	6a 09                	push   0x9
1003d104:	6a 00                	push   0x0
1003d106:	8b f9                	mov    edi,ecx
1003d108:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003d10e:	6a 05                	push   0x5
1003d110:	6a 00                	push   0x0
1003d112:	8d 70 5f             	lea    esi,[eax+0x5f]
1003d115:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003d11b:	83 c4 10             	add    esp,0x10
1003d11e:	83 f8 02             	cmp    eax,0x2
1003d121:	7d 3d                	jge    0x1003d160
1003d123:	56                   	push   esi
1003d124:	6a 00                	push   0x0
1003d126:	83 ec 08             	sub    esp,0x8
1003d129:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003d130:	3f 
1003d131:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003d138:	6a 00                	push   0x0
1003d13a:	6a 00                	push   0x0
1003d13c:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003d142:	83 c4 08             	add    esp,0x8
1003d145:	8b 04 85 b8 22 21 10 	mov    eax,DWORD PTR [eax*4+0x102122b8]
1003d14c:	50                   	push   eax
1003d14d:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003d150:	6a 02                	push   0x2
1003d152:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003d158:	e8 93 f8 0b 00       	call   0x100fc9f0
1003d15d:	83 c4 1c             	add    esp,0x1c
1003d160:	5f                   	pop    edi
1003d161:	5e                   	pop    esi
1003d162:	c3                   	ret
