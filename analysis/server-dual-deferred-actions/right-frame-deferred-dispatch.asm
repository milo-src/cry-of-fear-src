
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10038ff8 <.text+0x37ff8>:
10038ff8:	8b 8e 18 01 00 00    	mov    ecx,DWORD PTR [esi+0x118]
10038ffe:	85 c9                	test   ecx,ecx
10039000:	0f 8e 79 01 00 00    	jle    0x1003917f
10039006:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003900b:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003900f:	0f 2f 86 1c 01 00 00 	comiss xmm0,DWORD PTR [esi+0x11c]
10039016:	0f 86 63 01 00 00    	jbe    0x1003917f
1003901c:	49                   	dec    ecx
1003901d:	83 f9 0a             	cmp    ecx,0xa
10039020:	0f 87 4f 01 00 00    	ja     0x10039175
10039026:	ff 24 8d 7c 93 03 10 	jmp    DWORD PTR [ecx*4+0x1003937c]
1003902d:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
10039033:	e8 b8 ea 0a 00       	call   0x100e7af0
10039038:	e9 38 01 00 00       	jmp    0x10039175
1003903d:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
10039043:	e8 88 f7 0a 00       	call   0x100e87d0
10039048:	e9 28 01 00 00       	jmp    0x10039175
1003904d:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
10039053:	e8 58 f0 0a 00       	call   0x100e80b0
10039058:	e9 18 01 00 00       	jmp    0x10039175
1003905d:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
10039063:	e8 d8 f3 0a 00       	call   0x100e8440
10039068:	e9 08 01 00 00       	jmp    0x10039175
1003906d:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
10039073:	e8 48 e7 0a 00       	call   0x100e77c0
10039078:	e9 f8 00 00 00       	jmp    0x10039175
1003907d:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
10039083:	e8 b8 e0 0a 00       	call   0x100e7140
10039088:	e9 e8 00 00 00       	jmp    0x10039175
1003908d:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
10039093:	e8 f8 e3 0a 00       	call   0x100e7490
10039098:	e9 d8 00 00 00       	jmp    0x10039175
1003909d:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
100390a3:	83 b8 14 1f 00 00 00 	cmp    DWORD PTR [eax+0x1f14],0x0
100390aa:	75 34                	jne    0x100390e0
100390ac:	8b 88 d0 05 00 00    	mov    ecx,DWORD PTR [eax+0x5d0]
100390b2:	f6 c1 01             	test   cl,0x1
100390b5:	75 0f                	jne    0x100390c6
100390b7:	83 c9 01             	or     ecx,0x1
100390ba:	89 88 d0 05 00 00    	mov    DWORD PTR [eax+0x5d0],ecx
100390c0:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
100390c6:	8b 88 d0 05 00 00    	mov    ecx,DWORD PTR [eax+0x5d0]
100390cc:	f6 c1 02             	test   cl,0x2
100390cf:	74 0f                	je     0x100390e0
100390d1:	83 e1 fd             	and    ecx,0xfffffffd
100390d4:	89 88 d0 05 00 00    	mov    DWORD PTR [eax+0x5d0],ecx
100390da:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
100390e0:	c7 80 98 1e 00 00 01 	mov    DWORD PTR [eax+0x1e98],0x1
100390e7:	00 00 00 
100390ea:	e9 86 00 00 00       	jmp    0x10039175
100390ef:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
100390f5:	8b 88 d0 05 00 00    	mov    ecx,DWORD PTR [eax+0x5d0]
100390fb:	f6 c1 01             	test   cl,0x1
100390fe:	74 0f                	je     0x1003910f
10039100:	83 e1 fe             	and    ecx,0xfffffffe
10039103:	89 88 d0 05 00 00    	mov    DWORD PTR [eax+0x5d0],ecx
10039109:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
1003910f:	8b 88 d0 05 00 00    	mov    ecx,DWORD PTR [eax+0x5d0]
10039115:	f6 c1 02             	test   cl,0x2
10039118:	74 0f                	je     0x10039129
1003911a:	83 e1 fd             	and    ecx,0xfffffffd
1003911d:	89 88 d0 05 00 00    	mov    DWORD PTR [eax+0x5d0],ecx
10039123:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
10039129:	c7 80 98 1e 00 00 00 	mov    DWORD PTR [eax+0x1e98],0x0
10039130:	00 00 00 
10039133:	eb 40                	jmp    0x10039175
10039135:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
1003913b:	e8 50 dd 0a 00       	call   0x100e6e90
10039140:	eb 33                	jmp    0x10039175
10039142:	8b 86 e8 00 00 00    	mov    eax,DWORD PTR [esi+0xe8]
10039148:	85 c0                	test   eax,eax
1003914a:	74 29                	je     0x10039175
1003914c:	8b 80 2c 25 00 00    	mov    eax,DWORD PTR [eax+0x252c]
10039152:	85 c0                	test   eax,eax
10039154:	74 1f                	je     0x10039175
10039156:	83 b8 68 01 00 00 0f 	cmp    DWORD PTR [eax+0x168],0xf
1003915d:	75 16                	jne    0x10039175
1003915f:	ff 70 04             	push   DWORD PTR [eax+0x4]
10039162:	e8 19 60 ff ff       	call   0x1002f180
10039167:	83 c4 04             	add    esp,0x4
1003916a:	85 c0                	test   eax,eax
1003916c:	74 07                	je     0x10039175
1003916e:	8b c8                	mov    ecx,eax
10039170:	e8 ab d4 ff ff       	call   0x10036620
10039175:	c7 86 18 01 00 00 00 	mov    DWORD PTR [esi+0x118],0x0
1003917c:	00 00 00 
