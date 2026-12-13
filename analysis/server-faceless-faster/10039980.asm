
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10039980 <.text+0x38980>:
10039980:	56                   	push   esi
10039981:	57                   	push   edi
10039982:	6a 09                	push   0x9
10039984:	6a 00                	push   0x0
10039986:	8b f9                	mov    edi,ecx
10039988:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003998e:	6a 05                	push   0x5
10039990:	6a 00                	push   0x0
10039992:	8d 70 5f             	lea    esi,[eax+0x5f]
10039995:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003999b:	83 c4 10             	add    esp,0x10
1003999e:	83 f8 02             	cmp    eax,0x2
100399a1:	7d 3d                	jge    0x100399e0
100399a3:	56                   	push   esi
100399a4:	6a 00                	push   0x0
100399a6:	83 ec 08             	sub    esp,0x8
100399a9:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100399b0:	3f 
100399b1:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100399b8:	6a 01                	push   0x1
100399ba:	6a 00                	push   0x0
100399bc:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100399c2:	83 c4 08             	add    esp,0x8
100399c5:	8b 04 85 5c 22 21 10 	mov    eax,DWORD PTR [eax*4+0x1021225c]
100399cc:	50                   	push   eax
100399cd:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100399d0:	6a 02                	push   0x2
100399d2:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100399d8:	e8 13 30 0c 00       	call   0x100fc9f0
100399dd:	83 c4 1c             	add    esp,0x1c
100399e0:	5f                   	pop    edi
100399e1:	5e                   	pop    esi
100399e2:	c3                   	ret
