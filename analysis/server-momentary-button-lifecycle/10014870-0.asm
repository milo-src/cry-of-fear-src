
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10014870 <.text+0x13870>:
10014870:	55                   	push   ebp
10014871:	8b ec                	mov    ebp,esp
10014873:	51                   	push   ecx
10014874:	56                   	push   esi
10014875:	8b f1                	mov    esi,ecx
10014877:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1001487a:	8d 86 8c 01 00 00    	lea    eax,[esi+0x18c]
10014880:	50                   	push   eax
10014881:	8d 42 50             	lea    eax,[edx+0x50]
10014884:	50                   	push   eax
10014885:	ff b2 a4 01 00 00    	push   DWORD PTR [edx+0x1a4]
1001488b:	e8 30 d5 0e 00       	call   0x10101dc0
10014890:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10014893:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10014898:	83 c4 0c             	add    esp,0xc
1001489b:	f3 0f 5e 86 08 01 00 	divss  xmm0,DWORD PTR [esi+0x108]
100148a2:	00 
100148a3:	6a 00                	push   0x0
100148a5:	51                   	push   ecx
100148a6:	8b ce                	mov    ecx,esi
100148a8:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
100148ad:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100148b2:	e8 49 13 00 00       	call   0x10015c00
100148b7:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100148bc:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
100148c3:	76 0d                	jbe    0x100148d2
100148c5:	51                   	push   ecx
100148c6:	8b ce                	mov    ecx,esi
100148c8:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100148cd:	e8 0e 16 00 00       	call   0x10015ee0
100148d2:	5e                   	pop    esi
100148d3:	8b e5                	mov    esp,ebp
100148d5:	5d                   	pop    ebp
100148d6:	c3                   	ret
