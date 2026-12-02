
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009cd30 <.text+0x9bd30>:
1009cd30:	56                   	push   esi
1009cd31:	8b f1                	mov    esi,ecx
1009cd33:	57                   	push   edi
1009cd34:	8b 06                	mov    eax,DWORD PTR [esi]
1009cd36:	ff 50 30             	call   DWORD PTR [eax+0x30]
1009cd39:	8d 96 e0 01 00 00    	lea    edx,[esi+0x1e0]
1009cd3f:	8b c2                	mov    eax,edx
1009cd41:	8d 78 01             	lea    edi,[eax+0x1]
1009cd44:	8a 08                	mov    cl,BYTE PTR [eax]
1009cd46:	40                   	inc    eax
1009cd47:	84 c9                	test   cl,cl
1009cd49:	75 f9                	jne    0x1009cd44
1009cd4b:	2b c7                	sub    eax,edi
1009cd4d:	83 f8 01             	cmp    eax,0x1
1009cd50:	77 31                	ja     0x1009cd83
1009cd52:	0f 10 05 58 e1 1b 10 	movups xmm0,XMMWORD PTR ds:0x101be158
1009cd59:	0f 11 02             	movups XMMWORD PTR [edx],xmm0
1009cd5c:	f3 0f 7e 05 68 e1 1b 	movq   xmm0,QWORD PTR ds:0x101be168
1009cd63:	10 
1009cd64:	66 0f d6 42 10       	movq   QWORD PTR [edx+0x10],xmm0
1009cd69:	a1 70 e1 1b 10       	mov    eax,ds:0x101be170
1009cd6e:	89 42 18             	mov    DWORD PTR [edx+0x18],eax
1009cd71:	66 a1 74 e1 1b 10    	mov    ax,ds:0x101be174
1009cd77:	66 89 42 1c          	mov    WORD PTR [edx+0x1c],ax
1009cd7b:	a0 76 e1 1b 10       	mov    al,ds:0x101be176
1009cd80:	88 42 1e             	mov    BYTE PTR [edx+0x1e],al
1009cd83:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cd86:	5f                   	pop    edi
1009cd87:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1009cd8e:	00 00 00 
1009cd91:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cd94:	c7 80 18 01 00 00 80 	mov    DWORD PTR [eax+0x118],0x80
1009cd9b:	00 00 00 
1009cd9e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009cda1:	5e                   	pop    esi
1009cda2:	c7 80 08 01 00 00 00 	mov    DWORD PTR [eax+0x108],0x0
1009cda9:	00 00 00 
1009cdac:	c3                   	ret
