
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10099010 <.text+0x98010>:
10099010:	56                   	push   esi
10099011:	8b f1                	mov    esi,ecx
10099013:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10099016:	8b 88 9c 01 00 00    	mov    ecx,DWORD PTR [eax+0x19c]
1009901c:	85 c9                	test   ecx,ecx
1009901e:	74 15                	je     0x10099035
10099020:	51                   	push   ecx
10099021:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10099027:	83 c4 04             	add    esp,0x4
1009902a:	8b ce                	mov    ecx,esi
1009902c:	50                   	push   eax
1009902d:	e8 8e 2f 00 00       	call   0x1009bfc0
10099032:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10099035:	8b 80 98 01 00 00    	mov    eax,DWORD PTR [eax+0x198]
1009903b:	85 c0                	test   eax,eax
1009903d:	74 12                	je     0x10099051
1009903f:	50                   	push   eax
10099040:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
10099046:	83 c4 04             	add    esp,0x4
10099049:	8b ce                	mov    ecx,esi
1009904b:	50                   	push   eax
1009904c:	e8 2f 2e 00 00       	call   0x1009be80
10099051:	5e                   	pop    esi
10099052:	c3                   	ret
