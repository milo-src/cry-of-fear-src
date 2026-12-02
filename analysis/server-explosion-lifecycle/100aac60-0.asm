
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100aac60 <.text+0xa9c60>:
100aac60:	56                   	push   esi
100aac61:	8b f1                	mov    esi,ecx
100aac63:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100aac66:	f6 80 a4 01 00 00 08 	test   BYTE PTR [eax+0x1a4],0x8
100aac6d:	0f 85 84 00 00 00    	jne    0x100aacf7
100aac73:	6a 00                	push   0x0
100aac75:	83 c0 08             	add    eax,0x8
100aac78:	50                   	push   eax
100aac79:	6a 17                	push   0x17
100aac7b:	6a 05                	push   0x5
100aac7d:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100aac83:	6a 05                	push   0x5
100aac85:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100aac8b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100aac8e:	83 c4 10             	add    esp,0x10
100aac91:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
100aac96:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100aac9b:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100aaca1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100aaca4:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
100aaca9:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100aacae:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100aacb4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100aacb7:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
100aacbc:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100aacc1:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
100aacc7:	0f bf 05 14 1f 23 10 	movsx  eax,WORD PTR ds:0x10231f14
100aacce:	50                   	push   eax
100aaccf:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100aacd5:	0f b6 86 6c 03 00 00 	movzx  eax,BYTE PTR [esi+0x36c]
100aacdc:	50                   	push   eax
100aacdd:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100aace3:	6a 0c                	push   0xc
100aace5:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100aaceb:	83 c4 10             	add    esp,0x10
100aacee:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100aacf4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100aacf7:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
100aacfe:	75 09                	jne    0x100aad09
100aad00:	56                   	push   esi
100aad01:	e8 fa eb 06 00       	call   0x10119900
100aad06:	83 c4 04             	add    esp,0x4
100aad09:	5e                   	pop    esi
100aad0a:	c3                   	ret
