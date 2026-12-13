
D:\Steam\steamapps\common\Cry of Fear\hw.dll:     file format pei-i386


Disassembly of section .text:

01d7e256 <.text+0x7d256>:
 1d7e256:	55                   	push   ebp
 1d7e257:	8b ec                	mov    ebp,esp
 1d7e259:	81 ec 04 04 00 00    	sub    esp,0x404
 1d7e25f:	a1 1c c1 7f 02       	mov    eax,ds:0x27fc11c
 1d7e264:	83 b8 48 25 00 00 00 	cmp    DWORD PTR [eax+0x2548],0x0
 1d7e26b:	74 02                	je     0x1d7e26f
 1d7e26d:	eb 63                	jmp    0x1d7e2d2
 1d7e26f:	8d 4d 0c             	lea    ecx,[ebp+0xc]
 1d7e272:	89 8d fc fb ff ff    	mov    DWORD PTR [ebp-0x404],ecx
 1d7e278:	8b 95 fc fb ff ff    	mov    edx,DWORD PTR [ebp-0x404]
 1d7e27e:	52                   	push   edx
 1d7e27f:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 1d7e282:	50                   	push   eax
 1d7e283:	68 00 04 00 00       	push   0x400
 1d7e288:	8d 8d 00 fc ff ff    	lea    ecx,[ebp-0x400]
 1d7e28e:	51                   	push   ecx
 1d7e28f:	e8 1a 43 0f 00       	call   0x1e725ae
 1d7e294:	83 c4 10             	add    esp,0x10
 1d7e297:	c6 45 ff 00          	mov    BYTE PTR [ebp-0x1],0x0
 1d7e29b:	c7 85 fc fb ff ff 00 	mov    DWORD PTR [ebp-0x404],0x0
 1d7e2a2:	00 00 00 
 1d7e2a5:	6a 09                	push   0x9
 1d7e2a7:	8b 15 1c c1 7f 02    	mov    edx,DWORD PTR ds:0x27fc11c
 1d7e2ad:	83 c2 7c             	add    edx,0x7c
 1d7e2b0:	52                   	push   edx
 1d7e2b1:	e8 a9 8d fc ff       	call   0x1d4705f
 1d7e2b6:	83 c4 08             	add    esp,0x8
 1d7e2b9:	8d 85 00 fc ff ff    	lea    eax,[ebp-0x400]
 1d7e2bf:	50                   	push   eax
 1d7e2c0:	8b 0d 1c c1 7f 02    	mov    ecx,DWORD PTR ds:0x27fc11c
 1d7e2c6:	83 c1 7c             	add    ecx,0x7c
 1d7e2c9:	51                   	push   ecx
 1d7e2ca:	e8 a2 8e fc ff       	call   0x1d47171
 1d7e2cf:	83 c4 08             	add    esp,0x8
 1d7e2d2:	8b e5                	mov    esp,ebp
 1d7e2d4:	5d                   	pop    ebp
 1d7e2d5:	c3                   	ret
