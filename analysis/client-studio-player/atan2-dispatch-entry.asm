
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10119130 <.text+0x118130>:
10119130:	55                   	push   ebp
10119131:	8b ec                	mov    ebp,esp
10119133:	81 c4 30 fd ff ff    	add    esp,0xfffffd30
10119139:	53                   	push   ebx
1011913a:	9b d9 bd 5c ff ff ff 	fstcw  WORD PTR [ebp-0xa4]
10119141:	9b db 7d ae          	fstp   TBYTE PTR [ebp-0x52]
10119145:	db 7d b8             	fstp   TBYTE PTR [ebp-0x48]
10119148:	50                   	push   eax
10119149:	51                   	push   ecx
1011914a:	52                   	push   edx
1011914b:	e8 a0 7c 00 00       	call   0x10120df0
10119150:	3c 00                	cmp    al,0x0
10119152:	db 6d b8             	fld    TBYTE PTR [ebp-0x48]
10119155:	db 6d ae             	fld    TBYTE PTR [ebp-0x52]
10119158:	5a                   	pop    edx
10119159:	59                   	pop    ecx
1011915a:	58                   	pop    eax
1011915b:	75 14                	jne    0x10119171
1011915d:	e8 e3 02 00 00       	call   0x10119445
10119162:	80 8d 38 fd ff ff 03 	or     BYTE PTR [ebp-0x2c8],0x3
10119169:	e8 a3 00 00 00       	call   0x10119211
1011916e:	5b                   	pop    ebx
1011916f:	c9                   	leave
10119170:	c3                   	ret
10119171:	d9 c9                	fxch   st(1)
10119173:	dd 95 7a ff ff ff    	fst    QWORD PTR [ebp-0x86]
10119179:	d9 c9                	fxch   st(1)
1011917b:	dd 55 82             	fst    QWORD PTR [ebp-0x7e]
1011917e:	eb dd                	jmp    0x1011915d
