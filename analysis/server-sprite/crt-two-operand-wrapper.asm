
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101822f0 <.text+0x1812f0>:
101822f0:	55                   	push   ebp
101822f1:	8b ec                	mov    ebp,esp
101822f3:	81 c4 30 fd ff ff    	add    esp,0xfffffd30
101822f9:	53                   	push   ebx
101822fa:	9b d9 bd 5c ff ff ff 	fstcw  WORD PTR [ebp-0xa4]
10182301:	9b db 7d ae          	fstp   TBYTE PTR [ebp-0x52]
10182305:	db 7d b8             	fstp   TBYTE PTR [ebp-0x48]
10182308:	50                   	push   eax
10182309:	51                   	push   ecx
1018230a:	52                   	push   edx
1018230b:	e8 e4 d2 00 00       	call   0x1018f5f4
10182310:	3c 00                	cmp    al,0x0
10182312:	db 6d b8             	fld    TBYTE PTR [ebp-0x48]
10182315:	db 6d ae             	fld    TBYTE PTR [ebp-0x52]
10182318:	5a                   	pop    edx
10182319:	59                   	pop    ecx
1018231a:	58                   	pop    eax
1018231b:	75 14                	jne    0x10182331
1018231d:	e8 13 52 00 00       	call   0x10187535
10182322:	80 8d 38 fd ff ff 03 	or     BYTE PTR [ebp-0x2c8],0x3
10182329:	e8 a3 00 00 00       	call   0x101823d1
1018232e:	5b                   	pop    ebx
1018232f:	c9                   	leave
10182330:	c3                   	ret
10182331:	d9 c9                	fxch   st(1)
10182333:	dd 95 7a ff ff ff    	fst    QWORD PTR [ebp-0x86]
10182339:	d9 c9                	fxch   st(1)
1018233b:	dd 55 82             	fst    QWORD PTR [ebp-0x7e]
1018233e:	eb dd                	jmp    0x1018231d
