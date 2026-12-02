
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006ca60 <.text+0x6ba60>:
1006ca60:	55                   	push   ebp
1006ca61:	8b ec                	mov    ebp,esp
1006ca63:	56                   	push   esi
1006ca64:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1006ca67:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1006ca6a:	85 f6                	test   esi,esi
1006ca6c:	75 13                	jne    0x1006ca81
1006ca6e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1006ca74:	85 c0                	test   eax,eax
1006ca76:	74 06                	je     0x1006ca7e
1006ca78:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1006ca7e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1006ca81:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1006ca87:	85 c9                	test   ecx,ecx
1006ca89:	74 07                	je     0x1006ca92
1006ca8b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1006ca8e:	85 c0                	test   eax,eax
1006ca90:	75 27                	jne    0x1006cab9
1006ca92:	68 e0 00 00 00       	push   0xe0
1006ca97:	51                   	push   ecx
1006ca98:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1006ca9e:	83 c4 08             	add    esp,0x8
1006caa1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1006caa4:	85 c0                	test   eax,eax
1006caa6:	74 0c                	je     0x1006cab4
1006caa8:	c7 00 ac 92 1b 10    	mov    DWORD PTR [eax],0x101b92ac
1006caae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1006cab1:	5e                   	pop    esi
1006cab2:	5d                   	pop    ebp
1006cab3:	c3                   	ret
1006cab4:	33 c0                	xor    eax,eax
1006cab6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1006cab9:	5e                   	pop    esi
1006caba:	5d                   	pop    ebp
1006cabb:	c3                   	ret
