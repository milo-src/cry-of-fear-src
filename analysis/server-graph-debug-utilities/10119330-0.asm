
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10119330 <.text+0x118330>:
10119330:	55                   	push   ebp
10119331:	8b ec                	mov    ebp,esp
10119333:	6a 01                	push   0x1
10119335:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
1011933b:	f3 0f 10 5d 14       	movss  xmm3,DWORD PTR [ebp+0x14]
10119340:	83 c4 04             	add    esp,0x4
10119343:	33 c9                	xor    ecx,ecx
10119345:	f3 0f 59 db          	mulss  xmm3,xmm3
10119349:	85 c0                	test   eax,eax
1011934b:	75 02                	jne    0x1011934f
1011934d:	5d                   	pop    ebp
1011934e:	c3                   	ret
