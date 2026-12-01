
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10119200 <.text+0x118200>:
10119200:	55                   	push   ebp
10119201:	8b ec                	mov    ebp,esp
10119203:	8d 45 0c             	lea    eax,[ebp+0xc]
10119206:	50                   	push   eax
10119207:	6a 00                	push   0x0
10119209:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1011920c:	6a ff                	push   0xffffffff
1011920e:	68 88 14 23 10       	push   0x10231488
10119213:	e8 78 85 ee ff       	call   0x10001790
10119218:	8b 08                	mov    ecx,DWORD PTR [eax]
1011921a:	ff 70 04             	push   DWORD PTR [eax+0x4]
1011921d:	83 c9 01             	or     ecx,0x1
10119220:	51                   	push   ecx
10119221:	e8 3b 3d 04 00       	call   0x1015cf61
10119226:	68 88 14 23 10       	push   0x10231488
1011922b:	68 4c 12 1a 10       	push   0x101a124c
10119230:	6a 05                	push   0x5
10119232:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10119238:	83 c4 28             	add    esp,0x28
1011923b:	5d                   	pop    ebp
1011923c:	c3                   	ret
