
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10073fd0 <.text+0x72fd0>:
10073fd0:	55                   	push   ebp
10073fd1:	8b ec                	mov    ebp,esp
10073fd3:	56                   	push   esi
10073fd4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10073fd7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10073fda:	85 f6                	test   esi,esi
10073fdc:	75 13                	jne    0x10073ff1
10073fde:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10073fe4:	85 c0                	test   eax,eax
10073fe6:	74 06                	je     0x10073fee
10073fe8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
10073fee:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10073ff1:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10073ff7:	85 c9                	test   ecx,ecx
10073ff9:	74 07                	je     0x10074002
10073ffb:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
10073ffe:	85 c0                	test   eax,eax
10074000:	75 27                	jne    0x10074029
10074002:	68 dc 00 00 00       	push   0xdc
10074007:	51                   	push   ecx
10074008:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1007400e:	83 c4 08             	add    esp,0x8
10074011:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10074014:	85 c0                	test   eax,eax
10074016:	74 0c                	je     0x10074024
10074018:	c7 00 44 a7 1b 10    	mov    DWORD PTR [eax],0x101ba744
1007401e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10074021:	5e                   	pop    esi
10074022:	5d                   	pop    ebp
10074023:	c3                   	ret
10074024:	33 c0                	xor    eax,eax
10074026:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10074029:	5e                   	pop    esi
1007402a:	5d                   	pop    ebp
1007402b:	c3                   	ret
