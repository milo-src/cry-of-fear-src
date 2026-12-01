
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b0eb0 <.text+0xafeb0>:
100b0eb0:	55                   	push   ebp
100b0eb1:	8b ec                	mov    ebp,esp
100b0eb3:	83 ec 0c             	sub    esp,0xc
100b0eb6:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
100b0ebb:	33 c5                	xor    eax,ebp
100b0ebd:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100b0ec0:	8b 81 70 03 00 00    	mov    eax,DWORD PTR [ecx+0x370]
100b0ec6:	40                   	inc    eax
100b0ec7:	56                   	push   esi
100b0ec8:	50                   	push   eax
100b0ec9:	8b 81 6c 03 00 00    	mov    eax,DWORD PTR [ecx+0x36c]
100b0ecf:	40                   	inc    eax
100b0ed0:	50                   	push   eax
100b0ed1:	8d 45 f4             	lea    eax,[ebp-0xc]
100b0ed4:	68 8c 11 1c 10       	push   0x101c118c
100b0ed9:	50                   	push   eax
100b0eda:	e8 81 e2 f6 ff       	call   0x1001f160
100b0edf:	8d 45 f4             	lea    eax,[ebp-0xc]
100b0ee2:	50                   	push   eax
100b0ee3:	e8 76 a6 0b 00       	call   0x1016b55e
100b0ee8:	68 30 21 1a 10       	push   0x101a2130
100b0eed:	6a 00                	push   0x0
100b0eef:	8b f0                	mov    esi,eax
100b0ef1:	e8 6a 75 06 00       	call   0x10118460
100b0ef6:	83 c4 1c             	add    esp,0x1c
100b0ef9:	85 c0                	test   eax,eax
100b0efb:	74 15                	je     0x100b0f12
100b0efd:	ff 70 04             	push   DWORD PTR [eax+0x4]
100b0f00:	e8 db 16 f6 ff       	call   0x100125e0
100b0f05:	83 c4 04             	add    esp,0x4
100b0f08:	85 c0                	test   eax,eax
100b0f0a:	74 06                	je     0x100b0f12
100b0f0c:	89 b0 40 20 00 00    	mov    DWORD PTR [eax+0x2040],esi
100b0f12:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100b0f15:	33 cd                	xor    ecx,ebp
100b0f17:	5e                   	pop    esi
100b0f18:	e8 96 cc 08 00       	call   0x1013dbb3
100b0f1d:	8b e5                	mov    esp,ebp
100b0f1f:	5d                   	pop    ebp
100b0f20:	c2 10 00             	ret    0x10
