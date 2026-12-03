
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10057890 <.text+0x56890>:
10057890:	55                   	push   ebp
10057891:	8b ec                	mov    ebp,esp
10057893:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10057896:	56                   	push   esi
10057897:	57                   	push   edi
10057898:	8b f9                	mov    edi,ecx
1005789a:	8b f7                	mov    esi,edi
1005789c:	2b f0                	sub    esi,eax
1005789e:	66 90                	xchg   ax,ax
100578a0:	8a 10                	mov    dl,BYTE PTR [eax]
100578a2:	8d 40 01             	lea    eax,[eax+0x1]
100578a5:	88 54 06 ff          	mov    BYTE PTR [esi+eax*1-0x1],dl
100578a9:	84 d2                	test   dl,dl
100578ab:	75 f3                	jne    0x100578a0
100578ad:	8b 75 0c             	mov    esi,DWORD PTR [ebp+0xc]
100578b0:	33 c9                	xor    ecx,ecx
100578b2:	8b c6                	mov    eax,esi
100578b4:	ba 10 00 00 00       	mov    edx,0x10
100578b9:	f7 e2                	mul    edx
100578bb:	0f 90 c1             	seto   cl
100578be:	f7 d9                	neg    ecx
100578c0:	0b c8                	or     ecx,eax
100578c2:	51                   	push   ecx
100578c3:	e8 ea c9 05 00       	call   0x100b42b2
100578c8:	89 77 18             	mov    DWORD PTR [edi+0x18],esi
100578cb:	c1 e6 04             	shl    esi,0x4
100578ce:	56                   	push   esi
100578cf:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100578d2:	89 47 14             	mov    DWORD PTR [edi+0x14],eax
100578d5:	50                   	push   eax
100578d6:	e8 15 b9 07 00       	call   0x100d31f0
100578db:	a1 40 e9 1b 10       	mov    eax,ds:0x101be940
100578e0:	83 c4 10             	add    esp,0x10
100578e3:	89 47 10             	mov    DWORD PTR [edi+0x10],eax
100578e6:	8b c7                	mov    eax,edi
100578e8:	89 3d 40 e9 1b 10    	mov    DWORD PTR ds:0x101be940,edi
100578ee:	5f                   	pop    edi
100578ef:	5e                   	pop    esi
100578f0:	5d                   	pop    ebp
100578f1:	c2 0c 00             	ret    0xc
