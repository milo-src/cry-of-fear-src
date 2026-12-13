
D:\Steam\steamapps\common\Cry of Fear\hw.dll:     file format pei-i386


Disassembly of section .text:

01d38bf6 <.text+0x37bf6>:
 1d38bf6:	55                   	push   ebp
 1d38bf7:	8b ec                	mov    ebp,esp
 1d38bf9:	51                   	push   ecx
 1d38bfa:	e8 39 f6 00 00       	call   0x1d48238
 1d38bff:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
 1d38c02:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 1d38c05:	50                   	push   eax
 1d38c06:	e8 a6 ff ff ff       	call   0x1d38bb1
 1d38c0b:	83 c4 04             	add    esp,0x4
 1d38c0e:	85 c0                	test   eax,eax
 1d38c10:	75 13                	jne    0x1d38c25
 1d38c12:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
 1d38c15:	51                   	push   ecx
 1d38c16:	68 f8 fe ea 01       	push   0x1eafef8
 1d38c1b:	e8 79 1e 01 00       	call   0x1d4aa99
 1d38c20:	83 c4 08             	add    esp,0x8
 1d38c23:	eb 0c                	jmp    0x1d38c31
 1d38c25:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
 1d38c28:	52                   	push   edx
 1d38c29:	e8 bd b4 00 00       	call   0x1d440eb
 1d38c2e:	83 c4 04             	add    esp,0x4
 1d38c31:	8b e5                	mov    esp,ebp
 1d38c33:	5d                   	pop    ebp
 1d38c34:	c3                   	ret
