
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1004ad10 <.text+0x49d10>:
1004ad10:	55                   	push   ebp
1004ad11:	8b ec                	mov    ebp,esp
1004ad13:	83 ec 1c             	sub    esp,0x1c
1004ad16:	57                   	push   edi
1004ad17:	8b f9                	mov    edi,ecx
1004ad19:	8b 87 0c 01 00 00    	mov    eax,DWORD PTR [edi+0x10c]
1004ad1f:	85 c0                	test   eax,eax
1004ad21:	74 13                	je     0x1004ad36
1004ad23:	50                   	push   eax
1004ad24:	e8 d7 eb 0c 00       	call   0x10119900
1004ad29:	83 c4 04             	add    esp,0x4
1004ad2c:	c7 87 0c 01 00 00 00 	mov    DWORD PTR [edi+0x10c],0x0
1004ad33:	00 00 00 
1004ad36:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004ad39:	8b 88 9c 01 00 00    	mov    ecx,DWORD PTR [eax+0x19c]
1004ad3f:	85 c9                	test   ecx,ecx
1004ad41:	0f 84 85 03 00 00    	je     0x1004b0cc
1004ad47:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1004ad4a:	85 c0                	test   eax,eax
1004ad4c:	0f 84 67 03 00 00    	je     0x1004b0b9
1004ad52:	56                   	push   esi
1004ad53:	ff 70 04             	push   DWORD PTR [eax+0x4]
1004ad56:	e8 85 78 fc ff       	call   0x100125e0
1004ad5b:	8b f0                	mov    esi,eax
1004ad5d:	83 c4 04             	add    esp,0x4
1004ad60:	85 f6                	test   esi,esi
1004ad62:	75 16                	jne    0x1004ad7a
1004ad64:	68 cc 0c 1b 10       	push   0x101b0ccc
1004ad69:	6a 01                	push   0x1
1004ad6b:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1004ad71:	83 c4 08             	add    esp,0x8
1004ad74:	5e                   	pop    esi
1004ad75:	5f                   	pop    edi
1004ad76:	8b e5                	mov    esp,ebp
1004ad78:	5d                   	pop    ebp
1004ad79:	c3                   	ret
1004ad7a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004ad7d:	53                   	push   ebx
1004ad7e:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
1004ad84:	89 4d fc             	mov    DWORD PTR [ebp-0x4],ecx
1004ad87:	85 c9                	test   ecx,ecx
1004ad89:	0f 84 b9 00 00 00    	je     0x1004ae48
1004ad8f:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004ad94:	68 d8 0c 1b 10       	push   0x101b0cd8
1004ad99:	8b 98 98 00 00 00    	mov    ebx,DWORD PTR [eax+0x98]
1004ad9f:	03 d9                	add    ebx,ecx
1004ada1:	53                   	push   ebx
1004ada2:	e8 f9 fd fb ff       	call   0x1000aba0
1004ada7:	83 c4 08             	add    esp,0x8
1004adaa:	85 c0                	test   eax,eax
1004adac:	74 3d                	je     0x1004adeb
1004adae:	6a 00                	push   0x0
1004adb0:	6a 02                	push   0x2
1004adb2:	68 e4 0c 1b 10       	push   0x101b0ce4
1004adb7:	56                   	push   esi
1004adb8:	e8 53 ea 0c 00       	call   0x10119810
1004adbd:	8b 07                	mov    eax,DWORD PTR [edi]
1004adbf:	83 c4 0c             	add    esp,0xc
1004adc2:	8b cf                	mov    ecx,edi
1004adc4:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1004adcb:	ff 50 08             	call   DWORD PTR [eax+0x8]
1004adce:	51                   	push   ecx
1004adcf:	8b ce                	mov    ecx,esi
1004add1:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1004add8:	c7 47 78 e0 ac 04 10 	mov    DWORD PTR [edi+0x78],0x1004ace0
1004addf:	e8 1c f8 09 00       	call   0x100ea600
1004ade4:	5b                   	pop    ebx
1004ade5:	5e                   	pop    esi
1004ade6:	5f                   	pop    edi
1004ade7:	8b e5                	mov    esp,ebp
1004ade9:	5d                   	pop    ebp
1004adea:	c3                   	ret
1004adeb:	68 04 0d 1b 10       	push   0x101b0d04
1004adf0:	53                   	push   ebx
1004adf1:	e8 aa fd fb ff       	call   0x1000aba0
1004adf6:	83 c4 08             	add    esp,0x8
1004adf9:	85 c0                	test   eax,eax
1004adfb:	74 0b                	je     0x1004ae08
1004adfd:	6a 00                	push   0x0
1004adff:	6a 02                	push   0x2
1004ae01:	68 10 0d 1b 10       	push   0x101b0d10
1004ae06:	eb af                	jmp    0x1004adb7
1004ae08:	68 2c 0d 1b 10       	push   0x101b0d2c
1004ae0d:	53                   	push   ebx
1004ae0e:	e8 8d fd fb ff       	call   0x1000aba0
1004ae13:	83 c4 08             	add    esp,0x8
1004ae16:	85 c0                	test   eax,eax
1004ae18:	74 0b                	je     0x1004ae25
1004ae1a:	6a 00                	push   0x0
1004ae1c:	6a 02                	push   0x2
1004ae1e:	68 38 0d 1b 10       	push   0x101b0d38
1004ae23:	eb 92                	jmp    0x1004adb7
1004ae25:	68 54 0d 1b 10       	push   0x101b0d54
1004ae2a:	53                   	push   ebx
1004ae2b:	e8 70 fd fb ff       	call   0x1000aba0
1004ae30:	83 c4 08             	add    esp,0x8
1004ae33:	85 c0                	test   eax,eax
1004ae35:	74 0e                	je     0x1004ae45
1004ae37:	6a 00                	push   0x0
1004ae39:	6a 02                	push   0x2
1004ae3b:	68 60 0d 1b 10       	push   0x101b0d60
1004ae40:	e9 72 ff ff ff       	jmp    0x1004adb7
1004ae45:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1004ae48:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004ae4d:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004ae53:	03 c1                	add    eax,ecx
1004ae55:	50                   	push   eax
1004ae56:	6a 00                	push   0x0
1004ae58:	e8 33 d7 0c 00       	call   0x10118590
1004ae5d:	8b d8                	mov    ebx,eax
1004ae5f:	83 c4 08             	add    esp,0x8
1004ae62:	85 db                	test   ebx,ebx
1004ae64:	75 17                	jne    0x1004ae7d
1004ae66:	68 d8 0d 1b 10       	push   0x101b0dd8
1004ae6b:	6a 01                	push   0x1
1004ae6d:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1004ae73:	83 c4 08             	add    esp,0x8
1004ae76:	5b                   	pop    ebx
1004ae77:	5e                   	pop    esi
1004ae78:	5f                   	pop    edi
1004ae79:	8b e5                	mov    esp,ebp
1004ae7b:	5d                   	pop    ebp
1004ae7c:	c3                   	ret
1004ae7d:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1004ae80:	8b ce                	mov    ecx,esi
1004ae82:	f3 0f 10 40 08       	movss  xmm0,DWORD PTR [eax+0x8]
1004ae87:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
1004ae8c:	f3 0f 10 40 0c       	movss  xmm0,DWORD PTR [eax+0xc]
1004ae91:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1004ae96:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1004ae9b:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
1004aea0:	8b 06                	mov    eax,DWORD PTR [esi]
1004aea2:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1004aea8:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
1004aead:	85 c0                	test   eax,eax
1004aeaf:	74 0b                	je     0x1004aebc
1004aeb1:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004aeb4:	f3 0f 5c 80 e4 00 00 	subss  xmm0,DWORD PTR [eax+0xe4]
1004aebb:	00 
1004aebc:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1004aec3:	10 
1004aec4:	8d 45 f0             	lea    eax,[ebp-0x10]
1004aec7:	50                   	push   eax
1004aec8:	56                   	push   esi
1004aec9:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
1004aece:	e8 0d f1 0c 00       	call   0x10119fe0
1004aed3:	f3 0f 7e 45 f0       	movq   xmm0,QWORD PTR [ebp-0x10]
1004aed8:	83 c4 08             	add    esp,0x8
1004aedb:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004aede:	66 0f d6 86 18 06 00 	movq   QWORD PTR [esi+0x618],xmm0
1004aee5:	00 
1004aee6:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
1004aee9:	89 86 20 06 00 00    	mov    DWORD PTR [esi+0x620],eax
1004aeef:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1004aef2:	f3 0f 7e 40 50       	movq   xmm0,QWORD PTR [eax+0x50]
1004aef7:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
1004aefc:	8b 40 58             	mov    eax,DWORD PTR [eax+0x58]
1004aeff:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
1004af02:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004af05:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1004af0c:	10 
1004af0d:	66 0f d6 41 2c       	movq   QWORD PTR [ecx+0x2c],xmm0
1004af12:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1004af17:	89 41 34             	mov    DWORD PTR [ecx+0x34],eax
1004af1a:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004af1d:	f3 0f 7e 41 2c       	movq   xmm0,QWORD PTR [ecx+0x2c]
1004af22:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
1004af27:	8b 41 34             	mov    eax,DWORD PTR [ecx+0x34]
1004af2a:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1004af2d:	8b ce                	mov    ecx,esi
1004af2f:	8b 06                	mov    eax,DWORD PTR [esi]
1004af31:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1004af37:	85 c0                	test   eax,eax
1004af39:	74 23                	je     0x1004af5e
1004af3b:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
1004af3e:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004af41:	f3 0f 7e 40 50       	movq   xmm0,QWORD PTR [eax+0x50]
1004af46:	66 0f d6 41 74       	movq   QWORD PTR [ecx+0x74],xmm0
1004af4b:	8b 40 58             	mov    eax,DWORD PTR [eax+0x58]
1004af4e:	89 41 7c             	mov    DWORD PTR [ecx+0x7c],eax
1004af51:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004af54:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
1004af5b:	00 00 00 
1004af5e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004af61:	81 a0 a8 01 00 00 ff 	and    DWORD PTR [eax+0x1a8],0xfffffdff
1004af68:	fd ff ff 
1004af6b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004af6e:	c7 80 a0 00 00 00 01 	mov    DWORD PTR [eax+0xa0],0x1
1004af75:	00 00 00 
1004af78:	c6 86 a4 1e 00 00 00 	mov    BYTE PTR [esi+0x1ea4],0x0
1004af7f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004af82:	8b 88 f0 01 00 00    	mov    ecx,DWORD PTR [eax+0x1f0]
1004af88:	85 c9                	test   ecx,ecx
1004af8a:	74 37                	je     0x1004afc3
1004af8c:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004af91:	6a 64                	push   0x64
1004af93:	6a 00                	push   0x0
1004af95:	83 ec 08             	sub    esp,0x8
1004af98:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004af9e:	03 c1                	add    eax,ecx
1004afa0:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1004afa7:	3f 
1004afa8:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1004afaf:	50                   	push   eax
1004afb0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004afb3:	6a 00                	push   0x0
1004afb5:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1004afbb:	e8 30 1a 0b 00       	call   0x100fc9f0
1004afc0:	83 c4 1c             	add    esp,0x1c
1004afc3:	6a 00                	push   0x0
1004afc5:	68 ff 00 00 00       	push   0xff
1004afca:	83 ec 08             	sub    esp,0x8
1004afcd:	c7 45 e4 00 00 00 00 	mov    DWORD PTR [ebp-0x1c],0x0
1004afd4:	8d 45 e4             	lea    eax,[ebp-0x1c]
1004afd7:	c7 45 e8 00 00 00 00 	mov    DWORD PTR [ebp-0x18],0x0
1004afde:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
1004afe5:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
1004afec:	00 
1004afed:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
1004aff4:	50                   	push   eax
1004aff5:	56                   	push   esi
1004aff6:	e8 05 ec 0c 00       	call   0x10119c00
1004affb:	83 c4 18             	add    esp,0x18
1004affe:	8b ce                	mov    ecx,esi
1004b000:	6a 01                	push   0x1
1004b002:	e8 e9 3f 09 00       	call   0x100deff0
1004b007:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004b00a:	83 a6 00 25 00 00 f6 	and    DWORD PTR [esi+0x2500],0xfffffff6
1004b011:	81 a0 a8 01 00 00 7f 	and    DWORD PTR [eax+0x1a8],0xffffff7f
1004b018:	ff ff ff 
1004b01b:	8b 8f 20 01 00 00    	mov    ecx,DWORD PTR [edi+0x120]
1004b021:	85 c9                	test   ecx,ecx
1004b023:	74 22                	je     0x1004b047
1004b025:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004b02a:	51                   	push   ecx
1004b02b:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1004b032:	6a 03                	push   0x3
1004b034:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004b03a:	57                   	push   edi
1004b03b:	03 c1                	add    eax,ecx
1004b03d:	57                   	push   edi
1004b03e:	50                   	push   eax
1004b03f:	e8 ac 6f 0b 00       	call   0x10101ff0
1004b044:	83 c4 14             	add    esp,0x14
1004b047:	8b 8f 10 01 00 00    	mov    ecx,DWORD PTR [edi+0x110]
1004b04d:	85 c9                	test   ecx,ecx
1004b04f:	74 54                	je     0x1004b0a5
1004b051:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004b054:	f3 0f 10 87 30 01 00 	movss  xmm0,DWORD PTR [edi+0x130]
1004b05b:	00 
1004b05c:	f6 80 a4 01 00 00 02 	test   BYTE PTR [eax+0x1a4],0x2
1004b063:	74 1a                	je     0x1004b07f
1004b065:	0f 2e 05 d0 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a13d0
1004b06c:	9f                   	lahf
1004b06d:	f6 c4 44             	test   ah,0x44
1004b070:	7a 03                	jp     0x1004b075
1004b072:	0f 57 c0             	xorps  xmm0,xmm0
1004b075:	51                   	push   ecx
1004b076:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1004b07b:	6a 01                	push   0x1
1004b07d:	eb 1e                	jmp    0x1004b09d
1004b07f:	0f 2e 05 d0 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a13d0
1004b086:	51                   	push   ecx
1004b087:	9f                   	lahf
1004b088:	f6 c4 44             	test   ah,0x44
1004b08b:	7b 07                	jnp    0x1004b094
1004b08d:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1004b092:	eb 07                	jmp    0x1004b09b
1004b094:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
1004b09b:	6a 00                	push   0x0
1004b09d:	51                   	push   ecx
1004b09e:	8b ce                	mov    ecx,esi
1004b0a0:	e8 1b f5 09 00       	call   0x100ea5c0
1004b0a5:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004b0a8:	5b                   	pop    ebx
1004b0a9:	5e                   	pop    esi
1004b0aa:	5f                   	pop    edi
1004b0ab:	c7 80 9c 01 00 00 00 	mov    DWORD PTR [eax+0x19c],0x0
1004b0b2:	00 00 00 
1004b0b5:	8b e5                	mov    esp,ebp
1004b0b7:	5d                   	pop    ebp
1004b0b8:	c3                   	ret
1004b0b9:	68 e4 0d 1b 10       	push   0x101b0de4
1004b0be:	6a 01                	push   0x1
1004b0c0:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1004b0c6:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004b0c9:	83 c4 08             	add    esp,0x8
1004b0cc:	c7 80 9c 01 00 00 00 	mov    DWORD PTR [eax+0x19c],0x0
1004b0d3:	00 00 00 
1004b0d6:	5f                   	pop    edi
1004b0d7:	8b e5                	mov    esp,ebp
1004b0d9:	5d                   	pop    ebp
1004b0da:	c3                   	ret
