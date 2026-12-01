
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10086bb0 <.text+0x85bb0>:
10086bb0:	56                   	push   esi
10086bb1:	57                   	push   edi
10086bb2:	8b f9                	mov    edi,ecx
10086bb4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10086bb7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10086bbd:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10086bc3:	8b f0                	mov    esi,eax
10086bc5:	83 c4 04             	add    esp,0x4
10086bc8:	85 f6                	test   esi,esi
10086bca:	75 13                	jne    0x10086bdf
10086bcc:	68 5c 61 1a 10       	push   0x101a615c
10086bd1:	6a 01                	push   0x1
10086bd3:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10086bd9:	83 c4 08             	add    esp,0x8
10086bdc:	5f                   	pop    edi
10086bdd:	5e                   	pop    esi
10086bde:	c3                   	ret
10086bdf:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
10086be2:	8d 46 6c             	lea    eax,[esi+0x6c]
10086be5:	69 8a 2c 01 00 00 b0 	imul   ecx,DWORD PTR [edx+0x12c],0xb0
10086bec:	00 00 00 
10086bef:	03 8e a8 00 00 00    	add    ecx,DWORD PTR [esi+0xa8]
10086bf5:	03 c1                	add    eax,ecx
10086bf7:	50                   	push   eax
10086bf8:	8d 46 60             	lea    eax,[esi+0x60]
10086bfb:	03 c1                	add    eax,ecx
10086bfd:	50                   	push   eax
10086bfe:	52                   	push   edx
10086bff:	e8 2c 34 09 00       	call   0x1011a030
10086c04:	83 c4 0c             	add    esp,0xc
10086c07:	5f                   	pop    edi
10086c08:	5e                   	pop    esi
10086c09:	c3                   	ret
