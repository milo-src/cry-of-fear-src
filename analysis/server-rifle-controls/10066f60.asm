
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10066f60 <.text+0x65f60>:
10066f60:	55                   	push   ebp
10066f61:	8b ec                	mov    ebp,esp
10066f63:	83 ec 0c             	sub    esp,0xc
10066f66:	56                   	push   esi
10066f67:	8b f1                	mov    esi,ecx
10066f69:	80 be 06 01 00 00 00 	cmp    BYTE PTR [esi+0x106],0x0
10066f70:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10066f76:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10066f79:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10066f7f:	6a 00                	push   0x0
10066f81:	0f 84 0d 01 00 00    	je     0x10067094
10066f87:	ff 35 cc 65 22 10    	push   DWORD PTR ds:0x102265cc
10066f8d:	6a 01                	push   0x1
10066f8f:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10066f95:	83 c4 0c             	add    esp,0xc
10066f98:	c7 04 24 00 80 26 44 	mov    DWORD PTR [esp],0x44268000
10066f9f:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10066fa5:	6a 01                	push   0x1
10066fa7:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10066fad:	6a 01                	push   0x1
10066faf:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10066fb5:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
10066fbb:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10066fc1:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10066fc4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10066fca:	6a 00                	push   0x0
10066fcc:	ff 35 68 66 22 10    	push   DWORD PTR ds:0x10226668
10066fd2:	6a 01                	push   0x1
10066fd4:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10066fda:	83 c4 18             	add    esp,0x18
10066fdd:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10066fe4:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10066fea:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10066ff1:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10066ff7:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10066ffe:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
10067004:	6a 1e                	push   0x1e
10067006:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1006700c:	6a 01                	push   0x1
1006700e:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10067014:	83 c4 0c             	add    esp,0xc
10067017:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1006701d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10067023:	b9 68 77 1b 10       	mov    ecx,0x101b7768
10067028:	6a 00                	push   0x0
1006702a:	68 ff 00 00 00       	push   0xff
1006702f:	83 ec 08             	sub    esp,0x8
10067032:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
10067039:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1006703c:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
10067043:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
1006704a:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10067051:	00 
10067052:	c7 80 74 02 00 00 00 	mov    DWORD PTR [eax+0x274],0x41f00000
10067059:	00 f0 41 
1006705c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10067061:	c7 04 24 cd cc 4c 3e 	mov    DWORD PTR [esp],0x3e4ccccd
10067068:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1006706e:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10067074:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10067077:	89 88 bc 00 00 00    	mov    DWORD PTR [eax+0xbc],ecx
1006707d:	8d 45 f4             	lea    eax,[ebp-0xc]
10067080:	50                   	push   eax
10067081:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10067087:	e8 74 2b 0b 00       	call   0x10119c00
1006708c:	83 c4 18             	add    esp,0x18
1006708f:	5e                   	pop    esi
10067090:	8b e5                	mov    esp,ebp
10067092:	5d                   	pop    ebp
10067093:	c3                   	ret
10067094:	ff 35 68 66 22 10    	push   DWORD PTR ds:0x10226668
1006709a:	6a 01                	push   0x1
1006709c:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100670a2:	83 c4 0c             	add    esp,0xc
100670a5:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100670ac:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100670b2:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100670b9:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100670bf:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100670c6:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100670cc:	6a 1e                	push   0x1e
100670ce:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100670d4:	6a 00                	push   0x0
100670d6:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100670dc:	83 c4 0c             	add    esp,0xc
100670df:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100670e5:	6a 00                	push   0x0
100670e7:	68 ff 00 00 00       	push   0xff
100670ec:	83 ec 08             	sub    esp,0x8
100670ef:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
100670f6:	8d 45 f4             	lea    eax,[ebp-0xc]
100670f9:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
10067100:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
10067107:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1006710e:	00 
1006710f:	c7 04 24 cd cc 4c 3e 	mov    DWORD PTR [esp],0x3e4ccccd
10067116:	50                   	push   eax
10067117:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1006711d:	e8 de 2a 0b 00       	call   0x10119c00
10067122:	8b 8e 6c 01 00 00    	mov    ecx,DWORD PTR [esi+0x16c]
10067128:	83 c4 18             	add    esp,0x18
1006712b:	85 c9                	test   ecx,ecx
1006712d:	75 10                	jne    0x1006713f
1006712f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10067134:	b9 c8 76 1b 10       	mov    ecx,0x101b76c8
10067139:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1006713f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10067145:	5e                   	pop    esi
10067146:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10067149:	89 88 bc 00 00 00    	mov    DWORD PTR [eax+0xbc],ecx
1006714f:	8b e5                	mov    esp,ebp
10067151:	5d                   	pop    ebp
10067152:	c3                   	ret
