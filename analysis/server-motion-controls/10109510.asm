
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10109510 <.text+0x108510>:
10109510:	55                   	push   ebp
10109511:	8b ec                	mov    ebp,esp
10109513:	53                   	push   ebx
10109514:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
10109517:	56                   	push   esi
10109518:	57                   	push   edi
10109519:	8b f9                	mov    edi,ecx
1010951b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1010951e:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
10109525:	74 2c                	je     0x10109553
10109527:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1010952c:	8b 53 04             	mov    edx,DWORD PTR [ebx+0x4]
1010952f:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
10109535:	8b 82 d0 01 00 00    	mov    eax,DWORD PTR [edx+0x1d0]
1010953b:	03 c1                	add    eax,ecx
1010953d:	50                   	push   eax
1010953e:	8b 02                	mov    eax,DWORD PTR [edx]
10109540:	03 c1                	add    eax,ecx
10109542:	50                   	push   eax
10109543:	68 38 3c 1e 10       	push   0x101e3c38
10109548:	6a 01                	push   0x1
1010954a:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10109550:	83 c4 10             	add    esp,0x10
10109553:	6a 00                	push   0x0
10109555:	e8 96 e6 ff ff       	call   0x10107bf0
1010955a:	8b f0                	mov    esi,eax
1010955c:	83 c4 04             	add    esp,0x4
1010955f:	85 f6                	test   esi,esi
10109561:	74 6b                	je     0x101095ce
10109563:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10109566:	8d 8e ec 00 00 00    	lea    ecx,[esi+0xec]
1010956c:	e8 cf e1 f0 ff       	call   0x10017740
10109571:	53                   	push   ebx
10109572:	8d 8e f4 00 00 00    	lea    ecx,[esi+0xf4]
10109578:	e8 c3 e1 f0 ff       	call   0x10017740
1010957d:	8b 87 dc 00 00 00    	mov    eax,DWORD PTR [edi+0xdc]
10109583:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10109586:	89 86 dc 00 00 00    	mov    DWORD PTR [esi+0xdc],eax
1010958c:	8b 87 e0 00 00 00    	mov    eax,DWORD PTR [edi+0xe0]
10109592:	89 86 e0 00 00 00    	mov    DWORD PTR [esi+0xe0],eax
10109598:	8b 87 e4 00 00 00    	mov    eax,DWORD PTR [edi+0xe4]
1010959e:	89 86 e4 00 00 00    	mov    DWORD PTR [esi+0xe4],eax
101095a4:	8b 87 e8 00 00 00    	mov    eax,DWORD PTR [edi+0xe8]
101095aa:	89 86 e8 00 00 00    	mov    DWORD PTR [esi+0xe8],eax
101095b0:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
101095b3:	51                   	push   ecx
101095b4:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
101095bb:	8b 80 a4 01 00 00    	mov    eax,DWORD PTR [eax+0x1a4]
101095c1:	89 81 a4 01 00 00    	mov    DWORD PTR [ecx+0x1a4],eax
101095c7:	8b ce                	mov    ecx,esi
101095c9:	8b 06                	mov    eax,DWORD PTR [esi]
101095cb:	ff 50 08             	call   DWORD PTR [eax+0x8]
101095ce:	5f                   	pop    edi
101095cf:	5e                   	pop    esi
101095d0:	5b                   	pop    ebx
101095d1:	5d                   	pop    ebp
101095d2:	c2 08 00             	ret    0x8
