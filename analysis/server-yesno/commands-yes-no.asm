
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001c9d3 <.text+0x1b9d3>:
1001c9d3:	68 b0 85 1a 10       	push   0x101a85b0
1001c9d8:	57                   	push   edi
1001c9d9:	e8 c2 e1 fe ff       	call   0x1000aba0
1001c9de:	83 c4 08             	add    esp,0x8
1001c9e1:	85 c0                	test   eax,eax
1001c9e3:	0f 84 c6 00 00 00    	je     0x1001caaf
1001c9e9:	53                   	push   ebx
1001c9ea:	e8 f1 5b ff ff       	call   0x100125e0
1001c9ef:	8b f0                	mov    esi,eax
1001c9f1:	83 c4 04             	add    esp,0x4
1001c9f4:	85 f6                	test   esi,esi
1001c9f6:	0f 84 44 02 00 00    	je     0x1001cc40
1001c9fc:	6a 01                	push   0x1
1001c9fe:	ff 15 94 30 22 10    	call   DWORD PTR ds:0x10223094
1001ca04:	50                   	push   eax
1001ca05:	e8 54 eb 14 00       	call   0x1016b55e
1001ca0a:	50                   	push   eax
1001ca0b:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
1001ca11:	83 c4 0c             	add    esp,0xc
1001ca14:	85 c0                	test   eax,eax
1001ca16:	75 12                	jne    0x1001ca2a
1001ca18:	50                   	push   eax
1001ca19:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1001ca1f:	83 c4 04             	add    esp,0x4
1001ca22:	85 c0                	test   eax,eax
1001ca24:	0f 84 16 02 00 00    	je     0x1001cc40
1001ca2a:	8b 40 7c             	mov    eax,DWORD PTR [eax+0x7c]
1001ca2d:	85 c0                	test   eax,eax
1001ca2f:	0f 84 0b 02 00 00    	je     0x1001cc40
1001ca35:	8b 78 04             	mov    edi,DWORD PTR [eax+0x4]
1001ca38:	ba 8c 8d 1a 10       	mov    edx,0x101a8d8c
1001ca3d:	8b 8f 0c 02 00 00    	mov    ecx,DWORD PTR [edi+0x20c]
1001ca43:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
1001ca49:	f7 d9                	neg    ecx
1001ca4b:	1b c9                	sbb    ecx,ecx
1001ca4d:	23 c8                	and    ecx,eax
1001ca4f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001ca54:	8b 09                	mov    ecx,DWORD PTR [ecx]
1001ca56:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1001ca5c:	0f 1f 40 00          	nop    DWORD PTR [eax+0x0]
1001ca60:	8a 01                	mov    al,BYTE PTR [ecx]
1001ca62:	3a 02                	cmp    al,BYTE PTR [edx]
1001ca64:	75 1a                	jne    0x1001ca80
1001ca66:	84 c0                	test   al,al
1001ca68:	74 12                	je     0x1001ca7c
1001ca6a:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
1001ca6d:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
1001ca70:	75 0e                	jne    0x1001ca80
1001ca72:	83 c1 02             	add    ecx,0x2
1001ca75:	83 c2 02             	add    edx,0x2
1001ca78:	84 c0                	test   al,al
1001ca7a:	75 e4                	jne    0x1001ca60
1001ca7c:	33 c0                	xor    eax,eax
1001ca7e:	eb 05                	jmp    0x1001ca85
1001ca80:	1b c0                	sbb    eax,eax
1001ca82:	83 c8 01             	or     eax,0x1
1001ca85:	85 c0                	test   eax,eax
1001ca87:	0f 85 b3 01 00 00    	jne    0x1001cc40
1001ca8d:	56                   	push   esi
1001ca8e:	57                   	push   edi
1001ca8f:	e8 ec bb ff ff       	call   0x10018680
1001ca94:	83 c4 04             	add    esp,0x4
1001ca97:	8b c8                	mov    ecx,eax
1001ca99:	e8 92 d3 08 00       	call   0x100a9e30
1001ca9e:	5f                   	pop    edi
1001ca9f:	5e                   	pop    esi
1001caa0:	5b                   	pop    ebx
1001caa1:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1001caa4:	33 cd                	xor    ecx,ebp
1001caa6:	e8 08 11 12 00       	call   0x1013dbb3
1001caab:	8b e5                	mov    esp,ebp
1001caad:	5d                   	pop    ebp
1001caae:	c3                   	ret
1001caaf:	68 98 8d 1a 10       	push   0x101a8d98
1001cab4:	57                   	push   edi
1001cab5:	e8 e6 e0 fe ff       	call   0x1000aba0
1001caba:	83 c4 08             	add    esp,0x8
1001cabd:	85 c0                	test   eax,eax
1001cabf:	0f 84 c2 00 00 00    	je     0x1001cb87
1001cac5:	53                   	push   ebx
1001cac6:	e8 15 5b ff ff       	call   0x100125e0
1001cacb:	8b f0                	mov    esi,eax
1001cacd:	83 c4 04             	add    esp,0x4
1001cad0:	85 f6                	test   esi,esi
1001cad2:	0f 84 68 01 00 00    	je     0x1001cc40
1001cad8:	6a 01                	push   0x1
1001cada:	ff 15 94 30 22 10    	call   DWORD PTR ds:0x10223094
1001cae0:	50                   	push   eax
1001cae1:	e8 78 ea 14 00       	call   0x1016b55e
1001cae6:	50                   	push   eax
1001cae7:	ff 15 68 30 22 10    	call   DWORD PTR ds:0x10223068
1001caed:	83 c4 0c             	add    esp,0xc
1001caf0:	85 c0                	test   eax,eax
1001caf2:	75 12                	jne    0x1001cb06
1001caf4:	50                   	push   eax
1001caf5:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1001cafb:	83 c4 04             	add    esp,0x4
1001cafe:	85 c0                	test   eax,eax
1001cb00:	0f 84 3a 01 00 00    	je     0x1001cc40
1001cb06:	8b 40 7c             	mov    eax,DWORD PTR [eax+0x7c]
1001cb09:	85 c0                	test   eax,eax
1001cb0b:	0f 84 2f 01 00 00    	je     0x1001cc40
1001cb11:	8b 78 04             	mov    edi,DWORD PTR [eax+0x4]
1001cb14:	ba 8c 8d 1a 10       	mov    edx,0x101a8d8c
1001cb19:	8b 8f 0c 02 00 00    	mov    ecx,DWORD PTR [edi+0x20c]
1001cb1f:	8d 81 80 00 00 00    	lea    eax,[ecx+0x80]
1001cb25:	f7 d9                	neg    ecx
1001cb27:	1b c9                	sbb    ecx,ecx
1001cb29:	23 c8                	and    ecx,eax
1001cb2b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1001cb30:	8b 09                	mov    ecx,DWORD PTR [ecx]
1001cb32:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1001cb38:	8a 01                	mov    al,BYTE PTR [ecx]
1001cb3a:	3a 02                	cmp    al,BYTE PTR [edx]
1001cb3c:	75 1a                	jne    0x1001cb58
1001cb3e:	84 c0                	test   al,al
1001cb40:	74 12                	je     0x1001cb54
1001cb42:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
1001cb45:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
1001cb48:	75 0e                	jne    0x1001cb58
1001cb4a:	83 c1 02             	add    ecx,0x2
1001cb4d:	83 c2 02             	add    edx,0x2
1001cb50:	84 c0                	test   al,al
1001cb52:	75 e4                	jne    0x1001cb38
1001cb54:	33 c0                	xor    eax,eax
1001cb56:	eb 05                	jmp    0x1001cb5d
1001cb58:	1b c0                	sbb    eax,eax
1001cb5a:	83 c8 01             	or     eax,0x1
1001cb5d:	85 c0                	test   eax,eax
1001cb5f:	0f 85 db 00 00 00    	jne    0x1001cc40
1001cb65:	56                   	push   esi
1001cb66:	57                   	push   edi
1001cb67:	e8 14 bb ff ff       	call   0x10018680
1001cb6c:	83 c4 04             	add    esp,0x4
1001cb6f:	8b c8                	mov    ecx,eax
1001cb71:	e8 da bb 07 00       	call   0x10098750
1001cb76:	5f                   	pop    edi
1001cb77:	5e                   	pop    esi
1001cb78:	5b                   	pop    ebx
1001cb79:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1001cb7c:	33 cd                	xor    ecx,ebp
1001cb7e:	e8 30 10 12 00       	call   0x1013dbb3
1001cb83:	8b e5                	mov    esp,ebp
1001cb85:	5d                   	pop    ebp
1001cb86:	c3                   	ret
