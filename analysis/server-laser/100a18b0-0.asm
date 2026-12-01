
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a18b0 <.text+0xa08b0>:
100a18b0:	56                   	push   esi
100a18b1:	8b f1                	mov    esi,ecx
100a18b3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100a18b6:	81 88 18 01 00 00 80 	or     DWORD PTR [eax+0x118],0x80
100a18bd:	00 00 00 
100a18c0:	e8 0b 62 f7 ff       	call   0x10017ad0
100a18c5:	8b 8e dc 00 00 00    	mov    ecx,DWORD PTR [esi+0xdc]
100a18cb:	85 c9                	test   ecx,ecx
100a18cd:	74 3e                	je     0x100a190d
100a18cf:	e8 8c 00 00 00       	call   0x100a1960
100a18d4:	f3 0f 10 05 34 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f34
100a18db:	10 
100a18dc:	83 ec 0c             	sub    esp,0xc
100a18df:	8b c4                	mov    eax,esp
100a18e1:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100a18e5:	f3 0f 10 05 38 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f38
100a18ec:	10 
100a18ed:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100a18f2:	f3 0f 10 05 3c 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f3c
100a18f9:	10 
100a18fa:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100a18ff:	ff b6 dc 00 00 00    	push   DWORD PTR [esi+0xdc]
100a1905:	e8 c6 35 02 00       	call   0x100c4ed0
100a190a:	83 c4 10             	add    esp,0x10
100a190d:	8b 8e e0 00 00 00    	mov    ecx,DWORD PTR [esi+0xe0]
100a1913:	85 c9                	test   ecx,ecx
100a1915:	74 3e                	je     0x100a1955
100a1917:	e8 44 00 00 00       	call   0x100a1960
100a191c:	f3 0f 10 05 34 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f34
100a1923:	10 
100a1924:	83 ec 0c             	sub    esp,0xc
100a1927:	8b c4                	mov    eax,esp
100a1929:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100a192d:	f3 0f 10 05 38 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f38
100a1934:	10 
100a1935:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100a193a:	f3 0f 10 05 3c 2f 22 	movss  xmm0,DWORD PTR ds:0x10222f3c
100a1941:	10 
100a1942:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100a1947:	ff b6 e0 00 00 00    	push   DWORD PTR [esi+0xe0]
100a194d:	e8 7e 35 02 00       	call   0x100c4ed0
100a1952:	83 c4 10             	add    esp,0x10
100a1955:	5e                   	pop    esi
100a1956:	c3                   	ret
