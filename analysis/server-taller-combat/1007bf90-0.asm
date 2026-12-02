
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007bf90 <.text+0x7af90>:
1007bf90:	56                   	push   esi
1007bf91:	57                   	push   edi
1007bf92:	6a 09                	push   0x9
1007bf94:	6a 00                	push   0x0
1007bf96:	8b f9                	mov    edi,ecx
1007bf98:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007bf9e:	6a 05                	push   0x5
1007bfa0:	6a 00                	push   0x0
1007bfa2:	8d 70 5f             	lea    esi,[eax+0x5f]
1007bfa5:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007bfab:	83 c4 10             	add    esp,0x10
1007bfae:	83 f8 02             	cmp    eax,0x2
1007bfb1:	7d 3d                	jge    0x1007bff0
1007bfb3:	56                   	push   esi
1007bfb4:	6a 00                	push   0x0
1007bfb6:	83 ec 08             	sub    esp,0x8
1007bfb9:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007bfc0:	3f 
1007bfc1:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007bfc8:	6a 00                	push   0x0
1007bfca:	6a 00                	push   0x0
1007bfcc:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1007bfd2:	83 c4 08             	add    esp,0x8
1007bfd5:	8b 04 85 fc 2e 21 10 	mov    eax,DWORD PTR [eax*4+0x10212efc]
1007bfdc:	50                   	push   eax
1007bfdd:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1007bfe0:	6a 02                	push   0x2
1007bfe2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007bfe8:	e8 03 0a 08 00       	call   0x100fc9f0
1007bfed:	83 c4 1c             	add    esp,0x1c
1007bff0:	5f                   	pop    edi
1007bff1:	5e                   	pop    esi
1007bff2:	c3                   	ret
