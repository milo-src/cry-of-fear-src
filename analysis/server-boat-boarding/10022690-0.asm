
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10022690 <.text+0x21690>:
10022690:	55                   	push   ebp
10022691:	8b ec                	mov    ebp,esp
10022693:	83 ec 0c             	sub    esp,0xc
10022696:	56                   	push   esi
10022697:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1002269a:	57                   	push   edi
1002269b:	8b f9                	mov    edi,ecx
1002269d:	85 f6                	test   esi,esi
1002269f:	0f 84 a3 00 00 00    	je     0x10022748
100226a5:	8b 06                	mov    eax,DWORD PTR [esi]
100226a7:	8b ce                	mov    ecx,esi
100226a9:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100226af:	85 c0                	test   eax,eax
100226b1:	0f 84 91 00 00 00    	je     0x10022748
100226b7:	83 bf 18 01 00 00 00 	cmp    DWORD PTR [edi+0x118],0x0
100226be:	0f 85 84 00 00 00    	jne    0x10022748
100226c4:	c7 87 10 01 00 00 00 	mov    DWORD PTR [edi+0x110],0x0
100226cb:	00 00 00 
100226ce:	c7 87 14 01 00 00 00 	mov    DWORD PTR [edi+0x114],0x0
100226d5:	00 00 00 
100226d8:	ff 76 04             	push   DWORD PTR [esi+0x4]
100226db:	e8 00 ff fe ff       	call   0x100125e0
100226e0:	83 c4 04             	add    esp,0x4
100226e3:	89 87 18 01 00 00    	mov    DWORD PTR [edi+0x118],eax
100226e9:	8b c8                	mov    ecx,eax
100226eb:	6a 00                	push   0x0
100226ed:	e8 fe c8 0b 00       	call   0x100deff0
100226f2:	8b 07                	mov    eax,DWORD PTR [edi]
100226f4:	51                   	push   ecx
100226f5:	8b cf                	mov    ecx,edi
100226f7:	c7 47 78 80 29 02 10 	mov    DWORD PTR [edi+0x78],0x10022980
100226fe:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10022705:	ff 50 08             	call   DWORD PTR [eax+0x8]
10022708:	6a 05                	push   0x5
1002270a:	68 ff 00 00 00       	push   0xff
1002270f:	83 ec 08             	sub    esp,0x8
10022712:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
10022719:	8d 45 f4             	lea    eax,[ebp-0xc]
1002271c:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
10022723:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
1002272a:	c7 44 24 04 00 00 a0 	mov    DWORD PTR [esp+0x4],0x40a00000
10022731:	40 
10022732:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10022739:	50                   	push   eax
1002273a:	ff b7 18 01 00 00    	push   DWORD PTR [edi+0x118]
10022740:	e8 bb 74 0f 00       	call   0x10119c00
10022745:	83 c4 18             	add    esp,0x18
10022748:	5f                   	pop    edi
10022749:	5e                   	pop    esi
1002274a:	8b e5                	mov    esp,ebp
1002274c:	5d                   	pop    ebp
1002274d:	c2 10 00             	ret    0x10
