
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011e150 <.text+0x11d150>:
1011e150:	56                   	push   esi
1011e151:	8b f1                	mov    esi,ecx
1011e153:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011e156:	8b 88 18 01 00 00    	mov    ecx,DWORD PTR [eax+0x118]
1011e15c:	84 c9                	test   cl,cl
1011e15e:	79 19                	jns    0x1011e179
1011e160:	81 e1 7f ff ff ff    	and    ecx,0xffffff7f
1011e166:	89 88 18 01 00 00    	mov    DWORD PTR [eax+0x118],ecx
1011e16c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011e16f:	83 88 18 01 00 00 02 	or     DWORD PTR [eax+0x118],0x2
1011e176:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1011e179:	83 b8 54 02 00 00 01 	cmp    DWORD PTR [eax+0x254],0x1
1011e180:	75 07                	jne    0x1011e189
1011e182:	c7 46 7c e0 c5 11 10 	mov    DWORD PTR [esi+0x7c],0x1011c5e0
1011e189:	8b 4e 14             	mov    ecx,DWORD PTR [esi+0x14]
1011e18c:	c7 86 80 00 00 00 b0 	mov    DWORD PTR [esi+0x80],0x10017ab0
1011e193:	7a 01 10 
1011e196:	85 c9                	test   ecx,ecx
1011e198:	74 13                	je     0x1011e1ad
1011e19a:	8b 01                	mov    eax,DWORD PTR [ecx]
1011e19c:	ff 50 40             	call   DWORD PTR [eax+0x40]
1011e19f:	83 e0 02             	and    eax,0x2
1011e1a2:	83 c8 08             	or     eax,0x8
1011e1a5:	89 86 dc 00 00 00    	mov    DWORD PTR [esi+0xdc],eax
1011e1ab:	5e                   	pop    esi
1011e1ac:	c3                   	ret
1011e1ad:	b8 02 00 00 00       	mov    eax,0x2
1011e1b2:	83 c8 08             	or     eax,0x8
1011e1b5:	89 86 dc 00 00 00    	mov    DWORD PTR [esi+0xdc],eax
1011e1bb:	5e                   	pop    esi
1011e1bc:	c3                   	ret
