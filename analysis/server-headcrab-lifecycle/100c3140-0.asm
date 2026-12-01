
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c3140 <.text+0xc2140>:
100c3140:	56                   	push   esi
100c3141:	8b f1                	mov    esi,ecx
100c3143:	57                   	push   edi
100c3144:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100c3147:	8b b8 0c 02 00 00    	mov    edi,DWORD PTR [eax+0x20c]
100c314d:	8b 06                	mov    eax,DWORD PTR [esi]
100c314f:	ff 90 48 02 00 00    	call   DWORD PTR [eax+0x248]
100c3155:	50                   	push   eax
100c3156:	8b 06                	mov    eax,DWORD PTR [esi]
100c3158:	6a 00                	push   0x0
100c315a:	51                   	push   ecx
100c315b:	8b ce                	mov    ecx,esi
100c315d:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100c3164:	8b 80 4c 02 00 00    	mov    eax,DWORD PTR [eax+0x24c]
100c316a:	ff d0                	call   eax
100c316c:	51                   	push   ecx
100c316d:	d9 1c 24             	fstp   DWORD PTR [esp]
100c3170:	6a 02                	push   0x2
100c3172:	6a 00                	push   0x0
100c3174:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100c317a:	83 c4 08             	add    esp,0x8
100c317d:	8b 04 85 6c 77 21 10 	mov    eax,DWORD PTR [eax*4+0x1021776c]
100c3184:	50                   	push   eax
100c3185:	6a 02                	push   0x2
100c3187:	57                   	push   edi
100c3188:	e8 63 98 03 00       	call   0x100fc9f0
100c318d:	83 c4 1c             	add    esp,0x1c
100c3190:	5f                   	pop    edi
100c3191:	5e                   	pop    esi
100c3192:	c3                   	ret
