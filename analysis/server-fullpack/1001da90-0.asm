
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001da90 <.text+0x1ca90>:
1001da90:	55                   	push   ebp
1001da91:	8b ec                	mov    ebp,esp
1001da93:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1001da96:	8b 80 8c 02 00 00    	mov    eax,DWORD PTR [eax+0x28c]
1001da9c:	85 c0                	test   eax,eax
1001da9e:	75 0e                	jne    0x1001daae
1001daa0:	50                   	push   eax
1001daa1:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1001daa7:	83 c4 04             	add    esp,0x4
1001daaa:	85 c0                	test   eax,eax
1001daac:	74 19                	je     0x1001dac7
1001daae:	8b 40 7c             	mov    eax,DWORD PTR [eax+0x7c]
1001dab1:	85 c0                	test   eax,eax
1001dab3:	74 12                	je     0x1001dac7
1001dab5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1001dab8:	83 b8 44 02 00 00 00 	cmp    DWORD PTR [eax+0x244],0x0
1001dabf:	74 06                	je     0x1001dac7
1001dac1:	5d                   	pop    ebp
1001dac2:	e9 a9 cd 0f 00       	jmp    0x1011a870
1001dac7:	5d                   	pop    ebp
1001dac8:	c3                   	ret
