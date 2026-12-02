
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10021130 <.text+0x20130>:
10021130:	55                   	push   ebp
10021131:	8b ec                	mov    ebp,esp
10021133:	51                   	push   ecx
10021134:	56                   	push   esi
10021135:	8b f1                	mov    esi,ecx
10021137:	6a 00                	push   0x0
10021139:	6a 01                	push   0x1
1002113b:	6a 03                	push   0x3
1002113d:	8b 06                	mov    eax,DWORD PTR [esi]
1002113f:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10021145:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1002114b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1002114e:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10021154:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10021157:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002115d:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10021163:	83 c4 04             	add    esp,0x4
10021166:	50                   	push   eax
10021167:	e8 24 e2 fe ff       	call   0x1000f390
1002116c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10021171:	83 c4 08             	add    esp,0x8
10021174:	d8 00                	fadd   DWORD PTR [eax]
10021176:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1002117c:	5e                   	pop    esi
1002117d:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10021180:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10021185:	f3 0f 11 80 08 03 00 	movss  DWORD PTR [eax+0x308],xmm0
1002118c:	00 
1002118d:	8b e5                	mov    esp,ebp
1002118f:	5d                   	pop    ebp
10021190:	c3                   	ret
