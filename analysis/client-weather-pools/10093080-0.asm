
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10093080 <.text+0x92080>:
10093080:	55                   	push   ebp
10093081:	8b ec                	mov    ebp,esp
10093083:	81 3d 4c 50 54 10 a0 	cmp    DWORD PTR ds:0x1054504c,0xfa0
1009308a:	0f 00 00 
1009308d:	7c 0e                	jl     0x1009309d
1009308f:	c7 45 08 e0 0f 15 10 	mov    DWORD PTR [ebp+0x8],0x10150fe0
10093096:	5d                   	pop    ebp
10093097:	ff 25 a8 26 1b 10    	jmp    DWORD PTR ds:0x101b26a8
1009309d:	a1 48 02 19 10       	mov    eax,ds:0x10190248
100930a2:	56                   	push   esi
100930a3:	3b 05 40 02 19 10    	cmp    eax,DWORD PTR ds:0x10190240
100930a9:	0f 84 a4 00 00 00    	je     0x10093153
100930af:	8b 0d 3c 02 19 10    	mov    ecx,DWORD PTR ds:0x1019023c
100930b5:	6b d0 34             	imul   edx,eax,0x34
100930b8:	8b 01                	mov    eax,DWORD PTR [ecx]
100930ba:	8b 34 0a             	mov    esi,DWORD PTR [edx+ecx*1]
100930bd:	89 04 0a             	mov    DWORD PTR [edx+ecx*1],eax
100930c0:	a1 3c 02 19 10       	mov    eax,ds:0x1019023c
100930c5:	8b 0d 48 02 19 10    	mov    ecx,DWORD PTR ds:0x10190248
100930cb:	89 08                	mov    DWORD PTR [eax],ecx
100930cd:	8b 0d 3c 02 19 10    	mov    ecx,DWORD PTR ds:0x1019023c
100930d3:	89 35 48 02 19 10    	mov    DWORD PTR ds:0x10190248,esi
100930d9:	6b 01 34             	imul   eax,DWORD PTR [ecx],0x34
100930dc:	8d 71 04             	lea    esi,[ecx+0x4]
100930df:	03 f0                	add    esi,eax
100930e1:	74 70                	je     0x10093153
100930e3:	83 ec 08             	sub    esp,0x8
100930e6:	c7 44 24 04 66 66 66 	mov    DWORD PTR [esp+0x4],0x3f666666
100930ed:	3f 
100930ee:	c7 04 24 9a 99 19 3f 	mov    DWORD PTR [esp],0x3f19999a
100930f5:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
100930fb:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100930fe:	d9 5e 14             	fstp   DWORD PTR [esi+0x14]
10093101:	8b 41 08             	mov    eax,DWORD PTR [ecx+0x8]
10093104:	89 46 08             	mov    DWORD PTR [esi+0x8],eax
10093107:	8b 41 0c             	mov    eax,DWORD PTR [ecx+0xc]
1009310a:	89 46 0c             	mov    DWORD PTR [esi+0xc],eax
1009310d:	8b 41 10             	mov    eax,DWORD PTR [ecx+0x10]
10093110:	89 46 10             	mov    DWORD PTR [esi+0x10],eax
10093113:	8b 41 10             	mov    eax,DWORD PTR [ecx+0x10]
10093116:	89 46 10             	mov    DWORD PTR [esi+0x10],eax
10093119:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
1009311f:	d9 1e                	fstp   DWORD PTR [esi]
10093121:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10093128:	3f 
10093129:	c7 04 24 33 33 33 3f 	mov    DWORD PTR [esp],0x3f333333
10093130:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
10093136:	83 c4 08             	add    esp,0x8
10093139:	c7 46 18 01 00 00 00 	mov    DWORD PTR [esi+0x18],0x1
10093140:	d9 5e 04             	fstp   DWORD PTR [esi+0x4]
10093143:	c7 46 1c 00 00 00 00 	mov    DWORD PTR [esi+0x1c],0x0
1009314a:	ff 05 4c 50 54 10    	inc    DWORD PTR ds:0x1054504c
10093150:	5e                   	pop    esi
10093151:	5d                   	pop    ebp
10093152:	c3                   	ret
10093153:	5e                   	pop    esi
10093154:	c7 45 08 00 10 15 10 	mov    DWORD PTR [ebp+0x8],0x10151000
1009315b:	5d                   	pop    ebp
1009315c:	ff 25 a8 26 1b 10    	jmp    DWORD PTR ds:0x101b26a8
