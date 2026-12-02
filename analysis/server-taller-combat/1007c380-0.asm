
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007c380 <.text+0x7b380>:
1007c380:	55                   	push   ebp
1007c381:	8b ec                	mov    ebp,esp
1007c383:	56                   	push   esi
1007c384:	8b f1                	mov    esi,ecx
1007c386:	8b 06                	mov    eax,DWORD PTR [esi]
1007c388:	ff 90 bc 00 00 00    	call   DWORD PTR [eax+0xbc]
1007c38e:	85 c0                	test   eax,eax
1007c390:	74 13                	je     0x1007c3a5
1007c392:	80 be fc 01 00 00 00 	cmp    BYTE PTR [esi+0x1fc],0x0
1007c399:	75 0a                	jne    0x1007c3a5
1007c39b:	8b 06                	mov    eax,DWORD PTR [esi]
1007c39d:	8b ce                	mov    ecx,esi
1007c39f:	ff 90 38 02 00 00    	call   DWORD PTR [eax+0x238]
1007c3a5:	ff 75 14             	push   DWORD PTR [ebp+0x14]
1007c3a8:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1007c3ad:	51                   	push   ecx
1007c3ae:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1007c3b3:	8b ce                	mov    ecx,esi
1007c3b5:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1007c3b8:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1007c3bb:	e8 90 f8 00 00       	call   0x1008bc50
1007c3c0:	5e                   	pop    esi
1007c3c1:	5d                   	pop    ebp
1007c3c2:	c2 10 00             	ret    0x10
