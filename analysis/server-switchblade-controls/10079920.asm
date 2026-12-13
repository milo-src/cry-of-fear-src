
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10079920 <.text+0x78920>:
10079920:	56                   	push   esi
10079921:	8b f1                	mov    esi,ecx
10079923:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10079929:	ff 88 08 1f 00 00    	dec    DWORD PTR [eax+0x1f08]
1007992f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10079935:	83 b8 08 1f 00 00 00 	cmp    DWORD PTR [eax+0x1f08],0x0
1007993c:	7d 0a                	jge    0x10079948
1007993e:	c7 80 08 1f 00 00 00 	mov    DWORD PTR [eax+0x1f08],0x0
10079945:	00 00 00 
10079948:	80 be 04 02 00 00 00 	cmp    BYTE PTR [esi+0x204],0x0
1007994f:	8b 06                	mov    eax,DWORD PTR [esi]
10079951:	6a 00                	push   0x0
10079953:	6a 01                	push   0x1
10079955:	74 04                	je     0x1007995b
10079957:	6a 07                	push   0x7
10079959:	eb 02                	jmp    0x1007995d
1007995b:	6a 02                	push   0x2
1007995d:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10079963:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10079968:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1007996c:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10079972:	0f 5a c0             	cvtps2pd xmm0,xmm0
10079975:	5e                   	pop    esi
10079976:	f2 0f 58 05 48 1e 1a 	addsd  xmm0,QWORD PTR ds:0x101a1e48
1007997d:	10 
1007997e:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10079982:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
10079989:	00 
1007998a:	c3                   	ret
