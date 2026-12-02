
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005c770 <.text+0x5b770>:
1005c770:	55                   	push   ebp
1005c771:	8b ec                	mov    ebp,esp
1005c773:	56                   	push   esi
1005c774:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1005c777:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1005c77a:	85 f6                	test   esi,esi
1005c77c:	75 13                	jne    0x1005c791
1005c77e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1005c784:	85 c0                	test   eax,eax
1005c786:	74 06                	je     0x1005c78e
1005c788:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1005c78e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1005c791:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1005c797:	85 c9                	test   ecx,ecx
1005c799:	74 07                	je     0x1005c7a2
1005c79b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1005c79e:	85 c0                	test   eax,eax
1005c7a0:	75 27                	jne    0x1005c7c9
1005c7a2:	68 00 01 00 00       	push   0x100
1005c7a7:	51                   	push   ecx
1005c7a8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1005c7ae:	83 c4 08             	add    esp,0x8
1005c7b1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1005c7b4:	85 c0                	test   eax,eax
1005c7b6:	74 0c                	je     0x1005c7c4
1005c7b8:	c7 00 88 48 1b 10    	mov    DWORD PTR [eax],0x101b4888
1005c7be:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1005c7c1:	5e                   	pop    esi
1005c7c2:	5d                   	pop    ebp
1005c7c3:	c3                   	ret
1005c7c4:	33 c0                	xor    eax,eax
1005c7c6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1005c7c9:	5e                   	pop    esi
1005c7ca:	5d                   	pop    ebp
1005c7cb:	c3                   	ret
