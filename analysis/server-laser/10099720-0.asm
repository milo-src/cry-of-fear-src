
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10099720 <.text+0x98720>:
10099720:	56                   	push   esi
10099721:	68 a0 82 1b 10       	push   0x101b82a0
10099726:	8b f1                	mov    esi,ecx
10099728:	e8 63 d2 07 00       	call   0x10116990
1009972d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10099732:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
10099735:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009973b:	03 82 b8 00 00 00    	add    eax,DWORD PTR [edx+0xb8]
10099741:	50                   	push   eax
10099742:	e8 49 d2 07 00       	call   0x10116990
10099747:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009974a:	83 c4 08             	add    esp,0x8
1009974d:	89 81 b4 00 00 00    	mov    DWORD PTR [ecx+0xb4],eax
10099753:	8b 8e e4 00 00 00    	mov    ecx,DWORD PTR [esi+0xe4]
10099759:	85 c9                	test   ecx,ecx
1009975b:	74 2c                	je     0x10099789
1009975d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10099762:	8b 90 98 00 00 00    	mov    edx,DWORD PTR [eax+0x98]
10099768:	03 d1                	add    edx,ecx
1009976a:	8b ca                	mov    ecx,edx
1009976c:	8a 01                	mov    al,BYTE PTR [ecx]
1009976e:	84 c0                	test   al,al
10099770:	74 17                	je     0x10099789
10099772:	3c 2e                	cmp    al,0x2e
10099774:	74 0a                	je     0x10099780
10099776:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
10099779:	41                   	inc    ecx
1009977a:	84 c0                	test   al,al
1009977c:	75 f4                	jne    0x10099772
1009977e:	eb 09                	jmp    0x10099789
10099780:	52                   	push   edx
10099781:	e8 0a d2 07 00       	call   0x10116990
10099786:	83 c4 04             	add    esp,0x4
10099789:	8b 8e e8 00 00 00    	mov    ecx,DWORD PTR [esi+0xe8]
1009978f:	5e                   	pop    esi
10099790:	85 c9                	test   ecx,ecx
10099792:	74 30                	je     0x100997c4
10099794:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10099799:	8b 90 98 00 00 00    	mov    edx,DWORD PTR [eax+0x98]
1009979f:	03 d1                	add    edx,ecx
100997a1:	8b ca                	mov    ecx,edx
100997a3:	8a 01                	mov    al,BYTE PTR [ecx]
100997a5:	84 c0                	test   al,al
100997a7:	74 1b                	je     0x100997c4
100997a9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
100997b0:	3c 2e                	cmp    al,0x2e
100997b2:	74 09                	je     0x100997bd
100997b4:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
100997b7:	41                   	inc    ecx
100997b8:	84 c0                	test   al,al
100997ba:	75 f4                	jne    0x100997b0
100997bc:	c3                   	ret
100997bd:	52                   	push   edx
100997be:	e8 cd d1 07 00       	call   0x10116990
100997c3:	59                   	pop    ecx
100997c4:	c3                   	ret
