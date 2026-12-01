
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009bfc0 <.text+0x9afc0>:
1009bfc0:	55                   	push   ebp
1009bfc1:	8b ec                	mov    ebp,esp
1009bfc3:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
1009bfc6:	8b c2                	mov    eax,edx
1009bfc8:	53                   	push   ebx
1009bfc9:	56                   	push   esi
1009bfca:	8b d9                	mov    ebx,ecx
1009bfcc:	25 ff 0f 00 00       	and    eax,0xfff
1009bfd1:	57                   	push   edi
1009bfd2:	52                   	push   edx
1009bfd3:	8b 7b 04             	mov    edi,DWORD PTR [ebx+0x4]
1009bfd6:	8b b7 2c 01 00 00    	mov    esi,DWORD PTR [edi+0x12c]
1009bfdc:	81 e6 00 f0 00 00    	and    esi,0xf000
1009bfe2:	c1 e6 0c             	shl    esi,0xc
1009bfe5:	0b f0                	or     esi,eax
1009bfe7:	89 b7 2c 01 00 00    	mov    DWORD PTR [edi+0x12c],esi
1009bfed:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
1009bff3:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
1009bff6:	83 c4 04             	add    esp,0x4
1009bff9:	5f                   	pop    edi
1009bffa:	5e                   	pop    esi
1009bffb:	89 81 9c 01 00 00    	mov    DWORD PTR [ecx+0x19c],eax
1009c001:	5b                   	pop    ebx
1009c002:	5d                   	pop    ebp
1009c003:	c2 04 00             	ret    0x4
