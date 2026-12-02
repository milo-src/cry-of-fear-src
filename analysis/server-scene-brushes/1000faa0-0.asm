
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1000faa0 <.text+0xeaa0>:
1000faa0:	55                   	push   ebp
1000faa1:	8b ec                	mov    ebp,esp
1000faa3:	56                   	push   esi
1000faa4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1000faa7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1000faaa:	85 f6                	test   esi,esi
1000faac:	75 13                	jne    0x1000fac1
1000faae:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1000fab4:	85 c0                	test   eax,eax
1000fab6:	74 06                	je     0x1000fabe
1000fab8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1000fabe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1000fac1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1000fac7:	85 c9                	test   ecx,ecx
1000fac9:	74 07                	je     0x1000fad2
1000facb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1000face:	85 c0                	test   eax,eax
1000fad0:	75 27                	jne    0x1000faf9
1000fad2:	68 80 01 00 00       	push   0x180
1000fad7:	51                   	push   ecx
1000fad8:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1000fade:	83 c4 08             	add    esp,0x8
1000fae1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1000fae4:	85 c0                	test   eax,eax
1000fae6:	74 0c                	je     0x1000faf4
1000fae8:	c7 00 ec 41 1a 10    	mov    DWORD PTR [eax],0x101a41ec
1000faee:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1000faf1:	5e                   	pop    esi
1000faf2:	5d                   	pop    ebp
1000faf3:	c3                   	ret
1000faf4:	33 c0                	xor    eax,eax
1000faf6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1000faf9:	5e                   	pop    esi
1000fafa:	5d                   	pop    ebp
1000fafb:	c3                   	ret
