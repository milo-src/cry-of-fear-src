
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c3010 <.text+0xc2010>:
100c3010:	56                   	push   esi
100c3011:	8b f1                	mov    esi,ecx
100c3013:	57                   	push   edi
100c3014:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100c3017:	8b b8 0c 02 00 00    	mov    edi,DWORD PTR [eax+0x20c]
100c301d:	8b 06                	mov    eax,DWORD PTR [esi]
100c301f:	ff 90 48 02 00 00    	call   DWORD PTR [eax+0x248]
100c3025:	50                   	push   eax
100c3026:	8b 06                	mov    eax,DWORD PTR [esi]
100c3028:	6a 00                	push   0x0
100c302a:	51                   	push   ecx
100c302b:	8b ce                	mov    ecx,esi
100c302d:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100c3034:	8b 80 4c 02 00 00    	mov    eax,DWORD PTR [eax+0x24c]
100c303a:	ff d0                	call   eax
100c303c:	51                   	push   ecx
100c303d:	d9 1c 24             	fstp   DWORD PTR [esp]
100c3040:	6a 02                	push   0x2
100c3042:	6a 00                	push   0x0
100c3044:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100c304a:	83 c4 08             	add    esp,0x8
100c304d:	8b 04 85 5c 77 21 10 	mov    eax,DWORD PTR [eax*4+0x1021775c]
100c3054:	50                   	push   eax
100c3055:	6a 02                	push   0x2
100c3057:	57                   	push   edi
100c3058:	e8 93 99 03 00       	call   0x100fc9f0
100c305d:	83 c4 1c             	add    esp,0x1c
100c3060:	5f                   	pop    edi
100c3061:	5e                   	pop    esi
100c3062:	c3                   	ret
