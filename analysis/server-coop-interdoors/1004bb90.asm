
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1004bb90 <.text+0x4ab90>:
1004bb90:	55                   	push   ebp
1004bb91:	8b ec                	mov    ebp,esp
1004bb93:	83 ec 0c             	sub    esp,0xc
1004bb96:	56                   	push   esi
1004bb97:	8b f1                	mov    esi,ecx
1004bb99:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1004bb9c:	8b 88 9c 01 00 00    	mov    ecx,DWORD PTR [eax+0x19c]
1004bba2:	85 c9                	test   ecx,ecx
1004bba4:	0f 84 8a 02 00 00    	je     0x1004be34
1004bbaa:	8b 49 7c             	mov    ecx,DWORD PTR [ecx+0x7c]
1004bbad:	85 c9                	test   ecx,ecx
1004bbaf:	0f 84 7f 02 00 00    	je     0x1004be34
1004bbb5:	57                   	push   edi
1004bbb6:	ff 71 04             	push   DWORD PTR [ecx+0x4]
1004bbb9:	e8 22 6a fc ff       	call   0x100125e0
1004bbbe:	8b f8                	mov    edi,eax
1004bbc0:	83 c4 04             	add    esp,0x4
1004bbc3:	85 ff                	test   edi,edi
1004bbc5:	0f 84 63 02 00 00    	je     0x1004be2e
1004bbcb:	68 ac 11 1b 10       	push   0x101b11ac
1004bbd0:	8b ce                	mov    ecx,esi
1004bbd2:	c6 87 a4 1e 00 00 01 	mov    BYTE PTR [edi+0x1ea4],0x1
1004bbd9:	e8 f2 fb ff ff       	call   0x1004b7d0
1004bbde:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004bbe1:	83 c1 50             	add    ecx,0x50
1004bbe4:	51                   	push   ecx
1004bbe5:	e8 36 d7 0c 00       	call   0x10119320
1004bbea:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004bbef:	83 c4 04             	add    esp,0x4
1004bbf2:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004bbf5:	f3 0f 10 15 e4 1e 1a 	movss  xmm2,DWORD PTR ds:0x101a1ee4
1004bbfc:	10 
1004bbfd:	f3 0f 10 40 2c       	movss  xmm0,DWORD PTR [eax+0x2c]
1004bc02:	f3 0f 10 61 0c       	movss  xmm4,DWORD PTR [ecx+0xc]
1004bc07:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
1004bc0c:	f3 0f 10 59 10       	movss  xmm3,DWORD PTR [ecx+0x10]
1004bc11:	f3 0f 59 c2          	mulss  xmm0,xmm2
1004bc15:	f3 0f 59 ca          	mulss  xmm1,xmm2
1004bc19:	f3 0f 5c e0          	subss  xmm4,xmm0
1004bc1d:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [eax+0x30]
1004bc22:	8b 86 0c 01 00 00    	mov    eax,DWORD PTR [esi+0x10c]
1004bc28:	f3 0f 59 c2          	mulss  xmm0,xmm2
1004bc2c:	f3 0f 5c d8          	subss  xmm3,xmm0
1004bc30:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
1004bc35:	f3 0f 11 65 f8       	movss  DWORD PTR [ebp-0x8],xmm4
1004bc3a:	f3 0f 5c c1          	subss  xmm0,xmm1
1004bc3e:	f3 0f 11 5d fc       	movss  DWORD PTR [ebp-0x4],xmm3
1004bc43:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1004bc48:	85 c0                	test   eax,eax
1004bc4a:	75 2c                	jne    0x1004bc78
1004bc4c:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1004bc52:	8d 41 50             	lea    eax,[ecx+0x50]
1004bc55:	50                   	push   eax
1004bc56:	8d 45 f4             	lea    eax,[ebp-0xc]
1004bc59:	50                   	push   eax
1004bc5a:	68 b8 11 1b 10       	push   0x101b11b8
1004bc5f:	e8 ec bc fc ff       	call   0x10017950
1004bc64:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004bc67:	83 c4 10             	add    esp,0x10
1004bc6a:	89 86 0c 01 00 00    	mov    DWORD PTR [esi+0x10c],eax
1004bc70:	85 c0                	test   eax,eax
1004bc72:	0f 84 c4 00 00 00    	je     0x1004bd3c
1004bc78:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1004bc7b:	68 64 84 1a 10       	push   0x101a8464
1004bc80:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1004bc86:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1004bc8c:	8d 45 f4             	lea    eax,[ebp-0xc]
1004bc8f:	50                   	push   eax
1004bc90:	ff b6 0c 01 00 00    	push   DWORD PTR [esi+0x10c]
1004bc96:	e8 45 e3 0c 00       	call   0x10119fe0
1004bc9b:	8b 86 0c 01 00 00    	mov    eax,DWORD PTR [esi+0x10c]
1004bca1:	83 c4 10             	add    esp,0x10
1004bca4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1004bca7:	68 c4 11 1b 10       	push   0x101b11c4
1004bcac:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1004bcb1:	f3 0f 58 05 30 16 1b 	addss  xmm0,DWORD PTR ds:0x101b1630
1004bcb8:	10 
1004bcb9:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
1004bcbe:	8b 86 0c 01 00 00    	mov    eax,DWORD PTR [esi+0x10c]
1004bcc4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1004bcc7:	c6 80 40 01 00 00 7f 	mov    BYTE PTR [eax+0x140],0x7f
1004bcce:	8b 86 0c 01 00 00    	mov    eax,DWORD PTR [esi+0x10c]
1004bcd4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1004bcd7:	c6 80 41 01 00 00 7f 	mov    BYTE PTR [eax+0x141],0x7f
1004bcde:	8b 86 0c 01 00 00    	mov    eax,DWORD PTR [esi+0x10c]
1004bce4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1004bce7:	c6 80 42 01 00 00 7f 	mov    BYTE PTR [eax+0x142],0x7f
1004bcee:	8b 86 0c 01 00 00    	mov    eax,DWORD PTR [esi+0x10c]
1004bcf4:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1004bcf7:	c6 80 43 01 00 00 7f 	mov    BYTE PTR [eax+0x143],0x7f
1004bcfe:	8b 86 0c 01 00 00    	mov    eax,DWORD PTR [esi+0x10c]
1004bd04:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1004bd0b:	10 
1004bd0c:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1004bd0f:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
1004bd14:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1004bd19:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
1004bd1c:	8b 86 0c 01 00 00    	mov    eax,DWORD PTR [esi+0x10c]
1004bd22:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1004bd25:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1004bd28:	8b 42 54             	mov    eax,DWORD PTR [edx+0x54]
1004bd2b:	89 41 54             	mov    DWORD PTR [ecx+0x54],eax
1004bd2e:	8b 8e 0c 01 00 00    	mov    ecx,DWORD PTR [esi+0x10c]
1004bd34:	e8 87 63 07 00       	call   0x100c20c0
1004bd39:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004bd3c:	8b 89 ec 01 00 00    	mov    ecx,DWORD PTR [ecx+0x1ec]
1004bd42:	85 c9                	test   ecx,ecx
1004bd44:	74 37                	je     0x1004bd7d
1004bd46:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004bd4b:	6a 64                	push   0x64
1004bd4d:	6a 00                	push   0x0
1004bd4f:	83 ec 08             	sub    esp,0x8
1004bd52:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004bd58:	03 c1                	add    eax,ecx
1004bd5a:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1004bd61:	3f 
1004bd62:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1004bd69:	50                   	push   eax
1004bd6a:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004bd6d:	6a 00                	push   0x0
1004bd6f:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1004bd75:	e8 76 0c 0b 00       	call   0x100fc9f0
1004bd7a:	83 c4 1c             	add    esp,0x1c
1004bd7d:	6a 00                	push   0x0
1004bd7f:	8b cf                	mov    ecx,edi
1004bd81:	e8 6a 32 09 00       	call   0x100deff0
1004bd86:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004bd89:	83 8f 00 25 00 00 09 	or     DWORD PTR [edi+0x2500],0x9
1004bd90:	81 88 a8 01 00 00 80 	or     DWORD PTR [eax+0x1a8],0x80
1004bd97:	00 00 00 
1004bd9a:	83 bf 10 23 00 00 00 	cmp    DWORD PTR [edi+0x2310],0x0
1004bda1:	74 5e                	je     0x1004be01
1004bda3:	80 be 08 01 00 00 00 	cmp    BYTE PTR [esi+0x108],0x0
1004bdaa:	74 32                	je     0x1004bdde
1004bdac:	f3 0f 10 86 2c 01 00 	movss  xmm0,DWORD PTR [esi+0x12c]
1004bdb3:	00 
1004bdb4:	0f 2e 05 d0 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a13d0
1004bdbb:	9f                   	lahf
1004bdbc:	f6 c4 44             	test   ah,0x44
1004bdbf:	7a 08                	jp     0x1004bdc9
1004bdc1:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
1004bdc8:	10 
1004bdc9:	51                   	push   ecx
1004bdca:	8b cf                	mov    ecx,edi
1004bdcc:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1004bdd1:	e8 2a e8 09 00       	call   0x100ea600
1004bdd6:	8b 86 10 01 00 00    	mov    eax,DWORD PTR [esi+0x110]
1004bddc:	eb 2d                	jmp    0x1004be0b
1004bdde:	83 be 10 01 00 00 00 	cmp    DWORD PTR [esi+0x110],0x0
1004bde5:	74 2a                	je     0x1004be11
1004bde7:	f3 0f 10 86 2c 01 00 	movss  xmm0,DWORD PTR [esi+0x12c]
1004bdee:	00 
1004bdef:	0f 2e 05 d0 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a13d0
1004bdf6:	9f                   	lahf
1004bdf7:	f6 c4 44             	test   ah,0x44
1004bdfa:	7a cd                	jp     0x1004bdc9
1004bdfc:	0f 57 c0             	xorps  xmm0,xmm0
1004bdff:	eb c8                	jmp    0x1004bdc9
1004be01:	8b 86 10 01 00 00    	mov    eax,DWORD PTR [esi+0x110]
1004be07:	85 c0                	test   eax,eax
1004be09:	74 06                	je     0x1004be11
1004be0b:	89 87 10 23 00 00    	mov    DWORD PTR [edi+0x2310],eax
1004be11:	8b ce                	mov    ecx,esi
1004be13:	e8 38 fa ff ff       	call   0x1004b850
1004be18:	8b 06                	mov    eax,DWORD PTR [esi]
1004be1a:	51                   	push   ecx
1004be1b:	8b ce                	mov    ecx,esi
1004be1d:	c7 04 24 00 00 40 40 	mov    DWORD PTR [esp],0x40400000
1004be24:	ff 50 08             	call   DWORD PTR [eax+0x8]
1004be27:	c7 46 78 10 ad 04 10 	mov    DWORD PTR [esi+0x78],0x1004ad10
1004be2e:	5f                   	pop    edi
1004be2f:	5e                   	pop    esi
1004be30:	8b e5                	mov    esp,ebp
1004be32:	5d                   	pop    ebp
1004be33:	c3                   	ret
1004be34:	c7 80 9c 01 00 00 00 	mov    DWORD PTR [eax+0x19c],0x0
1004be3b:	00 00 00 
1004be3e:	5e                   	pop    esi
1004be3f:	8b e5                	mov    esp,ebp
1004be41:	5d                   	pop    ebp
1004be42:	c3                   	ret
