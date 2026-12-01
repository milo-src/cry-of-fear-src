
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10171680 <.text+0x170680>:
10171680:	d9 c9                	fxch   st(1)
10171682:	d9 f8                	fprem
10171684:	9b df e0             	fstsw  ax
10171687:	9b                   	fwait
10171688:	9e                   	sahf
10171689:	7a f7                	jp     0x10171682
1017168b:	dd d9                	fstp   st(1)
1017168d:	c3                   	ret
