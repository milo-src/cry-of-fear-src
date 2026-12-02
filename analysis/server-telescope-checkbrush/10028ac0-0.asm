
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10028ac0 <.text+0x27ac0>:
10028ac0:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10028ac3:	8b 88 ec 01 00 00    	mov    ecx,DWORD PTR [eax+0x1ec]
10028ac9:	85 c9                	test   ecx,ecx
10028acb:	74 14                	je     0x10028ae1
10028acd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10028ad2:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10028ad8:	03 c1                	add    eax,ecx
10028ada:	50                   	push   eax
10028adb:	e8 50 df 0e 00       	call   0x10116a30
10028ae0:	59                   	pop    ecx
10028ae1:	c3                   	ret
