
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10079ea0 <.text+0x78ea0>:
10079ea0:	56                   	push   esi
10079ea1:	68 f0 dc 1a 10       	push   0x101adcf0
10079ea6:	8b f1                	mov    esi,ecx
10079ea8:	e8 e3 ca 09 00       	call   0x10116990
10079ead:	68 f4 b9 1b 10       	push   0x101bb9f4
10079eb2:	e8 d9 ca 09 00       	call   0x10116990
10079eb7:	68 f4 9a 1a 10       	push   0x101a9af4
10079ebc:	e8 cf ca 09 00       	call   0x10116990
10079ec1:	68 08 ed 1a 10       	push   0x101aed08
10079ec6:	e8 65 cb 09 00       	call   0x10116a30
10079ecb:	68 38 ed 1a 10       	push   0x101aed38
10079ed0:	e8 5b cb 09 00       	call   0x10116a30
10079ed5:	68 54 ba 1b 10       	push   0x101bba54
10079eda:	e8 51 cb 09 00       	call   0x10116a30
10079edf:	68 84 ba 1b 10       	push   0x101bba84
10079ee4:	e8 47 cb 09 00       	call   0x10116a30
10079ee9:	68 60 de 1a 10       	push   0x101ade60
10079eee:	e8 3d cb 09 00       	call   0x10116a30
10079ef3:	68 b4 ba 1b 10       	push   0x101bbab4
10079ef8:	e8 33 cb 09 00       	call   0x10116a30
10079efd:	68 e0 ba 1b 10       	push   0x101bbae0
10079f02:	e8 29 cb 09 00       	call   0x10116a30
10079f07:	8b 86 6c 01 00 00    	mov    eax,DWORD PTR [esi+0x16c]
10079f0d:	83 c4 28             	add    esp,0x28
10079f10:	85 c0                	test   eax,eax
10079f12:	74 09                	je     0x10079f1d
10079f14:	50                   	push   eax
10079f15:	e8 26 ca 09 00       	call   0x10116940
10079f1a:	83 c4 04             	add    esp,0x4
10079f1d:	8b 86 70 01 00 00    	mov    eax,DWORD PTR [esi+0x170]
10079f23:	5e                   	pop    esi
10079f24:	85 c0                	test   eax,eax
10079f26:	74 09                	je     0x10079f31
10079f28:	50                   	push   eax
10079f29:	e8 12 ca 09 00       	call   0x10116940
10079f2e:	83 c4 04             	add    esp,0x4
10079f31:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10079f37:	85 c9                	test   ecx,ecx
10079f39:	74 14                	je     0x10079f4f
10079f3b:	8b 01                	mov    eax,DWORD PTR [ecx]
10079f3d:	ff 50 20             	call   DWORD PTR [eax+0x20]
10079f40:	85 c0                	test   eax,eax
10079f42:	74 0b                	je     0x10079f4f
10079f44:	68 0c bb 1b 10       	push   0x101bbb0c
10079f49:	e8 42 ca 09 00       	call   0x10116990
10079f4e:	59                   	pop    ecx
10079f4f:	c3                   	ret
