
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100860e0 <.text+0x850e0>:
100860e0:	83 3d 30 02 19 10 01 	cmp    DWORD PTR ds:0x10190230,0x1
100860e7:	7e 3c                	jle    0x10086125
100860e9:	a1 2c 02 19 10       	mov    eax,ds:0x1019022c
100860ee:	b9 01 00 00 00       	mov    ecx,0x1
100860f3:	c7 00 00 00 00 00    	mov    DWORD PTR [eax],0x0
100860f9:	c7 05 38 02 19 10 01 	mov    DWORD PTR ds:0x10190238,0x1
10086100:	00 00 00 
10086103:	39 0d 30 02 19 10    	cmp    DWORD PTR ds:0x10190230,ecx
10086109:	7e 1a                	jle    0x10086125
1008610b:	ba 28 00 00 00       	mov    edx,0x28
10086110:	a1 2c 02 19 10       	mov    eax,ds:0x1019022c
10086115:	8d 52 28             	lea    edx,[edx+0x28]
10086118:	41                   	inc    ecx
10086119:	89 4c 02 d8          	mov    DWORD PTR [edx+eax*1-0x28],ecx
1008611d:	3b 0d 30 02 19 10    	cmp    ecx,DWORD PTR ds:0x10190230
10086123:	7c eb                	jl     0x10086110
10086125:	83 3d 40 02 19 10 01 	cmp    DWORD PTR ds:0x10190240,0x1
1008612c:	7e 3c                	jle    0x1008616a
1008612e:	a1 3c 02 19 10       	mov    eax,ds:0x1019023c
10086133:	b9 01 00 00 00       	mov    ecx,0x1
10086138:	c7 00 00 00 00 00    	mov    DWORD PTR [eax],0x0
1008613e:	c7 05 48 02 19 10 01 	mov    DWORD PTR ds:0x10190248,0x1
10086145:	00 00 00 
10086148:	39 0d 40 02 19 10    	cmp    DWORD PTR ds:0x10190240,ecx
1008614e:	7e 1a                	jle    0x1008616a
10086150:	ba 34 00 00 00       	mov    edx,0x34
10086155:	a1 3c 02 19 10       	mov    eax,ds:0x1019023c
1008615a:	8d 52 34             	lea    edx,[edx+0x34]
1008615d:	41                   	inc    ecx
1008615e:	89 4c 02 cc          	mov    DWORD PTR [edx+eax*1-0x34],ecx
10086162:	3b 0d 40 02 19 10    	cmp    ecx,DWORD PTR ds:0x10190240
10086168:	7c eb                	jl     0x10086155
1008616a:	c7 05 48 50 54 10 00 	mov    DWORD PTR ds:0x10545048,0x0
10086171:	00 00 00 
10086174:	c7 05 4c 50 54 10 00 	mov    DWORD PTR ds:0x1054504c,0x0
1008617b:	00 00 00 
1008617e:	e9 cd f6 ff ff       	jmp    0x10085850
