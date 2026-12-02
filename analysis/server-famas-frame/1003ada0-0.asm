
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003ada0 <.text+0x39da0>:
1003ada0:	55                   	push   ebp
1003ada1:	8b ec                	mov    ebp,esp
1003ada3:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1003ada6:	8b 10                	mov    edx,DWORD PTR [eax]
1003ada8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003adad:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
1003adb3:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1003adb6:	89 50 18             	mov    DWORD PTR [eax+0x18],edx
1003adb9:	c7 40 08 28 ec 1a 10 	mov    DWORD PTR [eax+0x8],0x101aec28
1003adc0:	c7 40 0c 96 00 00 00 	mov    DWORD PTR [eax+0xc],0x96
1003adc7:	c7 40 10 00 00 00 00 	mov    DWORD PTR [eax+0x10],0x0
1003adce:	c7 40 14 ff ff ff ff 	mov    DWORD PTR [eax+0x14],0xffffffff
1003add5:	c7 40 1c 1e 00 00 00 	mov    DWORD PTR [eax+0x1c],0x1e
1003addc:	c7 00 04 00 00 00    	mov    DWORD PTR [eax],0x4
1003ade2:	c7 40 04 00 00 00 00 	mov    DWORD PTR [eax+0x4],0x0
1003ade9:	c7 40 24 00 00 00 00 	mov    DWORD PTR [eax+0x24],0x0
1003adf0:	c7 81 68 01 00 00 17 	mov    DWORD PTR [ecx+0x168],0x17
1003adf7:	00 00 00 
1003adfa:	c7 40 20 17 00 00 00 	mov    DWORD PTR [eax+0x20],0x17
1003ae01:	c7 40 28 05 00 00 00 	mov    DWORD PTR [eax+0x28],0x5
1003ae08:	b8 01 00 00 00       	mov    eax,0x1
1003ae0d:	5d                   	pop    ebp
1003ae0e:	c2 04 00             	ret    0x4
