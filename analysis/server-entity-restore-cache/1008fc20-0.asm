
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1008fc20 <.text+0x8ec20>:
1008fc20:	55                   	push   ebp
1008fc21:	8b ec                	mov    ebp,esp
1008fc23:	56                   	push   esi
1008fc24:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1008fc27:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008fc2a:	85 f6                	test   esi,esi
1008fc2c:	75 13                	jne    0x1008fc41
1008fc2e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1008fc34:	85 c0                	test   eax,eax
1008fc36:	74 06                	je     0x1008fc3e
1008fc38:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1008fc3e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1008fc41:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1008fc47:	85 c9                	test   ecx,ecx
1008fc49:	74 07                	je     0x1008fc52
1008fc4b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1008fc4e:	85 c0                	test   eax,eax
1008fc50:	75 27                	jne    0x1008fc79
1008fc52:	68 dc 00 00 00       	push   0xdc
1008fc57:	51                   	push   ecx
1008fc58:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1008fc5e:	83 c4 08             	add    esp,0x8
1008fc61:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1008fc64:	85 c0                	test   eax,eax
1008fc66:	74 0c                	je     0x1008fc74
1008fc68:	c7 00 0c 7f 1c 10    	mov    DWORD PTR [eax],0x101c7f0c
1008fc6e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008fc71:	5e                   	pop    esi
1008fc72:	5d                   	pop    ebp
1008fc73:	c3                   	ret
1008fc74:	33 c0                	xor    eax,eax
1008fc76:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1008fc79:	5e                   	pop    esi
1008fc7a:	5d                   	pop    ebp
1008fc7b:	c3                   	ret
