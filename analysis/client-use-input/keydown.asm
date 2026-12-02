
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1007a780 <.text+0x79780>:
1007a780:	55                   	push   ebp
1007a781:	8b ec                	mov    ebp,esp
1007a783:	56                   	push   esi
1007a784:	6a 01                	push   0x1
1007a786:	ff 15 a4 26 1b 10    	call   DWORD PTR ds:0x101b26a4
1007a78c:	8b f0                	mov    esi,eax
1007a78e:	83 c4 04             	add    esp,0x4
1007a791:	80 3e 00             	cmp    BYTE PTR [esi],0x0
1007a794:	74 0d                	je     0x1007a7a3
1007a796:	56                   	push   esi
1007a797:	e8 00 f3 07 00       	call   0x100f9a9c
1007a79c:	83 c4 04             	add    esp,0x4
1007a79f:	8b c8                	mov    ecx,eax
1007a7a1:	eb 03                	jmp    0x1007a7a6
1007a7a3:	83 c9 ff             	or     ecx,0xffffffff
1007a7a6:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1007a7a9:	8b 10                	mov    edx,DWORD PTR [eax]
1007a7ab:	3b ca                	cmp    ecx,edx
1007a7ad:	74 3b                	je     0x1007a7ea
1007a7af:	57                   	push   edi
1007a7b0:	8b 78 04             	mov    edi,DWORD PTR [eax+0x4]
1007a7b3:	3b cf                	cmp    ecx,edi
1007a7b5:	74 32                	je     0x1007a7e9
1007a7b7:	85 d2                	test   edx,edx
1007a7b9:	75 04                	jne    0x1007a7bf
1007a7bb:	89 08                	mov    DWORD PTR [eax],ecx
1007a7bd:	eb 07                	jmp    0x1007a7c6
1007a7bf:	85 ff                	test   edi,edi
1007a7c1:	75 15                	jne    0x1007a7d8
1007a7c3:	89 48 04             	mov    DWORD PTR [eax+0x4],ecx
1007a7c6:	8b 48 08             	mov    ecx,DWORD PTR [eax+0x8]
1007a7c9:	f6 c1 01             	test   cl,0x1
1007a7cc:	75 1b                	jne    0x1007a7e9
1007a7ce:	83 c9 03             	or     ecx,0x3
1007a7d1:	5f                   	pop    edi
1007a7d2:	89 48 08             	mov    DWORD PTR [eax+0x8],ecx
1007a7d5:	5e                   	pop    esi
1007a7d6:	5d                   	pop    ebp
1007a7d7:	c3                   	ret
1007a7d8:	56                   	push   esi
1007a7d9:	57                   	push   edi
1007a7da:	52                   	push   edx
1007a7db:	68 5c f7 14 10       	push   0x1014f75c
1007a7e0:	ff 15 ac 26 1b 10    	call   DWORD PTR ds:0x101b26ac
1007a7e6:	83 c4 10             	add    esp,0x10
1007a7e9:	5f                   	pop    edi
1007a7ea:	5e                   	pop    esi
1007a7eb:	5d                   	pop    ebp
1007a7ec:	c3                   	ret
