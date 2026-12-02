
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001de80 <.text+0x1ce80>:
1001de80:	55                   	push   ebp
1001de81:	8b ec                	mov    ebp,esp
1001de83:	83 3d 04 2e 22 10 00 	cmp    DWORD PTR ds:0x10222e04,0x0
1001de8a:	56                   	push   esi
1001de8b:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1001de8e:	57                   	push   edi
1001de8f:	75 13                	jne    0x1001dea4
1001de91:	56                   	push   esi
1001de92:	e8 49 01 00 00       	call   0x1001dfe0
1001de97:	83 c4 04             	add    esp,0x4
1001de9a:	c7 05 04 2e 22 10 01 	mov    DWORD PTR ds:0x10222e04,0x1
1001dea1:	00 00 00 
1001dea4:	ff 15 50 31 22 10    	call   DWORD PTR ds:0x10223150
1001deaa:	8b 7d 10             	mov    edi,DWORD PTR [ebp+0x10]
1001dead:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1001deb0:	49                   	dec    ecx
1001deb1:	3b c8                	cmp    ecx,eax
1001deb3:	75 2a                	jne    0x1001dedf
1001deb5:	ff 35 28 1e 21 10    	push   DWORD PTR ds:0x10211e28
1001debb:	56                   	push   esi
1001debc:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001dec2:	ff 35 4c 1e 21 10    	push   DWORD PTR ds:0x10211e4c
1001dec8:	56                   	push   esi
1001dec9:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001decf:	ff 35 70 1e 21 10    	push   DWORD PTR ds:0x10211e70
1001ded5:	56                   	push   esi
1001ded6:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001dedc:	83 c4 18             	add    esp,0x18
1001dedf:	f3 0f 10 87 fc 00 00 	movss  xmm0,DWORD PTR [edi+0xfc]
1001dee6:	00 
1001dee7:	0f 57 c9             	xorps  xmm1,xmm1
1001deea:	0f 2e c1             	ucomiss xmm0,xmm1
1001deed:	9f                   	lahf
1001deee:	f6 c4 44             	test   ah,0x44
1001def1:	7b 62                	jnp    0x1001df55
1001def3:	f3 0f 10 87 00 01 00 	movss  xmm0,DWORD PTR [edi+0x100]
1001defa:	00 
1001defb:	0f 2e c1             	ucomiss xmm0,xmm1
1001defe:	9f                   	lahf
1001deff:	f6 c4 44             	test   ah,0x44
1001df02:	7b 51                	jnp    0x1001df55
1001df04:	ff 35 28 1e 21 10    	push   DWORD PTR ds:0x10211e28
1001df0a:	56                   	push   esi
1001df0b:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001df11:	ff 35 4c 1e 21 10    	push   DWORD PTR ds:0x10211e4c
1001df17:	56                   	push   esi
1001df18:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001df1e:	ff 35 70 1e 21 10    	push   DWORD PTR ds:0x10211e70
1001df24:	56                   	push   esi
1001df25:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001df2b:	ff 35 94 1e 21 10    	push   DWORD PTR ds:0x10211e94
1001df31:	56                   	push   esi
1001df32:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001df38:	ff 35 b8 1e 21 10    	push   DWORD PTR ds:0x10211eb8
1001df3e:	56                   	push   esi
1001df3f:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001df45:	ff 35 dc 1e 21 10    	push   DWORD PTR ds:0x10211edc
1001df4b:	56                   	push   esi
1001df4c:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001df52:	83 c4 30             	add    esp,0x30
1001df55:	83 7f 58 0c          	cmp    DWORD PTR [edi+0x58],0xc
1001df59:	75 37                	jne    0x1001df92
1001df5b:	83 bf 94 00 00 00 00 	cmp    DWORD PTR [edi+0x94],0x0
1001df62:	74 2e                	je     0x1001df92
1001df64:	ff 35 28 1e 21 10    	push   DWORD PTR ds:0x10211e28
1001df6a:	56                   	push   esi
1001df6b:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001df71:	ff 35 4c 1e 21 10    	push   DWORD PTR ds:0x10211e4c
1001df77:	56                   	push   esi
1001df78:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001df7e:	ff 35 70 1e 21 10    	push   DWORD PTR ds:0x10211e70
1001df84:	56                   	push   esi
1001df85:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001df8b:	83 c4 18             	add    esp,0x18
1001df8e:	5f                   	pop    edi
1001df8f:	5e                   	pop    esi
1001df90:	5d                   	pop    ebp
1001df91:	c3                   	ret
1001df92:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1001df95:	8b 8f 94 00 00 00    	mov    ecx,DWORD PTR [edi+0x94]
1001df9b:	3b 88 94 00 00 00    	cmp    ecx,DWORD PTR [eax+0x94]
1001dfa1:	74 2a                	je     0x1001dfcd
1001dfa3:	ff 35 28 1e 21 10    	push   DWORD PTR ds:0x10211e28
1001dfa9:	56                   	push   esi
1001dfaa:	ff 15 5c 31 22 10    	call   DWORD PTR ds:0x1022315c
1001dfb0:	ff 35 4c 1e 21 10    	push   DWORD PTR ds:0x10211e4c
1001dfb6:	56                   	push   esi
1001dfb7:	ff 15 5c 31 22 10    	call   DWORD PTR ds:0x1022315c
1001dfbd:	ff 35 70 1e 21 10    	push   DWORD PTR ds:0x10211e70
1001dfc3:	56                   	push   esi
1001dfc4:	ff 15 5c 31 22 10    	call   DWORD PTR ds:0x1022315c
1001dfca:	83 c4 18             	add    esp,0x18
1001dfcd:	5f                   	pop    edi
1001dfce:	5e                   	pop    esi
1001dfcf:	5d                   	pop    ebp
1001dfd0:	c3                   	ret
