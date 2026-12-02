
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007dff0 <.text+0x7cff0>:
1007dff0:	55                   	push   ebp
1007dff1:	8b ec                	mov    ebp,esp
1007dff3:	56                   	push   esi
1007dff4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1007dff7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1007dffa:	85 f6                	test   esi,esi
1007dffc:	75 13                	jne    0x1007e011
1007dffe:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1007e004:	85 c0                	test   eax,eax
1007e006:	74 06                	je     0x1007e00e
1007e008:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1007e00e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1007e011:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1007e017:	85 c9                	test   ecx,ecx
1007e019:	74 07                	je     0x1007e022
1007e01b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1007e01e:	85 c0                	test   eax,eax
1007e020:	75 27                	jne    0x1007e049
1007e022:	68 e0 00 00 00       	push   0xe0
1007e027:	51                   	push   ecx
1007e028:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1007e02e:	83 c4 08             	add    esp,0x8
1007e031:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1007e034:	85 c0                	test   eax,eax
1007e036:	74 0c                	je     0x1007e044
1007e038:	c7 00 c4 ce 1b 10    	mov    DWORD PTR [eax],0x101bcec4
1007e03e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1007e041:	5e                   	pop    esi
1007e042:	5d                   	pop    ebp
1007e043:	c3                   	ret
1007e044:	33 c0                	xor    eax,eax
1007e046:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1007e049:	5e                   	pop    esi
1007e04a:	5d                   	pop    ebp
1007e04b:	c3                   	ret
