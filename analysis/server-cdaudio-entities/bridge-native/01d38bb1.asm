
D:\Steam\steamapps\common\Cry of Fear\hw.dll:     file format pei-i386


Disassembly of section .text:

01d38bb1 <.text+0x37bb1>:
 1d38bb1:	55                   	push   ebp
 1d38bb2:	8b ec                	mov    ebp,esp
 1d38bb4:	51                   	push   ecx
 1d38bb5:	6a 06                	push   0x6
 1d38bb7:	68 e4 fe ea 01       	push   0x1eafee4
 1d38bbc:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 1d38bbf:	50                   	push   eax
 1d38bc0:	e8 6b ae 13 00       	call   0x1e73a30
 1d38bc5:	83 c4 0c             	add    esp,0xc
 1d38bc8:	f7 d8                	neg    eax
 1d38bca:	1b c0                	sbb    eax,eax
 1d38bcc:	f7 d8                	neg    eax
 1d38bce:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
 1d38bd1:	68 ec fe ea 01       	push   0x1eafeec
 1d38bd6:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
 1d38bd9:	51                   	push   ecx
 1d38bda:	e8 7e 9e 0a 00       	call   0x1de2a5d
 1d38bdf:	83 c4 08             	add    esp,0x8
 1d38be2:	f7 d8                	neg    eax
 1d38be4:	1b c0                	sbb    eax,eax
 1d38be6:	40                   	inc    eax
 1d38be7:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
 1d38bea:	23 d0                	and    edx,eax
 1d38bec:	89 55 fc             	mov    DWORD PTR [ebp-0x4],edx
 1d38bef:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 1d38bf2:	8b e5                	mov    esp,ebp
 1d38bf4:	5d                   	pop    ebp
 1d38bf5:	c3                   	ret
