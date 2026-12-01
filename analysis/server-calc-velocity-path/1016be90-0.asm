
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1016be90 <.text+0x16ae90>:
1016be90:	83 ec 08             	sub    esp,0x8
1016be93:	0f ae 5c 24 04       	stmxcsr DWORD PTR [esp+0x4]
1016be98:	8b 44 24 04          	mov    eax,DWORD PTR [esp+0x4]
1016be9c:	25 80 7f 00 00       	and    eax,0x7f80
1016bea1:	3d 80 1f 00 00       	cmp    eax,0x1f80
1016bea6:	0f 85 cc 00 00 00    	jne    0x1016bf78
1016beac:	d9 3c 24             	fnstcw WORD PTR [esp]
1016beaf:	0f b7 04 24          	movzx  eax,WORD PTR [esp]
1016beb3:	83 e0 7f             	and    eax,0x7f
1016beb6:	83 f8 7f             	cmp    eax,0x7f
1016beb9:	0f 85 b9 00 00 00    	jne    0x1016bf78
1016bebf:	66 0f c5 c0 03       	pextrw eax,xmm0,0x3
1016bec4:	8b c8                	mov    ecx,eax
1016bec6:	25 f0 7f 00 00       	and    eax,0x7ff0
1016becb:	3d f0 7f 00 00       	cmp    eax,0x7ff0
1016bed0:	74 30                	je     0x1016bf02
1016bed2:	8b c1                	mov    eax,ecx
1016bed4:	25 00 80 00 00       	and    eax,0x8000
1016bed9:	75 08                	jne    0x1016bee3
1016bedb:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1016bedf:	83 c4 08             	add    esp,0x8
1016bee2:	c3                   	ret
1016bee3:	66 0f d6 04 24       	movq   QWORD PTR [esp],xmm0
1016bee8:	83 3c 24 00          	cmp    DWORD PTR [esp],0x0
1016beec:	75 50                	jne    0x1016bf3e
1016beee:	81 f9 00 80 00 00    	cmp    ecx,0x8000
1016bef4:	75 48                	jne    0x1016bf3e
1016bef6:	66 0f c5 c0 02       	pextrw eax,xmm0,0x2
1016befb:	83 f8 00             	cmp    eax,0x0
1016befe:	75 3e                	jne    0x1016bf3e
1016bf00:	eb d9                	jmp    0x1016bedb
1016bf02:	8b c1                	mov    eax,ecx
1016bf04:	83 e0 0f             	and    eax,0xf
1016bf07:	75 24                	jne    0x1016bf2d
1016bf09:	66 0f c5 c0 02       	pextrw eax,xmm0,0x2
1016bf0e:	25 ff ff 00 00       	and    eax,0xffff
1016bf13:	75 18                	jne    0x1016bf2d
1016bf15:	66 0f c5 c0 01       	pextrw eax,xmm0,0x1
1016bf1a:	25 ff ff 00 00       	and    eax,0xffff
1016bf1f:	75 0c                	jne    0x1016bf2d
1016bf21:	66 0f c5 c0 00       	pextrw eax,xmm0,0x0
1016bf26:	25 ff ff 00 00       	and    eax,0xffff
1016bf2b:	74 a5                	je     0x1016bed2
1016bf2d:	66 0f d6 04 24       	movq   QWORD PTR [esp],xmm0
1016bf32:	80 4c 24 06 08       	or     BYTE PTR [esp+0x6],0x8
1016bf37:	ba f5 03 00 00       	mov    edx,0x3f5
1016bf3c:	eb 14                	jmp    0x1016bf52
1016bf3e:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1016bf45:	c7 44 24 04 00 00 f8 	mov    DWORD PTR [esp+0x4],0xfff80000
1016bf4c:	ff 
1016bf4d:	ba 31 00 00 00       	mov    edx,0x31
1016bf52:	83 ec 10             	sub    esp,0x10
1016bf55:	89 54 24 0c          	mov    DWORD PTR [esp+0xc],edx
1016bf59:	8b d4                	mov    edx,esp
1016bf5b:	83 c2 10             	add    edx,0x10
1016bf5e:	89 54 24 08          	mov    DWORD PTR [esp+0x8],edx
1016bf62:	89 54 24 04          	mov    DWORD PTR [esp+0x4],edx
1016bf66:	89 14 24             	mov    DWORD PTR [esp],edx
1016bf69:	e8 19 66 01 00       	call   0x10182587
1016bf6e:	66 0f 12 44 24 10    	movlpd xmm0,QWORD PTR [esp+0x10]
1016bf74:	83 c4 18             	add    esp,0x18
1016bf77:	c3                   	ret
1016bf78:	66 0f d6 04 24       	movq   QWORD PTR [esp],xmm0
1016bf7d:	e8 1e 6b 01 00       	call   0x10182aa0
1016bf82:	dd 1c 24             	fstp   QWORD PTR [esp]
1016bf85:	f3 0f 7e 04 24       	movq   xmm0,QWORD PTR [esp]
1016bf8a:	83 c4 08             	add    esp,0x8
1016bf8d:	c3                   	ret
