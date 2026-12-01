
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100747d0 <.text+0x737d0>:
100747d0:	56                   	push   esi
100747d1:	8b f1                	mov    esi,ecx
100747d3:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
100747d9:	83 f8 01             	cmp    eax,0x1
100747dc:	0f 84 af 00 00 00    	je     0x10074891
100747e2:	83 f8 02             	cmp    eax,0x2
100747e5:	0f 84 a6 00 00 00    	je     0x10074891
100747eb:	83 f8 04             	cmp    eax,0x4
100747ee:	0f 84 9d 00 00 00    	je     0x10074891
100747f4:	85 c0                	test   eax,eax
100747f6:	74 51                	je     0x10074849
100747f8:	83 f8 03             	cmp    eax,0x3
100747fb:	0f 85 8a 00 00 00    	jne    0x1007488b
10074801:	68 70 a9 1b 10       	push   0x101ba970
10074806:	e8 25 0c 00 00       	call   0x10075430
1007480b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007480e:	6a 64                	push   0x64
10074810:	6a 00                	push   0x0
10074812:	83 ec 08             	sub    esp,0x8
10074815:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007481c:	3f 
1007481d:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074824:	68 10 a9 1b 10       	push   0x101ba910
10074829:	6a 04                	push   0x4
1007482b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074831:	e8 ba 81 08 00       	call   0x100fc9f0
10074836:	83 c4 1c             	add    esp,0x1c
10074839:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
10074840:	00 00 00 
10074843:	5e                   	pop    esi
10074844:	e9 e7 f7 ff ff       	jmp    0x10074030
10074849:	68 30 a9 1b 10       	push   0x101ba930
1007484e:	e8 dd 0b 00 00       	call   0x10075430
10074853:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074856:	6a 64                	push   0x64
10074858:	6a 00                	push   0x0
1007485a:	83 ec 08             	sub    esp,0x8
1007485d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074864:	3f 
10074865:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007486c:	68 10 a9 1b 10       	push   0x101ba910
10074871:	6a 04                	push   0x4
10074873:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074879:	e8 72 81 08 00       	call   0x100fc9f0
1007487e:	c7 86 00 01 00 00 01 	mov    DWORD PTR [esi+0x100],0x1
10074885:	00 00 00 
10074888:	83 c4 1c             	add    esp,0x1c
1007488b:	5e                   	pop    esi
1007488c:	e9 9f f7 ff ff       	jmp    0x10074030
10074891:	5e                   	pop    esi
10074892:	c3                   	ret
