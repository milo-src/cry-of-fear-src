
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10027f80 <.text+0x26f80>:
10027f80:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10027f83:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
10027f89:	85 c9                	test   ecx,ecx
10027f8b:	74 0f                	je     0x10027f9c
10027f8d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10027f92:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10027f98:	03 c1                	add    eax,ecx
10027f9a:	eb 05                	jmp    0x10027fa1
10027f9c:	b8 5c bf 1a 10       	mov    eax,0x101abf5c
10027fa1:	56                   	push   esi
10027fa2:	50                   	push   eax
10027fa3:	e8 e8 e9 0e 00       	call   0x10116990
10027fa8:	83 c4 04             	add    esp,0x4
10027fab:	33 f6                	xor    esi,esi
10027fad:	0f 1f 00             	nop    DWORD PTR [eax]
10027fb0:	ff b6 2c 20 21 10    	push   DWORD PTR [esi+0x1021202c]
10027fb6:	e8 75 ea 0e 00       	call   0x10116a30
10027fbb:	83 c6 04             	add    esi,0x4
10027fbe:	83 c4 04             	add    esp,0x4
10027fc1:	83 fe 0c             	cmp    esi,0xc
10027fc4:	72 ea                	jb     0x10027fb0
10027fc6:	ff 35 38 20 21 10    	push   DWORD PTR ds:0x10212038
10027fcc:	e8 5f ea 0e 00       	call   0x10116a30
10027fd1:	83 c4 04             	add    esp,0x4
10027fd4:	33 f6                	xor    esi,esi
10027fd6:	66 66 0f 1f 84 00 00 	data16 nop WORD PTR [eax+eax*1+0x0]
10027fdd:	00 00 00 
10027fe0:	ff b6 10 20 21 10    	push   DWORD PTR [esi+0x10212010]
10027fe6:	e8 45 ea 0e 00       	call   0x10116a30
10027feb:	83 c6 04             	add    esi,0x4
10027fee:	83 c4 04             	add    esp,0x4
10027ff1:	83 fe 08             	cmp    esi,0x8
10027ff4:	72 ea                	jb     0x10027fe0
10027ff6:	33 f6                	xor    esi,esi
10027ff8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
10027fff:	00 
10028000:	ff b6 18 20 21 10    	push   DWORD PTR [esi+0x10212018]
10028006:	e8 25 ea 0e 00       	call   0x10116a30
1002800b:	83 c6 04             	add    esi,0x4
1002800e:	83 c4 04             	add    esp,0x4
10028011:	83 fe 0c             	cmp    esi,0xc
10028014:	72 ea                	jb     0x10028000
10028016:	33 f6                	xor    esi,esi
10028018:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [eax+eax*1+0x0]
1002801f:	00 
10028020:	ff b6 24 20 21 10    	push   DWORD PTR [esi+0x10212024]
10028026:	e8 05 ea 0e 00       	call   0x10116a30
1002802b:	83 c6 04             	add    esi,0x4
1002802e:	83 c4 04             	add    esp,0x4
10028031:	83 fe 08             	cmp    esi,0x8
10028034:	72 ea                	jb     0x10028020
10028036:	68 74 bf 1a 10       	push   0x101abf74
1002803b:	e8 f0 e9 0e 00       	call   0x10116a30
10028040:	68 3c bf 1a 10       	push   0x101abf3c
10028045:	e8 46 e9 0e 00       	call   0x10116990
1002804a:	68 00 bf 1a 10       	push   0x101abf00
1002804f:	e8 dc e9 0e 00       	call   0x10116a30
10028054:	68 98 bf 1a 10       	push   0x101abf98
10028059:	e8 d2 e9 0e 00       	call   0x10116a30
1002805e:	83 c4 10             	add    esp,0x10
10028061:	5e                   	pop    esi
10028062:	c3                   	ret
