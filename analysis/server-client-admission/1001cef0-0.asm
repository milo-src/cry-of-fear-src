
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001cef0 <.text+0x1bef0>:
1001cef0:	55                   	push   ebp
1001cef1:	8b ec                	mov    ebp,esp
1001cef3:	56                   	push   esi
1001cef4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1001cef7:	83 ee 80             	sub    esi,0xffffff80
1001cefa:	8b 86 0c 02 00 00    	mov    eax,DWORD PTR [esi+0x20c]
1001cf00:	85 c0                	test   eax,eax
1001cf02:	75 12                	jne    0x1001cf16
1001cf04:	50                   	push   eax
1001cf05:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1001cf0b:	83 c4 04             	add    esp,0x4
1001cf0e:	85 c0                	test   eax,eax
1001cf10:	75 04                	jne    0x1001cf16
1001cf12:	33 c9                	xor    ecx,ecx
1001cf14:	eb 03                	jmp    0x1001cf19
1001cf16:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1001cf19:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001cf1e:	f3 0f 10 81 e8 22 00 	movss  xmm0,DWORD PTR [ecx+0x22e8]
1001cf25:	00 
1001cf26:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1001cf2a:	0f 2f c1             	comiss xmm0,xmm1
1001cf2d:	77 22                	ja     0x1001cf51
1001cf2f:	f3 0f 58 0d 90 13 1a 	addss  xmm1,DWORD PTR ds:0x101a1390
1001cf36:	10 
1001cf37:	6a 01                	push   0x1
1001cf39:	56                   	push   esi
1001cf3a:	f3 0f 11 89 e8 22 00 	movss  DWORD PTR [ecx+0x22e8],xmm1
1001cf41:	00 
1001cf42:	c7 86 64 01 00 00 00 	mov    DWORD PTR [esi+0x164],0x0
1001cf49:	00 00 00 
1001cf4c:	8b 01                	mov    eax,DWORD PTR [ecx]
1001cf4e:	ff 50 6c             	call   DWORD PTR [eax+0x6c]
1001cf51:	5e                   	pop    esi
1001cf52:	5d                   	pop    ebp
1001cf53:	c3                   	ret
