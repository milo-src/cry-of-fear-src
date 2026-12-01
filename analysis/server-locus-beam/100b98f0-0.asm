
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b98f0 <.text+0xb88f0>:
100b98f0:	56                   	push   esi
100b98f1:	8b f1                	mov    esi,ecx
100b98f3:	8b 06                	mov    eax,DWORD PTR [esi]
100b98f5:	ff 50 30             	call   DWORD PTR [eax+0x30]
100b98f8:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100b98fb:	33 c0                	xor    eax,eax
100b98fd:	c7 86 08 01 00 00 00 	mov    DWORD PTR [esi+0x108],0x0
100b9904:	00 00 00 
100b9907:	8b 8a a4 01 00 00    	mov    ecx,DWORD PTR [edx+0x1a4]
100b990d:	84 c9                	test   cl,cl
100b990f:	79 15                	jns    0x100b9926
100b9911:	c7 86 08 01 00 00 40 	mov    DWORD PTR [esi+0x108],0x40
100b9918:	00 00 00 
100b991b:	b8 40 00 00 00       	mov    eax,0x40
100b9920:	8b 8a a4 01 00 00    	mov    ecx,DWORD PTR [edx+0x1a4]
100b9926:	f7 c1 00 01 00 00    	test   ecx,0x100
100b992c:	74 11                	je     0x100b993f
100b992e:	0d 80 00 00 00       	or     eax,0x80
100b9933:	89 86 08 01 00 00    	mov    DWORD PTR [esi+0x108],eax
100b9939:	8b 8a a4 01 00 00    	mov    ecx,DWORD PTR [edx+0x1a4]
100b993f:	f7 c1 00 04 00 00    	test   ecx,0x400
100b9945:	74 0f                	je     0x100b9956
100b9947:	83 c8 10             	or     eax,0x10
100b994a:	89 86 08 01 00 00    	mov    DWORD PTR [esi+0x108],eax
100b9950:	8b 8a a4 01 00 00    	mov    ecx,DWORD PTR [edx+0x1a4]
100b9956:	f7 c1 00 02 00 00    	test   ecx,0x200
100b995c:	74 09                	je     0x100b9967
100b995e:	83 c8 20             	or     eax,0x20
100b9961:	89 86 08 01 00 00    	mov    DWORD PTR [esi+0x108],eax
100b9967:	5e                   	pop    esi
100b9968:	c3                   	ret
