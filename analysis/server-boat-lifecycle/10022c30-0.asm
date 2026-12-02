
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10022c30 <.text+0x21c30>:
10022c30:	55                   	push   ebp
10022c31:	8b ec                	mov    ebp,esp
10022c33:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10022c36:	56                   	push   esi
10022c37:	8b f1                	mov    esi,ecx
10022c39:	83 38 03             	cmp    DWORD PTR [eax],0x3
10022c3c:	75 7f                	jne    0x10022cbd
10022c3e:	6a 02                	push   0x2
10022c40:	6a 00                	push   0x0
10022c42:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10022c48:	83 c4 08             	add    esp,0x8
10022c4b:	83 e8 00             	sub    eax,0x0
10022c4e:	74 3f                	je     0x10022c8f
10022c50:	83 e8 01             	sub    eax,0x1
10022c53:	74 1d                	je     0x10022c72
10022c55:	83 e8 01             	sub    eax,0x1
10022c58:	75 63                	jne    0x10022cbd
10022c5a:	6a 64                	push   0x64
10022c5c:	50                   	push   eax
10022c5d:	83 ec 08             	sub    esp,0x8
10022c60:	89 44 24 04          	mov    DWORD PTR [esp+0x4],eax
10022c64:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10022c6b:	68 7c a6 1a 10       	push   0x101aa67c
10022c70:	eb 38                	jmp    0x10022caa
10022c72:	6a 64                	push   0x64
10022c74:	6a 00                	push   0x0
10022c76:	83 ec 08             	sub    esp,0x8
10022c79:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10022c80:	00 
10022c81:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10022c88:	68 68 a6 1a 10       	push   0x101aa668
10022c8d:	eb 1b                	jmp    0x10022caa
10022c8f:	6a 64                	push   0x64
10022c91:	6a 00                	push   0x0
10022c93:	83 ec 08             	sub    esp,0x8
10022c96:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10022c9d:	00 
10022c9e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10022ca5:	68 54 a6 1a 10       	push   0x101aa654
10022caa:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10022cad:	6a 02                	push   0x2
10022caf:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10022cb5:	e8 36 9d 0d 00       	call   0x100fc9f0
10022cba:	83 c4 1c             	add    esp,0x1c
10022cbd:	5e                   	pop    esi
10022cbe:	5d                   	pop    ebp
10022cbf:	c2 04 00             	ret    0x4
