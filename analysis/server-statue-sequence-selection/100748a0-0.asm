
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100748a0 <.text+0x738a0>:
100748a0:	56                   	push   esi
100748a1:	8b f1                	mov    esi,ecx
100748a3:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
100748a9:	83 f8 01             	cmp    eax,0x1
100748ac:	0f 84 af 00 00 00    	je     0x10074961
100748b2:	83 f8 02             	cmp    eax,0x2
100748b5:	0f 84 a6 00 00 00    	je     0x10074961
100748bb:	83 f8 04             	cmp    eax,0x4
100748be:	0f 84 9d 00 00 00    	je     0x10074961
100748c4:	85 c0                	test   eax,eax
100748c6:	74 51                	je     0x10074919
100748c8:	83 f8 03             	cmp    eax,0x3
100748cb:	0f 85 8a 00 00 00    	jne    0x1007495b
100748d1:	68 70 a9 1b 10       	push   0x101ba970
100748d6:	e8 d5 0b 00 00       	call   0x100754b0
100748db:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100748de:	6a 64                	push   0x64
100748e0:	6a 00                	push   0x0
100748e2:	83 ec 08             	sub    esp,0x8
100748e5:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100748ec:	3f 
100748ed:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100748f4:	68 10 a9 1b 10       	push   0x101ba910
100748f9:	6a 04                	push   0x4
100748fb:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074901:	e8 ea 80 08 00       	call   0x100fc9f0
10074906:	83 c4 1c             	add    esp,0x1c
10074909:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
10074910:	00 00 00 
10074913:	5e                   	pop    esi
10074914:	e9 17 f7 ff ff       	jmp    0x10074030
10074919:	68 30 a9 1b 10       	push   0x101ba930
1007491e:	e8 8d 0b 00 00       	call   0x100754b0
10074923:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074926:	6a 64                	push   0x64
10074928:	6a 00                	push   0x0
1007492a:	83 ec 08             	sub    esp,0x8
1007492d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074934:	3f 
10074935:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007493c:	68 10 a9 1b 10       	push   0x101ba910
10074941:	6a 04                	push   0x4
10074943:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074949:	e8 a2 80 08 00       	call   0x100fc9f0
1007494e:	c7 86 00 01 00 00 01 	mov    DWORD PTR [esi+0x100],0x1
10074955:	00 00 00 
10074958:	83 c4 1c             	add    esp,0x1c
1007495b:	5e                   	pop    esi
1007495c:	e9 cf f6 ff ff       	jmp    0x10074030
10074961:	5e                   	pop    esi
10074962:	c3                   	ret
