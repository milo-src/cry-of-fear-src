
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10040210 <.text+0x3f210>:
10040210:	55                   	push   ebp
10040211:	8b ec                	mov    ebp,esp
10040213:	83 ec 0c             	sub    esp,0xc
10040216:	8d 45 f4             	lea    eax,[ebp-0xc]
10040219:	56                   	push   esi
1004021a:	8b f1                	mov    esi,ecx
1004021c:	51                   	push   ecx
1004021d:	c7 04 24 b6 7e b2 3d 	mov    DWORD PTR [esp],0x3db27eb6
10040224:	50                   	push   eax
10040225:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1004022b:	e8 70 fc 09 00       	call   0x100dfea0
10040230:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10040235:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
1004023c:	00 
1004023d:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10040240:	77 59                	ja     0x1004029b
10040242:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10040249:	75 50                	jne    0x1004029b
1004024b:	83 be 40 01 00 00 00 	cmp    DWORD PTR [esi+0x140],0x0
10040252:	75 47                	jne    0x1004029b
10040254:	8b 06                	mov    eax,DWORD PTR [esi]
10040256:	8b ce                	mov    ecx,esi
10040258:	6a 00                	push   0x0
1004025a:	6a 01                	push   0x1
1004025c:	6a 00                	push   0x0
1004025e:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10040264:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1004026a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1004026d:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10040273:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10040276:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1004027c:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10040282:	83 c4 04             	add    esp,0x4
10040285:	50                   	push   eax
10040286:	e8 05 f1 fc ff       	call   0x1000f390
1004028b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10040290:	83 c4 08             	add    esp,0x8
10040293:	d8 00                	fadd   DWORD PTR [eax]
10040295:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
1004029b:	5e                   	pop    esi
1004029c:	8b e5                	mov    esp,ebp
1004029e:	5d                   	pop    ebp
1004029f:	c3                   	ret
