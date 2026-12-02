
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

101191d0 <.text+0x1181d0>:
101191d0:	55                   	push   ebp
101191d1:	8b ec                	mov    ebp,esp
101191d3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
101191d6:	85 c0                	test   eax,eax
101191d8:	74 18                	je     0x101191f2
101191da:	83 38 00             	cmp    DWORD PTR [eax],0x0
101191dd:	75 13                	jne    0x101191f2
101191df:	f7 80 28 02 00 00 00 	test   DWORD PTR [eax+0x228],0x40000000
101191e6:	00 00 40 
101191e9:	75 07                	jne    0x101191f2
101191eb:	b8 01 00 00 00       	mov    eax,0x1
101191f0:	5d                   	pop    ebp
101191f1:	c3                   	ret
101191f2:	33 c0                	xor    eax,eax
101191f4:	5d                   	pop    ebp
101191f5:	c3                   	ret
