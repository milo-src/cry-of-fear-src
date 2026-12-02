
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100aa9a0 <.text+0xa99a0>:
100aa9a0:	55                   	push   ebp
100aa9a1:	8b ec                	mov    ebp,esp
100aa9a3:	81 ec 94 00 00 00    	sub    esp,0x94
100aa9a9:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
100aa9ae:	33 c5                	xor    eax,ebp
100aa9b0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
100aa9b3:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
100aa9b6:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
100aa9b9:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
100aa9bc:	56                   	push   esi
100aa9bd:	50                   	push   eax
100aa9be:	51                   	push   ecx
100aa9bf:	52                   	push   edx
100aa9c0:	68 10 ac 1c 10       	push   0x101cac10
100aa9c5:	e8 86 cf f6 ff       	call   0x10017950
100aa9ca:	ff 75 14             	push   DWORD PTR [ebp+0x14]
100aa9cd:	8b f0                	mov    esi,eax
100aa9cf:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
100aa9d5:	68 20 ac 1c 10       	push   0x101cac20
100aa9da:	50                   	push   eax
100aa9db:	e8 80 47 f7 ff       	call   0x1001f160
100aa9e0:	83 c4 1c             	add    esp,0x1c
100aa9e3:	c7 85 70 ff ff ff dc 	mov    DWORD PTR [ebp-0x90],0x101cabdc
100aa9ea:	ab 1c 10 
100aa9ed:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
100aa9f3:	89 85 74 ff ff ff    	mov    DWORD PTR [ebp-0x8c],eax
100aa9f9:	8d 8d 6c ff ff ff    	lea    ecx,[ebp-0x94]
100aa9ff:	8b 06                	mov    eax,DWORD PTR [esi]
100aaa01:	51                   	push   ecx
100aaa02:	8b ce                	mov    ecx,esi
100aaa04:	ff 50 34             	call   DWORD PTR [eax+0x34]
100aaa07:	83 7d 18 00          	cmp    DWORD PTR [ebp+0x18],0x0
100aaa0b:	75 0a                	jne    0x100aaa17
100aaa0d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100aaa10:	83 88 a4 01 00 00 01 	or     DWORD PTR [eax+0x1a4],0x1
100aaa17:	8b 06                	mov    eax,DWORD PTR [esi]
100aaa19:	8b ce                	mov    ecx,esi
100aaa1b:	ff 50 2c             	call   DWORD PTR [eax+0x2c]
100aaa1e:	8b 06                	mov    eax,DWORD PTR [esi]
100aaa20:	51                   	push   ecx
100aaa21:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100aaa28:	8b ce                	mov    ecx,esi
100aaa2a:	6a 03                	push   0x3
100aaa2c:	6a 00                	push   0x0
100aaa2e:	6a 00                	push   0x0
100aaa30:	ff 90 e8 00 00 00    	call   DWORD PTR [eax+0xe8]
100aaa36:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100aaa39:	33 cd                	xor    ecx,ebp
100aaa3b:	5e                   	pop    esi
100aaa3c:	e8 72 31 09 00       	call   0x1013dbb3
100aaa41:	8b e5                	mov    esp,ebp
100aaa43:	5d                   	pop    ebp
100aaa44:	c3                   	ret
