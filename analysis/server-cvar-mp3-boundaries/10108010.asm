
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10108010 <.text+0x107010>:
10108010:	55                   	push   ebp
10108011:	8b ec                	mov    ebp,esp
10108013:	56                   	push   esi
10108014:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10108017:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1010801a:	85 f6                	test   esi,esi
1010801c:	75 13                	jne    0x10108031
1010801e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10108024:	85 c0                	test   eax,eax
10108026:	74 06                	je     0x1010802e
10108028:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1010802e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10108031:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10108037:	85 c9                	test   ecx,ecx
10108039:	74 07                	je     0x10108042
1010803b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1010803e:	85 c0                	test   eax,eax
10108040:	75 27                	jne    0x10108069
10108042:	68 dc 01 00 00       	push   0x1dc
10108047:	51                   	push   ecx
10108048:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1010804e:	83 c4 08             	add    esp,0x8
10108051:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10108054:	85 c0                	test   eax,eax
10108056:	74 0c                	je     0x10108064
10108058:	c7 00 28 40 1e 10    	mov    DWORD PTR [eax],0x101e4028
1010805e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108061:	5e                   	pop    esi
10108062:	5d                   	pop    ebp
10108063:	c3                   	ret
10108064:	33 c0                	xor    eax,eax
10108066:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10108069:	5e                   	pop    esi
1010806a:	5d                   	pop    ebp
1010806b:	c3                   	ret
