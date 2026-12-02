
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a7120 <.text+0xa6120>:
100a7120:	68 30 21 1a 10       	push   0x101a2130
100a7125:	6a 00                	push   0x0
100a7127:	e8 34 13 07 00       	call   0x10118460
100a712c:	83 c4 08             	add    esp,0x8
100a712f:	85 c0                	test   eax,eax
100a7131:	74 65                	je     0x100a7198
100a7133:	56                   	push   esi
100a7134:	ff 70 04             	push   DWORD PTR [eax+0x4]
100a7137:	e8 a4 b4 f6 ff       	call   0x100125e0
100a713c:	8b f0                	mov    esi,eax
100a713e:	83 c4 04             	add    esp,0x4
100a7141:	85 f6                	test   esi,esi
100a7143:	74 52                	je     0x100a7197
100a7145:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
100a7148:	c7 86 44 20 00 00 02 	mov    DWORD PTR [esi+0x2044],0x2
100a714f:	00 00 00 
100a7152:	c7 86 40 20 00 00 7f 	mov    DWORD PTR [esi+0x2040],0x147f
100a7159:	14 00 00 
100a715c:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100a7162:	6a 00                	push   0x0
100a7164:	ff 35 8c 65 22 10    	push   DWORD PTR ds:0x1022658c
100a716a:	6a 01                	push   0x1
100a716c:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a7172:	ff b6 44 20 00 00    	push   DWORD PTR [esi+0x2044]
100a7178:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a717e:	6a 00                	push   0x0
100a7180:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a7186:	6a 00                	push   0x0
100a7188:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a718e:	83 c4 1c             	add    esp,0x1c
100a7191:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a7197:	5e                   	pop    esi
100a7198:	c2 10 00             	ret    0x10
