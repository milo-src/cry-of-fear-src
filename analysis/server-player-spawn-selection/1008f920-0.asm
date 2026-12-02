
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008f920 <.text+0x8e920>:
1008f920:	55                   	push   ebp
1008f921:	8b ec                	mov    ebp,esp
1008f923:	56                   	push   esi
1008f924:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008f927:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008f92a:	85 f6                	test   esi,esi
1008f92c:	75 13                	jne    0x1008f941
1008f92e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1008f934:	85 c0                	test   eax,eax
1008f936:	74 06                	je     0x1008f93e
1008f938:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1008f93e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008f941:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1008f947:	85 c9                	test   ecx,ecx
1008f949:	74 07                	je     0x1008f952
1008f94b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1008f94e:	85 c0                	test   eax,eax
1008f950:	75 27                	jne    0x1008f979
1008f952:	68 dc 00 00 00       	push   0xdc
1008f957:	51                   	push   ecx
1008f958:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1008f95e:	83 c4 08             	add    esp,0x8
1008f961:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1008f964:	85 c0                	test   eax,eax
1008f966:	74 0c                	je     0x1008f974
1008f968:	c7 00 28 9d 1c 10    	mov    DWORD PTR [eax],0x101c9d28
1008f96e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008f971:	5e                   	pop    esi
1008f972:	5d                   	pop    ebp
1008f973:	c3                   	ret
1008f974:	33 c0                	xor    eax,eax
1008f976:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008f979:	5e                   	pop    esi
1008f97a:	5d                   	pop    ebp
1008f97b:	c3                   	ret
