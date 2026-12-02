
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010ada0 <.text+0x109da0>:
1010ada0:	55                   	push   ebp
1010ada1:	8b ec                	mov    ebp,esp
1010ada3:	53                   	push   ebx
1010ada4:	56                   	push   esi
1010ada5:	57                   	push   edi
1010ada6:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1010ada9:	57                   	push   edi
1010adaa:	6a 00                	push   0x0
1010adac:	e8 df d7 00 00       	call   0x10118590
1010adb1:	8b f0                	mov    esi,eax
1010adb3:	83 c4 08             	add    esp,0x8
1010adb6:	85 f6                	test   esi,esi
1010adb8:	74 55                	je     0x1010ae0f
1010adba:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
1010adc0:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
1010adc6:	ba 58 28 1e 10       	mov    edx,0x101e2858
1010adcb:	8b 5e 04             	mov    ebx,DWORD PTR [esi+0x4]
1010adce:	8b 89 98 00 00 00    	mov    ecx,DWORD PTR [ecx+0x98]
1010add4:	03 0b                	add    ecx,DWORD PTR [ebx]
1010add6:	8a 01                	mov    al,BYTE PTR [ecx]
1010add8:	3a 02                	cmp    al,BYTE PTR [edx]
1010adda:	75 1a                	jne    0x1010adf6
1010addc:	84 c0                	test   al,al
1010adde:	74 12                	je     0x1010adf2
1010ade0:	8a 41 01             	mov    al,BYTE PTR [ecx+0x1]
1010ade3:	3a 42 01             	cmp    al,BYTE PTR [edx+0x1]
1010ade6:	75 0e                	jne    0x1010adf6
1010ade8:	83 c1 02             	add    ecx,0x2
1010adeb:	83 c2 02             	add    edx,0x2
1010adee:	84 c0                	test   al,al
1010adf0:	75 e4                	jne    0x1010add6
1010adf2:	33 c0                	xor    eax,eax
1010adf4:	eb 05                	jmp    0x1010adfb
1010adf6:	1b c0                	sbb    eax,eax
1010adf8:	83 c8 01             	or     eax,0x1
1010adfb:	85 c0                	test   eax,eax
1010adfd:	74 28                	je     0x1010ae27
1010adff:	57                   	push   edi
1010ae00:	56                   	push   esi
1010ae01:	e8 8a d7 00 00       	call   0x10118590
1010ae06:	8b f0                	mov    esi,eax
1010ae08:	83 c4 08             	add    esp,0x8
1010ae0b:	85 f6                	test   esi,esi
1010ae0d:	75 b1                	jne    0x1010adc0
1010ae0f:	57                   	push   edi
1010ae10:	68 68 28 1e 10       	push   0x101e2868
1010ae15:	6a 04                	push   0x4
1010ae17:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1010ae1d:	83 c4 0c             	add    esp,0xc
1010ae20:	33 c0                	xor    eax,eax
1010ae22:	5f                   	pop    edi
1010ae23:	5e                   	pop    esi
1010ae24:	5b                   	pop    ebx
1010ae25:	5d                   	pop    ebp
1010ae26:	c3                   	ret
1010ae27:	8b 83 0c 02 00 00    	mov    eax,DWORD PTR [ebx+0x20c]
1010ae2d:	5f                   	pop    edi
1010ae2e:	5e                   	pop    esi
1010ae2f:	5b                   	pop    ebx
1010ae30:	5d                   	pop    ebp
1010ae31:	c3                   	ret
