
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100231b0 <.text+0x221b0>:
100231b0:	55                   	push   ebp
100231b1:	8b ec                	mov    ebp,esp
100231b3:	83 ec 18             	sub    esp,0x18
100231b6:	56                   	push   esi
100231b7:	8b f1                	mov    esi,ecx
100231b9:	8b 06                	mov    eax,DWORD PTR [esi]
100231bb:	ff 50 30             	call   DWORD PTR [eax+0x30]
100231be:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100231c1:	68 c0 a6 1a 10       	push   0x101aa6c0
100231c6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100231cc:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100231d2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100231d5:	83 c0 08             	add    eax,0x8
100231d8:	50                   	push   eax
100231d9:	56                   	push   esi
100231da:	e8 01 6e 0f 00       	call   0x10119fe0
100231df:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100231e2:	c7 45 f4 00 00 c8 41 	mov    DWORD PTR [ebp-0xc],0x41c80000
100231e9:	c7 45 f8 00 00 c8 41 	mov    DWORD PTR [ebp-0x8],0x41c80000
100231f0:	c7 45 fc 00 00 60 42 	mov    DWORD PTR [ebp-0x4],0x42600000
100231f7:	c7 80 08 01 00 00 05 	mov    DWORD PTR [eax+0x108],0x5
100231fe:	00 00 00 
10023201:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023204:	c7 45 e8 00 00 c8 c1 	mov    DWORD PTR [ebp-0x18],0xc1c80000
1002320b:	c7 45 ec 00 00 c8 c1 	mov    DWORD PTR [ebp-0x14],0xc1c80000
10023212:	c7 45 f0 00 00 00 c1 	mov    DWORD PTR [ebp-0x10],0xc1000000
10023219:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
10023220:	00 00 00 
10023223:	8d 45 f4             	lea    eax,[ebp-0xc]
10023226:	50                   	push   eax
10023227:	8d 45 e8             	lea    eax,[ebp-0x18]
1002322a:	50                   	push   eax
1002322b:	ff 76 04             	push   DWORD PTR [esi+0x4]
1002322e:	e8 fd 6d 0f 00       	call   0x1011a030
10023233:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023236:	83 c4 1c             	add    esp,0x1c
10023239:	8b ce                	mov    ecx,esi
1002323b:	c7 80 20 01 00 00 00 	mov    DWORD PTR [eax+0x120],0x3fc00000
10023242:	00 c0 3f 
10023245:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10023248:	68 10 a6 1a 10       	push   0x101aa610
1002324d:	c7 80 1c 01 00 00 cd 	mov    DWORD PTR [eax+0x11c],0x3f4ccccd
10023254:	cc 4c 3f 
10023257:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002325a:	c7 80 14 01 00 00 01 	mov    DWORD PTR [eax+0x114],0x1
10023261:	00 00 00 
10023264:	e8 c7 fe ff ff       	call   0x10023130
10023269:	8b 06                	mov    eax,DWORD PTR [esi]
1002326b:	51                   	push   ecx
1002326c:	8b ce                	mov    ecx,esi
1002326e:	c7 86 80 00 00 00 90 	mov    DWORD PTR [esi+0x80],0x10022690
10023275:	26 02 10 
10023278:	c7 46 78 40 1c 02 10 	mov    DWORD PTR [esi+0x78],0x10021c40
1002327f:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10023286:	ff 50 08             	call   DWORD PTR [eax+0x8]
10023289:	5e                   	pop    esi
1002328a:	8b e5                	mov    esp,ebp
1002328c:	5d                   	pop    ebp
1002328d:	c3                   	ret
