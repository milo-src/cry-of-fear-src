
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100aa940 <.text+0xa9940>:
100aa940:	55                   	push   ebp
100aa941:	8b ec                	mov    ebp,esp
100aa943:	56                   	push   esi
100aa944:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100aa947:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100aa94a:	85 f6                	test   esi,esi
100aa94c:	75 13                	jne    0x100aa961
100aa94e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100aa954:	85 c0                	test   eax,eax
100aa956:	74 06                	je     0x100aa95e
100aa958:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100aa95e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100aa961:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100aa967:	85 c9                	test   ecx,ecx
100aa969:	74 07                	je     0x100aa972
100aa96b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100aa96e:	85 c0                	test   eax,eax
100aa970:	75 27                	jne    0x100aa999
100aa972:	68 dc 00 00 00       	push   0xdc
100aa977:	51                   	push   ecx
100aa978:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100aa97e:	83 c4 08             	add    esp,0x8
100aa981:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100aa984:	85 c0                	test   eax,eax
100aa986:	74 0c                	je     0x100aa994
100aa988:	c7 00 54 a8 1c 10    	mov    DWORD PTR [eax],0x101ca854
100aa98e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100aa991:	5e                   	pop    esi
100aa992:	5d                   	pop    ebp
100aa993:	c3                   	ret
100aa994:	33 c0                	xor    eax,eax
100aa996:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100aa999:	5e                   	pop    esi
100aa99a:	5d                   	pop    ebp
100aa99b:	c3                   	ret
