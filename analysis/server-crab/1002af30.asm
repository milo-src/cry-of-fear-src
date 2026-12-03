
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002af30 <.text+0x29f30>:
1002af30:	57                   	push   edi
1002af31:	8b f9                	mov    edi,ecx
1002af33:	e8 18 fe ff ff       	call   0x1002ad50
1002af38:	85 c0                	test   eax,eax
1002af3a:	75 5d                	jne    0x1002af99
1002af3c:	56                   	push   esi
1002af3d:	6a 09                	push   0x9
1002af3f:	50                   	push   eax
1002af40:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002af46:	6a 05                	push   0x5
1002af48:	6a 00                	push   0x0
1002af4a:	8d 70 5f             	lea    esi,[eax+0x5f]
1002af4d:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002af53:	83 c4 10             	add    esp,0x10
1002af56:	83 f8 02             	cmp    eax,0x2
1002af59:	7d 3d                	jge    0x1002af98
1002af5b:	56                   	push   esi
1002af5c:	6a 00                	push   0x0
1002af5e:	83 ec 08             	sub    esp,0x8
1002af61:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002af68:	3f 
1002af69:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002af70:	6a 01                	push   0x1
1002af72:	6a 00                	push   0x0
1002af74:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1002af7a:	83 c4 08             	add    esp,0x8
1002af7d:	8b 04 85 b0 20 21 10 	mov    eax,DWORD PTR [eax*4+0x102120b0]
1002af84:	50                   	push   eax
1002af85:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1002af88:	6a 02                	push   0x2
1002af8a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002af90:	e8 5b 1a 0d 00       	call   0x100fc9f0
1002af95:	83 c4 1c             	add    esp,0x1c
1002af98:	5e                   	pop    esi
1002af99:	5f                   	pop    edi
1002af9a:	c3                   	ret
