
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001e6e0 <.text+0x1d6e0>:
1001e6e0:	55                   	push   ebp
1001e6e1:	8b ec                	mov    ebp,esp
1001e6e3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1001e6e6:	85 c0                	test   eax,eax
1001e6e8:	74 56                	je     0x1001e740
1001e6ea:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1001e6ed:	85 c9                	test   ecx,ecx
1001e6ef:	74 4f                	je     0x1001e740
1001e6f1:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1001e6f4:	85 c0                	test   eax,eax
1001e6f6:	75 15                	jne    0x1001e70d
1001e6f8:	c7 45 0c 44 96 1a 10 	mov    DWORD PTR [ebp+0xc],0x101a9644
1001e6ff:	c7 45 08 01 00 00 00 	mov    DWORD PTR [ebp+0x8],0x1
1001e706:	5d                   	pop    ebp
1001e707:	ff 25 3c 30 22 10    	jmp    DWORD PTR ds:0x1022303c
1001e70d:	8b 50 44             	mov    edx,DWORD PTR [eax+0x44]
1001e710:	85 d2                	test   edx,edx
1001e712:	78 17                	js     0x1001e72b
1001e714:	83 fa 02             	cmp    edx,0x2
1001e717:	7e 10                	jle    0x1001e729
1001e719:	83 fa 03             	cmp    edx,0x3
1001e71c:	75 0d                	jne    0x1001e72b
1001e71e:	ff b0 94 00 00 00    	push   DWORD PTR [eax+0x94]
1001e724:	e8 c7 46 0d 00       	call   0x100f2df0
1001e729:	5d                   	pop    ebp
1001e72a:	c3                   	ret
1001e72b:	c7 45 0c 70 96 1a 10 	mov    DWORD PTR [ebp+0xc],0x101a9670
1001e732:	c7 45 08 01 00 00 00 	mov    DWORD PTR [ebp+0x8],0x1
1001e739:	5d                   	pop    ebp
1001e73a:	ff 25 3c 30 22 10    	jmp    DWORD PTR ds:0x1022303c
1001e740:	c7 45 0c 18 96 1a 10 	mov    DWORD PTR [ebp+0xc],0x101a9618
1001e747:	c7 45 08 01 00 00 00 	mov    DWORD PTR [ebp+0x8],0x1
1001e74e:	5d                   	pop    ebp
1001e74f:	ff 25 3c 30 22 10    	jmp    DWORD PTR ds:0x1022303c
