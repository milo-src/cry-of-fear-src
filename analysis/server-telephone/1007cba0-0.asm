
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007cba0 <.text+0x7bba0>:
1007cba0:	56                   	push   esi
1007cba1:	8b f1                	mov    esi,ecx
1007cba3:	57                   	push   edi
1007cba4:	8d 8e dc 00 00 00    	lea    ecx,[esi+0xdc]
1007cbaa:	e8 d1 ab f9 ff       	call   0x10017780
1007cbaf:	85 c0                	test   eax,eax
1007cbb1:	74 52                	je     0x1007cc05
1007cbb3:	8d 8e dc 00 00 00    	lea    ecx,[esi+0xdc]
1007cbb9:	e8 e2 ab f9 ff       	call   0x100177a0
1007cbbe:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007cbc1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007cbc7:	6a 00                	push   0x0
1007cbc9:	ff 35 2c 66 22 10    	push   DWORD PTR ds:0x1022662c
1007cbcf:	6a 01                	push   0x1
1007cbd1:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1007cbd7:	6a 02                	push   0x2
1007cbd9:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1007cbdf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007cbe2:	8b 88 d8 01 00 00    	mov    ecx,DWORD PTR [eax+0x1d8]
1007cbe8:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1007cbed:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
1007cbf3:	51                   	push   ecx
1007cbf4:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1007cbfa:	83 c4 18             	add    esp,0x18
1007cbfd:	5f                   	pop    edi
1007cbfe:	5e                   	pop    esi
1007cbff:	ff 25 04 30 22 10    	jmp    DWORD PTR ds:0x10223004
1007cc05:	5f                   	pop    edi
1007cc06:	5e                   	pop    esi
1007cc07:	c3                   	ret
