
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10071140 <.text+0x70140>:
10071140:	56                   	push   esi
10071141:	8b f1                	mov    esi,ecx
10071143:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1007114a:	00 00 00 
1007114d:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10071153:	85 c9                	test   ecx,ecx
10071155:	74 27                	je     0x1007117e
10071157:	8b 01                	mov    eax,DWORD PTR [ecx]
10071159:	ff 50 20             	call   DWORD PTR [eax+0x20]
1007115c:	85 c0                	test   eax,eax
1007115e:	74 1e                	je     0x1007117e
10071160:	6a 00                	push   0x0
10071162:	6a 00                	push   0x0
10071164:	68 48 9b 1a 10       	push   0x101a9b48
10071169:	6a 00                	push   0x0
1007116b:	68 94 9a 1b 10       	push   0x101b9a94
10071170:	68 64 9a 1b 10       	push   0x101b9a64
10071175:	8b ce                	mov    ecx,esi
10071177:	e8 24 b0 0a 00       	call   0x1011c1a0
1007117c:	5e                   	pop    esi
1007117d:	c3                   	ret
1007117e:	6a 00                	push   0x0
10071180:	6a 00                	push   0x0
10071182:	68 48 9b 1a 10       	push   0x101a9b48
10071187:	6a 00                	push   0x0
10071189:	68 f4 9a 1a 10       	push   0x101a9af4
1007118e:	68 64 9a 1b 10       	push   0x101b9a64
10071193:	8b ce                	mov    ecx,esi
10071195:	e8 06 b0 0a 00       	call   0x1011c1a0
1007119a:	5e                   	pop    esi
1007119b:	c3                   	ret
