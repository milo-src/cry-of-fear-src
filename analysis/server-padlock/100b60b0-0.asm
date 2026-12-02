
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b60b0 <.text+0xb50b0>:
100b60b0:	55                   	push   ebp
100b60b1:	8b ec                	mov    ebp,esp
100b60b3:	83 ec 0c             	sub    esp,0xc
100b60b6:	56                   	push   esi
100b60b7:	57                   	push   edi
100b60b8:	68 30 21 1a 10       	push   0x101a2130
100b60bd:	6a 00                	push   0x0
100b60bf:	8b f9                	mov    edi,ecx
100b60c1:	e8 9a 23 06 00       	call   0x10118460
100b60c6:	8b f0                	mov    esi,eax
100b60c8:	83 c4 08             	add    esp,0x8
100b60cb:	85 f6                	test   esi,esi
100b60cd:	0f 84 d6 00 00 00    	je     0x100b61a9
100b60d3:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100b60d6:	51                   	push   ecx
100b60d7:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100b60de:	6a 03                	push   0x3
100b60e0:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
100b60e6:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b60eb:	57                   	push   edi
100b60ec:	57                   	push   edi
100b60ed:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100b60f3:	51                   	push   ecx
100b60f4:	e8 f7 be 04 00       	call   0x10101ff0
100b60f9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b60fc:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100b6102:	50                   	push   eax
100b6103:	50                   	push   eax
100b6104:	e8 77 10 06 00       	call   0x10117180
100b6109:	83 c4 1c             	add    esp,0x1c
100b610c:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
100b6113:	8d 45 f4             	lea    eax,[ebp-0xc]
100b6116:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
100b611d:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
100b6124:	6a 00                	push   0x0
100b6126:	68 ff 00 00 00       	push   0xff
100b612b:	83 ec 08             	sub    esp,0x8
100b612e:	c7 44 24 04 cd cc cc 	mov    DWORD PTR [esp+0x4],0x3dcccccd
100b6135:	3d 
100b6136:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
100b613d:	50                   	push   eax
100b613e:	56                   	push   esi
100b613f:	e8 bc 3a 06 00       	call   0x10119c00
100b6144:	83 c4 18             	add    esp,0x18
100b6147:	6a 01                	push   0x1
100b6149:	ff 76 04             	push   DWORD PTR [esi+0x4]
100b614c:	e8 8f c4 f5 ff       	call   0x100125e0
100b6151:	83 c4 04             	add    esp,0x4
100b6154:	8b c8                	mov    ecx,eax
100b6156:	e8 95 8e 02 00       	call   0x100deff0
100b615b:	ff 76 04             	push   DWORD PTR [esi+0x4]
100b615e:	e8 7d c4 f5 ff       	call   0x100125e0
100b6163:	83 a0 00 25 00 00 f7 	and    DWORD PTR [eax+0x2500],0xfffffff7
100b616a:	ff 76 04             	push   DWORD PTR [esi+0x4]
100b616d:	e8 6e c4 f5 ff       	call   0x100125e0
100b6172:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100b6175:	81 a0 a8 01 00 00 7f 	and    DWORD PTR [eax+0x1a8],0xffffff7f
100b617c:	ff ff ff 
100b617f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100b6182:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100b6188:	6a 00                	push   0x0
100b618a:	ff 35 d0 65 22 10    	push   DWORD PTR ds:0x102265d0
100b6190:	6a 01                	push   0x1
100b6192:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100b6198:	6a 00                	push   0x0
100b619a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100b61a0:	83 c4 1c             	add    esp,0x1c
100b61a3:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100b61a9:	5f                   	pop    edi
100b61aa:	5e                   	pop    esi
100b61ab:	8b e5                	mov    esp,ebp
100b61ad:	5d                   	pop    ebp
100b61ae:	c3                   	ret
