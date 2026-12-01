
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10041c20 <.text+0x40c20>:
10041c20:	55                   	push   ebp
10041c21:	8b ec                	mov    ebp,esp
10041c23:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10041c26:	56                   	push   esi
10041c27:	8b f1                	mov    esi,ecx
10041c29:	83 f8 05             	cmp    eax,0x5
10041c2c:	74 15                	je     0x10041c43
10041c2e:	50                   	push   eax
10041c2f:	e8 1c 03 08 00       	call   0x100c1f50
10041c34:	c7 86 f0 00 00 00 00 	mov    DWORD PTR [esi+0xf0],0x43480000
10041c3b:	00 48 43 
10041c3e:	5e                   	pop    esi
10041c3f:	5d                   	pop    ebp
10041c40:	c2 04 00             	ret    0x4
10041c43:	e8 08 f3 ff ff       	call   0x10040f50
10041c48:	83 be f8 00 00 00 00 	cmp    DWORD PTR [esi+0xf8],0x0
10041c4f:	8b d0                	mov    edx,eax
10041c51:	75 0b                	jne    0x10041c5e
10041c53:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10041c56:	3b 91 2c 01 00 00    	cmp    edx,DWORD PTR [ecx+0x12c]
10041c5c:	74 42                	je     0x10041ca0
10041c5e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041c61:	39 90 2c 01 00 00    	cmp    DWORD PTR [eax+0x12c],edx
10041c67:	75 09                	jne    0x10041c72
10041c69:	83 be fc 00 00 00 00 	cmp    DWORD PTR [esi+0xfc],0x0
10041c70:	75 17                	jne    0x10041c89
10041c72:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
10041c79:	00 00 00 
10041c7c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041c7f:	c7 86 f0 00 00 00 00 	mov    DWORD PTR [esi+0xf0],0x43480000
10041c86:	00 48 43 
10041c89:	8b ce                	mov    ecx,esi
10041c8b:	89 90 2c 01 00 00    	mov    DWORD PTR [eax+0x12c],edx
10041c91:	e8 4a cd fc ff       	call   0x1000e9e0
10041c96:	8b 06                	mov    eax,DWORD PTR [esi]
10041c98:	8b ce                	mov    ecx,esi
10041c9a:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
10041ca0:	c7 86 14 02 00 00 05 	mov    DWORD PTR [esi+0x214],0x5
10041ca7:	00 00 00 
10041caa:	5e                   	pop    esi
10041cab:	5d                   	pop    ebp
10041cac:	c2 04 00             	ret    0x4
