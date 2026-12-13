
D:\Steam\steamapps\common\Cry of Fear\hw.dll:     file format pei-i386


Disassembly of section .text:

01da3ee2 <.text+0xa2ee2>:
 1da3ee2:	55                   	push   ebp
 1da3ee3:	8b ec                	mov    ebp,esp
 1da3ee5:	51                   	push   ecx
 1da3ee6:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 1da3ee9:	50                   	push   eax
 1da3eea:	e8 d3 27 fa ff       	call   0x1d466c2
 1da3eef:	83 c4 04             	add    esp,0x4
 1da3ef2:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
 1da3ef5:	83 7d fc 00          	cmp    DWORD PTR [ebp-0x4],0x0
 1da3ef9:	74 25                	je     0x1da3f20
 1da3efb:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
 1da3efe:	03 4d fc             	add    ecx,DWORD PTR [ebp-0x4]
 1da3f01:	0f be 51 ff          	movsx  edx,BYTE PTR [ecx-0x1]
 1da3f05:	83 fa 0a             	cmp    edx,0xa
 1da3f08:	74 0f                	je     0x1da3f19
 1da3f0a:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 1da3f0d:	03 45 fc             	add    eax,DWORD PTR [ebp-0x4]
 1da3f10:	0f be 48 ff          	movsx  ecx,BYTE PTR [eax-0x1]
 1da3f14:	83 f9 3b             	cmp    ecx,0x3b
 1da3f17:	75 07                	jne    0x1da3f20
 1da3f19:	b8 01 00 00 00       	mov    eax,0x1
 1da3f1e:	eb 02                	jmp    0x1da3f22
 1da3f20:	33 c0                	xor    eax,eax
 1da3f22:	8b e5                	mov    esp,ebp
 1da3f24:	5d                   	pop    ebp
 1da3f25:	c3                   	ret
