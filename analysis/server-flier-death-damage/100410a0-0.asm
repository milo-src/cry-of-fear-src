
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100410a0 <.text+0x400a0>:
100410a0:	56                   	push   esi
100410a1:	6a 03                	push   0x3
100410a3:	6a 00                	push   0x0
100410a5:	8b f1                	mov    esi,ecx
100410a7:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100410ad:	83 c4 08             	add    esp,0x8
100410b0:	83 f8 03             	cmp    eax,0x3
100410b3:	0f 87 cb 00 00 00    	ja     0x10041184
100410b9:	ff 24 85 88 11 04 10 	jmp    DWORD PTR [eax*4+0x10041188]
100410c0:	6a 0a                	push   0xa
100410c2:	6a 00                	push   0x0
100410c4:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100410ca:	83 c4 08             	add    esp,0x8
100410cd:	83 c0 5f             	add    eax,0x5f
100410d0:	50                   	push   eax
100410d1:	6a 00                	push   0x0
100410d3:	83 ec 08             	sub    esp,0x8
100410d6:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100410dd:	3f 
100410de:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100410e5:	68 40 e8 1a 10       	push   0x101ae840
100410ea:	e9 82 00 00 00       	jmp    0x10041171
100410ef:	6a 0a                	push   0xa
100410f1:	6a 00                	push   0x0
100410f3:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100410f9:	83 c4 08             	add    esp,0x8
100410fc:	83 c0 5f             	add    eax,0x5f
100410ff:	50                   	push   eax
10041100:	6a 00                	push   0x0
10041102:	83 ec 08             	sub    esp,0x8
10041105:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1004110c:	3f 
1004110d:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10041114:	68 5c e8 1a 10       	push   0x101ae85c
10041119:	eb 56                	jmp    0x10041171
1004111b:	6a 0a                	push   0xa
1004111d:	6a 00                	push   0x0
1004111f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10041125:	83 c4 08             	add    esp,0x8
10041128:	83 c0 5f             	add    eax,0x5f
1004112b:	50                   	push   eax
1004112c:	6a 00                	push   0x0
1004112e:	83 ec 08             	sub    esp,0x8
10041131:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10041138:	3f 
10041139:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10041140:	68 78 e8 1a 10       	push   0x101ae878
10041145:	eb 2a                	jmp    0x10041171
10041147:	6a 0a                	push   0xa
10041149:	6a 00                	push   0x0
1004114b:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10041151:	83 c4 08             	add    esp,0x8
10041154:	83 c0 5f             	add    eax,0x5f
10041157:	50                   	push   eax
10041158:	6a 00                	push   0x0
1004115a:	83 ec 08             	sub    esp,0x8
1004115d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10041164:	3f 
10041165:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1004116c:	68 94 e8 1a 10       	push   0x101ae894
10041171:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041174:	6a 03                	push   0x3
10041176:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1004117c:	e8 6f b8 0b 00       	call   0x100fc9f0
10041181:	83 c4 1c             	add    esp,0x1c
10041184:	5e                   	pop    esi
10041185:	c3                   	ret
