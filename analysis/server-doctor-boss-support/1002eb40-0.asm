
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002eb40 <.text+0x2db40>:
1002eb40:	55                   	push   ebp
1002eb41:	8b ec                	mov    ebp,esp
1002eb43:	56                   	push   esi
1002eb44:	8b f1                	mov    esi,ecx
1002eb46:	e8 45 eb ff ff       	call   0x1002d690
1002eb4b:	83 f8 04             	cmp    eax,0x4
1002eb4e:	7e 27                	jle    0x1002eb77
1002eb50:	8b ce                	mov    ecx,esi
1002eb52:	e8 d9 e9 ff ff       	call   0x1002d530
1002eb57:	ff 75 14             	push   DWORD PTR [ebp+0x14]
1002eb5a:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1002eb5f:	51                   	push   ecx
1002eb60:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002eb65:	8b ce                	mov    ecx,esi
1002eb67:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1002eb6a:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1002eb6d:	e8 de d0 05 00       	call   0x1008bc50
1002eb72:	5e                   	pop    esi
1002eb73:	5d                   	pop    ebp
1002eb74:	c2 10 00             	ret    0x10
1002eb77:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002eb7a:	83 b8 4c 02 00 00 01 	cmp    DWORD PTR [eax+0x24c],0x1
1002eb81:	0f 85 a7 00 00 00    	jne    0x1002ec2e
1002eb87:	c7 80 4c 02 00 00 00 	mov    DWORD PTR [eax+0x24c],0x0
1002eb8e:	00 00 00 
1002eb91:	83 be a0 03 00 00 01 	cmp    DWORD PTR [esi+0x3a0],0x1
1002eb98:	75 66                	jne    0x1002ec00
1002eb9a:	8b 86 70 03 00 00    	mov    eax,DWORD PTR [esi+0x370]
1002eba0:	48                   	dec    eax
1002eba1:	83 f8 03             	cmp    eax,0x3
1002eba4:	77 5a                	ja     0x1002ec00
1002eba6:	ff 24 85 38 ec 02 10 	jmp    DWORD PTR [eax*4+0x1002ec38]
1002ebad:	68 cc ce 1a 10       	push   0x101acecc
1002ebb2:	eb 13                	jmp    0x1002ebc7
1002ebb4:	68 0c cf 1a 10       	push   0x101acf0c
1002ebb9:	eb 0c                	jmp    0x1002ebc7
1002ebbb:	68 5c cf 1a 10       	push   0x101acf5c
1002ebc0:	eb 05                	jmp    0x1002ebc7
1002ebc2:	68 ac cf 1a 10       	push   0x101acfac
1002ebc7:	8b ce                	mov    ecx,esi
1002ebc9:	e8 f2 fc ff ff       	call   0x1002e8c0
1002ebce:	83 ec 08             	sub    esp,0x8
1002ebd1:	c7 86 a0 03 00 00 00 	mov    DWORD PTR [esi+0x3a0],0x0
1002ebd8:	00 00 00 
1002ebdb:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x40200000
1002ebe2:	40 
1002ebe3:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1002ebea:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
1002ebf0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002ebf5:	83 c4 08             	add    esp,0x8
1002ebf8:	d8 00                	fadd   DWORD PTR [eax]
1002ebfa:	d9 9e 7c 03 00 00    	fstp   DWORD PTR [esi+0x37c]
1002ec00:	8b ce                	mov    ecx,esi
1002ec02:	e8 29 e9 ff ff       	call   0x1002d530
1002ec07:	ff 75 14             	push   DWORD PTR [ebp+0x14]
1002ec0a:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1002ec0f:	51                   	push   ecx
1002ec10:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1002ec15:	8b ce                	mov    ecx,esi
1002ec17:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1002ec1a:	c6 86 a4 03 00 00 01 	mov    BYTE PTR [esi+0x3a4],0x1
1002ec21:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1002ec24:	e8 27 d0 05 00       	call   0x1008bc50
1002ec29:	5e                   	pop    esi
1002ec2a:	5d                   	pop    ebp
1002ec2b:	c2 10 00             	ret    0x10
1002ec2e:	33 c0                	xor    eax,eax
1002ec30:	5e                   	pop    esi
1002ec31:	5d                   	pop    ebp
1002ec32:	c2 10 00             	ret    0x10
