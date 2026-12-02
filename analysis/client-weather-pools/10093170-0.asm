
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10093170 <.text+0x92170>:
10093170:	55                   	push   ebp
10093171:	8b ec                	mov    ebp,esp
10093173:	81 3d 4c 50 54 10 a0 	cmp    DWORD PTR ds:0x1054504c,0xfa0
1009317a:	0f 00 00 
1009317d:	7c 0e                	jl     0x1009318d
1009317f:	c7 45 08 e0 0f 15 10 	mov    DWORD PTR [ebp+0x8],0x10150fe0
10093186:	5d                   	pop    ebp
10093187:	ff 25 a8 26 1b 10    	jmp    DWORD PTR ds:0x101b26a8
1009318d:	a1 48 02 19 10       	mov    eax,ds:0x10190248
10093192:	56                   	push   esi
10093193:	3b 05 40 02 19 10    	cmp    eax,DWORD PTR ds:0x10190240
10093199:	0f 84 a4 00 00 00    	je     0x10093243
1009319f:	8b 0d 3c 02 19 10    	mov    ecx,DWORD PTR ds:0x1019023c
100931a5:	6b d0 34             	imul   edx,eax,0x34
100931a8:	8b 01                	mov    eax,DWORD PTR [ecx]
100931aa:	8b 34 0a             	mov    esi,DWORD PTR [edx+ecx*1]
100931ad:	89 04 0a             	mov    DWORD PTR [edx+ecx*1],eax
100931b0:	a1 3c 02 19 10       	mov    eax,ds:0x1019023c
100931b5:	8b 0d 48 02 19 10    	mov    ecx,DWORD PTR ds:0x10190248
100931bb:	89 08                	mov    DWORD PTR [eax],ecx
100931bd:	8b 0d 3c 02 19 10    	mov    ecx,DWORD PTR ds:0x1019023c
100931c3:	89 35 48 02 19 10    	mov    DWORD PTR ds:0x10190248,esi
100931c9:	6b 01 34             	imul   eax,DWORD PTR [ecx],0x34
100931cc:	8d 71 04             	lea    esi,[ecx+0x4]
100931cf:	03 f0                	add    esi,eax
100931d1:	74 70                	je     0x10093243
100931d3:	83 ec 08             	sub    esp,0x8
100931d6:	c7 44 24 04 66 66 66 	mov    DWORD PTR [esp+0x4],0x3f666666
100931dd:	3f 
100931de:	c7 04 24 9a 99 19 3f 	mov    DWORD PTR [esp],0x3f19999a
100931e5:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
100931eb:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
100931ee:	d9 5e 14             	fstp   DWORD PTR [esi+0x14]
100931f1:	8b 41 08             	mov    eax,DWORD PTR [ecx+0x8]
100931f4:	89 46 08             	mov    DWORD PTR [esi+0x8],eax
100931f7:	8b 41 0c             	mov    eax,DWORD PTR [ecx+0xc]
100931fa:	89 46 0c             	mov    DWORD PTR [esi+0xc],eax
100931fd:	8b 41 10             	mov    eax,DWORD PTR [ecx+0x10]
10093200:	89 46 10             	mov    DWORD PTR [esi+0x10],eax
10093203:	8b 41 10             	mov    eax,DWORD PTR [ecx+0x10]
10093206:	89 46 10             	mov    DWORD PTR [esi+0x10],eax
10093209:	ff 15 e0 26 1b 10    	call   DWORD PTR ds:0x101b26e0
1009320f:	d9 1e                	fstp   DWORD PTR [esi]
10093211:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
10093218:	3f 
10093219:	c7 04 24 33 33 33 3f 	mov    DWORD PTR [esp],0x3f333333
10093220:	ff 15 14 27 1b 10    	call   DWORD PTR ds:0x101b2714
10093226:	83 c4 08             	add    esp,0x8
10093229:	c7 46 18 00 00 00 00 	mov    DWORD PTR [esi+0x18],0x0
10093230:	d9 5e 04             	fstp   DWORD PTR [esi+0x4]
10093233:	c7 46 1c 00 00 00 00 	mov    DWORD PTR [esi+0x1c],0x0
1009323a:	ff 05 4c 50 54 10    	inc    DWORD PTR ds:0x1054504c
10093240:	5e                   	pop    esi
10093241:	5d                   	pop    ebp
10093242:	c3                   	ret
10093243:	5e                   	pop    esi
10093244:	c7 45 08 00 10 15 10 	mov    DWORD PTR [ebp+0x8],0x10151000
1009324b:	5d                   	pop    ebp
1009324c:	ff 25 a8 26 1b 10    	jmp    DWORD PTR ds:0x101b26a8
