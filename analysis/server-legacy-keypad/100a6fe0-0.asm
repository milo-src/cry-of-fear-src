
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a6fe0 <.text+0xa5fe0>:
100a6fe0:	55                   	push   ebp
100a6fe1:	8b ec                	mov    ebp,esp
100a6fe3:	83 ec 0c             	sub    esp,0xc
100a6fe6:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
100a6feb:	33 c5                	xor    eax,ebp
100a6fed:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100a6ff0:	56                   	push   esi
100a6ff1:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100a6ff4:	8b ce                	mov    ecx,esi
100a6ff6:	8b 06                	mov    eax,DWORD PTR [esi]
100a6ff8:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100a6ffe:	85 c0                	test   eax,eax
100a7000:	0f 84 81 00 00 00    	je     0x100a7087
100a7006:	ff 76 04             	push   DWORD PTR [esi+0x4]
100a7009:	e8 d2 b5 f6 ff       	call   0x100125e0
100a700e:	8b f0                	mov    esi,eax
100a7010:	83 c4 04             	add    esp,0x4
100a7013:	85 f6                	test   esi,esi
100a7015:	74 70                	je     0x100a7087
100a7017:	6a 09                	push   0x9
100a7019:	6a 01                	push   0x1
100a701b:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100a7021:	50                   	push   eax
100a7022:	8d 45 f4             	lea    eax,[ebp-0xc]
100a7025:	68 ec 4f 1c 10       	push   0x101c4fec
100a702a:	50                   	push   eax
100a702b:	e8 30 81 f7 ff       	call   0x1001f160
100a7030:	8d 45 f4             	lea    eax,[ebp-0xc]
100a7033:	50                   	push   eax
100a7034:	e8 25 45 0c 00       	call   0x1016b55e
100a7039:	89 86 40 20 00 00    	mov    DWORD PTR [esi+0x2040],eax
100a703f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a7042:	c7 86 44 20 00 00 01 	mov    DWORD PTR [esi+0x2044],0x1
100a7049:	00 00 00 
100a704c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a7052:	6a 00                	push   0x0
100a7054:	ff 35 8c 65 22 10    	push   DWORD PTR ds:0x1022658c
100a705a:	6a 01                	push   0x1
100a705c:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a7062:	ff b6 44 20 00 00    	push   DWORD PTR [esi+0x2044]
100a7068:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a706e:	6a 00                	push   0x0
100a7070:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a7076:	6a 00                	push   0x0
100a7078:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a707e:	83 c4 34             	add    esp,0x34
100a7081:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a7087:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100a708a:	33 cd                	xor    ecx,ebp
100a708c:	5e                   	pop    esi
100a708d:	e8 21 6b 09 00       	call   0x1013dbb3
100a7092:	8b e5                	mov    esp,ebp
100a7094:	5d                   	pop    ebp
100a7095:	c2 10 00             	ret    0x10
