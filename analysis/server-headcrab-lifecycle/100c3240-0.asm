
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100c3240 <.text+0xc2240>:
100c3240:	55                   	push   ebp
100c3241:	8b ec                	mov    ebp,esp
100c3243:	83 ec 08             	sub    esp,0x8
100c3246:	56                   	push   esi
100c3247:	8b f1                	mov    esi,ecx
100c3249:	83 be 24 02 00 00 02 	cmp    DWORD PTR [esi+0x224],0x2
100c3250:	75 37                	jne    0x100c3289
100c3252:	83 ec 08             	sub    esp,0x8
100c3255:	c7 44 24 04 00 00 a0 	mov    DWORD PTR [esp+0x4],0x40a00000
100c325c:	40 
100c325d:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100c3264:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100c326a:	f2 0f 10 05 f8 1d 1a 	movsd  xmm0,QWORD PTR ds:0x101a1df8
100c3271:	10 
100c3272:	83 c4 08             	add    esp,0x8
100c3275:	dd 5d f8             	fstp   QWORD PTR [ebp-0x8]
100c3278:	66 0f 2f 45 f8       	comisd xmm0,QWORD PTR [ebp-0x8]
100c327d:	76 0a                	jbe    0x100c3289
100c327f:	8b 06                	mov    eax,DWORD PTR [esi]
100c3281:	8b ce                	mov    ecx,esi
100c3283:	ff 90 34 02 00 00    	call   DWORD PTR [eax+0x234]
100c3289:	5e                   	pop    esi
100c328a:	8b e5                	mov    esp,ebp
100c328c:	5d                   	pop    ebp
100c328d:	c3                   	ret
