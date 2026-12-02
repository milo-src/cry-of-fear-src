
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1004bb80 <.text+0x4ab80>:
1004bb80:	55                   	push   ebp
1004bb81:	8b ec                	mov    ebp,esp
1004bb83:	83 ec 0c             	sub    esp,0xc
1004bb86:	a1 54 27 1b 10       	mov    eax,ds:0x101b2754
1004bb8b:	56                   	push   esi
1004bb8c:	57                   	push   edi
1004bb8d:	6a 00                	push   0x0
1004bb8f:	8b 80 00 01 00 00    	mov    eax,DWORD PTR [eax+0x100]
1004bb95:	ff d0                	call   eax
1004bb97:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1004bb9a:	8b f0                	mov    esi,eax
1004bb9c:	8b 0f                	mov    ecx,DWORD PTR [edi]
1004bb9e:	89 0e                	mov    DWORD PTR [esi],ecx
1004bba0:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1004bba3:	89 4e 04             	mov    DWORD PTR [esi+0x4],ecx
1004bba6:	8b 4f 08             	mov    ecx,DWORD PTR [edi+0x8]
1004bba9:	89 4e 08             	mov    DWORD PTR [esi+0x8],ecx
1004bbac:	c7 46 0c 00 00 00 43 	mov    DWORD PTR [esi+0xc],0x43000000
1004bbb3:	66 c7 46 10 e1 aa    	mov    WORD PTR [esi+0x10],0xaae1
1004bbb9:	c6 46 12 69          	mov    BYTE PTR [esi+0x12],0x69
1004bbbd:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
1004bbc3:	dc 05 48 98 14 10    	fadd   QWORD PTR ds:0x10149848
1004bbc9:	6a 00                	push   0x0
1004bbcb:	d9 5e 14             	fstp   DWORD PTR [esi+0x14]
1004bbce:	e8 1d 05 01 00       	call   0x1005c0f0
1004bbd3:	8b 0f                	mov    ecx,DWORD PTR [edi]
1004bbd5:	8b f0                	mov    esi,eax
1004bbd7:	f3 0f 10 0d 38 98 14 	movss  xmm1,DWORD PTR ds:0x10149838
1004bbde:	10 
1004bbdf:	83 c4 08             	add    esp,0x8
1004bbe2:	f3 0f 10 05 34 98 14 	movss  xmm0,DWORD PTR ds:0x10149834
1004bbe9:	10 
1004bbea:	0f 14 c8             	unpcklps xmm1,xmm0
1004bbed:	89 0e                	mov    DWORD PTR [esi],ecx
1004bbef:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1004bbf2:	89 4e 04             	mov    DWORD PTR [esi+0x4],ecx
1004bbf5:	8b 4f 08             	mov    ecx,DWORD PTR [edi+0x8]
1004bbf8:	c7 45 fc 29 5c 0f 3e 	mov    DWORD PTR [ebp-0x4],0x3e0f5c29
1004bbff:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1004bc02:	66 0f d6 4e 10       	movq   QWORD PTR [esi+0x10],xmm1
1004bc07:	89 4e 08             	mov    DWORD PTR [esi+0x8],ecx
1004bc0a:	c7 46 0c 00 00 00 43 	mov    DWORD PTR [esi+0xc],0x43000000
1004bc11:	89 46 18             	mov    DWORD PTR [esi+0x18],eax
1004bc14:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
1004bc1a:	dc 05 48 98 14 10    	fadd   QWORD PTR ds:0x10149848
1004bc20:	5f                   	pop    edi
1004bc21:	d9 5e 1c             	fstp   DWORD PTR [esi+0x1c]
1004bc24:	5e                   	pop    esi
1004bc25:	8b e5                	mov    esp,ebp
1004bc27:	5d                   	pop    ebp
1004bc28:	c3                   	ret
