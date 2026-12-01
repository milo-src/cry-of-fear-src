
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10042340 <.text+0x41340>:
10042340:	55                   	push   ebp
10042341:	8b ec                	mov    ebp,esp
10042343:	56                   	push   esi
10042344:	8b f1                	mov    esi,ecx
10042346:	8b 06                	mov    eax,DWORD PTR [esi]
10042348:	ff 90 bc 00 00 00    	call   DWORD PTR [eax+0xbc]
1004234e:	85 c0                	test   eax,eax
10042350:	74 13                	je     0x10042365
10042352:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
10042359:	75 0a                	jne    0x10042365
1004235b:	8b 06                	mov    eax,DWORD PTR [esi]
1004235d:	8b ce                	mov    ecx,esi
1004235f:	ff 90 38 02 00 00    	call   DWORD PTR [eax+0x238]
10042365:	ff 75 14             	push   DWORD PTR [ebp+0x14]
10042368:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1004236d:	51                   	push   ecx
1004236e:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
10042373:	8b ce                	mov    ecx,esi
10042375:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10042378:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1004237b:	e8 d0 98 04 00       	call   0x1008bc50
10042380:	5e                   	pop    esi
10042381:	5d                   	pop    ebp
10042382:	c2 10 00             	ret    0x10
