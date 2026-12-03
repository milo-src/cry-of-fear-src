
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002ad60 <.text+0x29d60>:
1002ad60:	55                   	push   ebp
1002ad61:	8b ec                	mov    ebp,esp
1002ad63:	56                   	push   esi
1002ad64:	8b f1                	mov    esi,ecx
1002ad66:	f6 86 ec 02 00 00 80 	test   BYTE PTR [esi+0x2ec],0x80
1002ad6d:	74 1c                	je     0x1002ad8b
1002ad6f:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1002ad72:	e8 f9 fe 05 00       	call   0x1008ac70
1002ad77:	85 c0                	test   eax,eax
1002ad79:	0f 84 3e 01 00 00    	je     0x1002aebd
1002ad7f:	8b ce                	mov    ecx,esi
1002ad81:	e8 ba cb 05 00       	call   0x10087940
1002ad86:	5e                   	pop    esi
1002ad87:	5d                   	pop    ebp
1002ad88:	c2 08 00             	ret    0x8
1002ad8b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1002ad8e:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
1002ad94:	85 c0                	test   eax,eax
1002ad96:	75 0e                	jne    0x1002ada6
1002ad98:	50                   	push   eax
1002ad99:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1002ad9f:	83 c4 04             	add    esp,0x4
1002ada2:	85 c0                	test   eax,eax
1002ada4:	74 4a                	je     0x1002adf0
1002ada6:	57                   	push   edi
1002ada7:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
1002adaa:	85 ff                	test   edi,edi
1002adac:	74 41                	je     0x1002adef
1002adae:	8b 07                	mov    eax,DWORD PTR [edi]
1002adb0:	8b cf                	mov    ecx,edi
1002adb2:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1002adb8:	85 c0                	test   eax,eax
1002adba:	74 33                	je     0x1002adef
1002adbc:	f7 86 00 02 00 00 00 	test   DWORD PTR [esi+0x200],0x4000000
1002adc3:	00 00 04 
1002adc6:	74 08                	je     0x1002add0
1002adc8:	ff 87 70 06 00 00    	inc    DWORD PTR [edi+0x670]
1002adce:	eb 06                	jmp    0x1002add6
1002add0:	ff 87 74 06 00 00    	inc    DWORD PTR [edi+0x674]
1002add6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002add9:	57                   	push   edi
1002adda:	8b 08                	mov    ecx,DWORD PTR [eax]
1002addc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002ade1:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1002ade7:	51                   	push   ecx
1002ade8:	8b ce                	mov    ecx,esi
1002adea:	e8 d1 41 09 00       	call   0x100befc0
1002adef:	5f                   	pop    edi
1002adf0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002adf3:	81 8e ec 02 00 00 80 	or     DWORD PTR [esi+0x2ec],0x80
1002adfa:	00 00 00 
1002adfd:	6a 64                	push   0x64
1002adff:	6a 00                	push   0x0
1002ae01:	83 ec 08             	sub    esp,0x8
1002ae04:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002ae0b:	3f 
1002ae0c:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002ae13:	68 68 40 1a 10       	push   0x101a4068
1002ae18:	6a 01                	push   0x1
1002ae1a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002ae20:	e8 cb 1b 0d 00       	call   0x100fc9f0
1002ae25:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002ae28:	83 c4 1c             	add    esp,0x1c
1002ae2b:	81 8e 80 01 00 00 00 	or     DWORD PTR [esi+0x180],0x100
1002ae32:	01 00 00 
1002ae35:	c7 86 28 02 00 00 08 	mov    DWORD PTR [esi+0x228],0x8
1002ae3c:	00 00 00 
1002ae3f:	8b 80 9c 01 00 00    	mov    eax,DWORD PTR [eax+0x19c]
1002ae45:	85 c0                	test   eax,eax
1002ae47:	75 0e                	jne    0x1002ae57
1002ae49:	50                   	push   eax
1002ae4a:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1002ae50:	83 c4 04             	add    esp,0x4
1002ae53:	85 c0                	test   eax,eax
1002ae55:	74 0f                	je     0x1002ae66
1002ae57:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1002ae5a:	85 c9                	test   ecx,ecx
1002ae5c:	74 08                	je     0x1002ae66
1002ae5e:	8b 01                	mov    eax,DWORD PTR [ecx]
1002ae60:	ff 76 04             	push   DWORD PTR [esi+0x4]
1002ae63:	ff 50 54             	call   DWORD PTR [eax+0x54]
1002ae66:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1002ae69:	8b ce                	mov    ecx,esi
1002ae6b:	e8 00 fe 05 00       	call   0x1008ac70
1002ae70:	85 c0                	test   eax,eax
1002ae72:	0f 85 07 ff ff ff    	jne    0x1002ad7f
1002ae78:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002ae7b:	f6 80 a8 01 00 00 20 	test   BYTE PTR [eax+0x1a8],0x20
1002ae82:	74 14                	je     0x1002ae98
1002ae84:	8b 06                	mov    eax,DWORD PTR [esi]
1002ae86:	8b ce                	mov    ecx,esi
1002ae88:	c7 46 7c 00 00 00 00 	mov    DWORD PTR [esi+0x7c],0x0
1002ae8f:	ff 90 44 01 00 00    	call   DWORD PTR [eax+0x144]
1002ae95:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002ae98:	f3 0f 10 05 20 b0 1a 	movss  xmm0,DWORD PTR ds:0x101ab020
1002ae9f:	10 
1002aea0:	0f 2f 80 64 01 00 00 	comiss xmm0,DWORD PTR [eax+0x164]
1002aea7:	76 0a                	jbe    0x1002aeb3
1002aea9:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
1002aeb0:	00 00 00 
1002aeb3:	c7 86 28 02 00 00 08 	mov    DWORD PTR [esi+0x228],0x8
1002aeba:	00 00 00 
1002aebd:	5e                   	pop    esi
1002aebe:	5d                   	pop    ebp
1002aebf:	c2 08 00             	ret    0x8
