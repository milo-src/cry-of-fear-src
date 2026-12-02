
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005c7d0 <.text+0x5b7d0>:
1005c7d0:	55                   	push   ebp
1005c7d1:	8b ec                	mov    ebp,esp
1005c7d3:	56                   	push   esi
1005c7d4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1005c7d7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1005c7da:	85 f6                	test   esi,esi
1005c7dc:	75 13                	jne    0x1005c7f1
1005c7de:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1005c7e4:	85 c0                	test   eax,eax
1005c7e6:	74 06                	je     0x1005c7ee
1005c7e8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1005c7ee:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1005c7f1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1005c7f7:	85 c9                	test   ecx,ecx
1005c7f9:	74 07                	je     0x1005c802
1005c7fb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1005c7fe:	85 c0                	test   eax,eax
1005c800:	75 27                	jne    0x1005c829
1005c802:	68 dc 00 00 00       	push   0xdc
1005c807:	51                   	push   ecx
1005c808:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1005c80e:	83 c4 08             	add    esp,0x8
1005c811:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1005c814:	85 c0                	test   eax,eax
1005c816:	74 0c                	je     0x1005c824
1005c818:	c7 00 ac 49 1b 10    	mov    DWORD PTR [eax],0x101b49ac
1005c81e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1005c821:	5e                   	pop    esi
1005c822:	5d                   	pop    ebp
1005c823:	c3                   	ret
1005c824:	33 c0                	xor    eax,eax
1005c826:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1005c829:	5e                   	pop    esi
1005c82a:	5d                   	pop    ebp
1005c82b:	c3                   	ret
