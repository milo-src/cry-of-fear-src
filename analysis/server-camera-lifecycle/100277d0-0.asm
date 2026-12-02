
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100277d0 <.text+0x267d0>:
100277d0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100277d5:	ba 54 b8 1a 10       	mov    edx,0x101ab854
100277da:	56                   	push   esi
100277db:	8b f1                	mov    esi,ecx
100277dd:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
100277e3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100277e6:	89 10                	mov    DWORD PTR [eax],edx
100277e8:	8b 06                	mov    eax,DWORD PTR [esi]
100277ea:	ff 50 30             	call   DWORD PTR [eax+0x30]
100277ed:	8b 8e 70 01 00 00    	mov    ecx,DWORD PTR [esi+0x170]
100277f3:	c7 86 68 01 00 00 05 	mov    DWORD PTR [esi+0x168],0x5
100277fa:	00 00 00 
100277fd:	85 c9                	test   ecx,ecx
100277ff:	74 10                	je     0x10027811
10027801:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10027806:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1002780c:	03 c1                	add    eax,ecx
1002780e:	50                   	push   eax
1002780f:	eb 05                	jmp    0x10027816
10027811:	68 64 b8 1a 10       	push   0x101ab864
10027816:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10027819:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002781f:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10027825:	83 c4 08             	add    esp,0x8
10027828:	c7 86 e4 01 00 00 ff 	mov    DWORD PTR [esi+0x1e4],0xffffffff
1002782f:	ff ff ff 
10027832:	8b ce                	mov    ecx,esi
10027834:	e8 17 59 0f 00       	call   0x1011d150
10027839:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
10027840:	c7 86 58 01 00 00 0b 	mov    DWORD PTR [esi+0x158],0xb
10027847:	00 00 00 
1002784a:	c7 86 5c 01 00 00 9a 	mov    DWORD PTR [esi+0x15c],0x29a
10027851:	02 00 00 
10027854:	75 22                	jne    0x10027878
10027856:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
1002785d:	00 00 00 
10027860:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10027865:	b9 88 b8 1a 10       	mov    ecx,0x101ab888
1002786a:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
10027870:	89 8e 10 01 00 00    	mov    DWORD PTR [esi+0x110],ecx
10027876:	74 e8                	je     0x10027860
10027878:	8b 86 74 01 00 00    	mov    eax,DWORD PTR [esi+0x174]
1002787e:	85 c0                	test   eax,eax
10027880:	74 06                	je     0x10027888
10027882:	89 86 10 01 00 00    	mov    DWORD PTR [esi+0x110],eax
10027888:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002788b:	b9 64 b8 1a 10       	mov    ecx,0x101ab864
10027890:	c7 80 60 01 00 00 63 	mov    DWORD PTR [eax+0x160],0x63
10027897:	00 00 00 
1002789a:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002789f:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
100278a5:	89 8e 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],ecx
100278ab:	5e                   	pop    esi
100278ac:	c3                   	ret
