
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003ac00 <.text+0x39c00>:
1003ac00:	56                   	push   esi
1003ac01:	8b f1                	mov    esi,ecx
1003ac03:	33 c0                	xor    eax,eax
1003ac05:	81 be 40 01 00 00 9a 	cmp    DWORD PTR [esi+0x140],0x29a
1003ac0c:	02 00 00 
1003ac0f:	c7 86 28 01 00 00 00 	mov    DWORD PTR [esi+0x128],0x0
1003ac16:	00 00 00 
1003ac19:	0f 94 c0             	sete   al
1003ac1c:	81 be e4 01 00 00 66 	cmp    DWORD PTR [esi+0x1e4],0xfffffd66
1003ac23:	fd ff ff 
1003ac26:	89 86 40 01 00 00    	mov    DWORD PTR [esi+0x140],eax
1003ac2c:	75 0a                	jne    0x1003ac38
1003ac2e:	c7 86 e4 01 00 00 00 	mov    DWORD PTR [esi+0x1e4],0x0
1003ac35:	00 00 00 
1003ac38:	8b 86 68 01 00 00    	mov    eax,DWORD PTR [esi+0x168]
1003ac3e:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
1003ac44:	80 bc 08 f4 03 00 00 	cmp    BYTE PTR [eax+ecx*1+0x3f4],0x0
1003ac4b:	00 
1003ac4c:	75 6e                	jne    0x1003acbc
1003ac4e:	6a 64                	push   0x64
1003ac50:	6a 00                	push   0x0
1003ac52:	83 ec 08             	sub    esp,0x8
1003ac55:	c6 84 08 f4 03 00 00 	mov    BYTE PTR [eax+ecx*1+0x3f4],0x1
1003ac5c:	01 
1003ac5d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003ac63:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003ac6a:	3f 
1003ac6b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003ac6e:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003ac75:	68 f8 eb 1a 10       	push   0x101aebf8
1003ac7a:	6a 02                	push   0x2
1003ac7c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003ac82:	e8 69 1d 0c 00       	call   0x100fc9f0
1003ac87:	6a 00                	push   0x0
1003ac89:	6a 00                	push   0x0
1003ac8b:	68 30 ec 1a 10       	push   0x101aec30
1003ac90:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1003ac96:	e8 75 eb 0d 00       	call   0x10119810
1003ac9b:	83 c4 2c             	add    esp,0x2c
1003ac9e:	8b ce                	mov    ecx,esi
1003aca0:	6a 00                	push   0x0
1003aca2:	6a 00                	push   0x0
1003aca4:	68 d8 b5 1a 10       	push   0x101ab5d8
1003aca9:	6a 02                	push   0x2
1003acab:	68 f4 9a 1a 10       	push   0x101a9af4
1003acb0:	68 b4 eb 1a 10       	push   0x101aebb4
1003acb5:	e8 e6 14 0e 00       	call   0x1011c1a0
1003acba:	5e                   	pop    esi
1003acbb:	c3                   	ret
1003acbc:	6a 00                	push   0x0
1003acbe:	6a 00                	push   0x0
1003acc0:	68 d8 b5 1a 10       	push   0x101ab5d8
1003acc5:	6a 01                	push   0x1
1003acc7:	68 f4 9a 1a 10       	push   0x101a9af4
1003accc:	68 b4 eb 1a 10       	push   0x101aebb4
1003acd1:	8b ce                	mov    ecx,esi
1003acd3:	e8 c8 14 0e 00       	call   0x1011c1a0
1003acd8:	5e                   	pop    esi
1003acd9:	c3                   	ret
