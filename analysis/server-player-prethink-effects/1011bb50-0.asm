
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1011bb50 <.text+0x11ab50>:
1011bb50:	55                   	push   ebp
1011bb51:	8b ec                	mov    ebp,esp
1011bb53:	83 e4 f8             	and    esp,0xfffffff8
1011bb56:	83 ec 10             	sub    esp,0x10
1011bb59:	56                   	push   esi
1011bb5a:	8b f1                	mov    esi,ecx
1011bb5c:	57                   	push   edi
1011bb5d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1011bb63:	85 c0                	test   eax,eax
1011bb65:	0f 84 4b 04 00 00    	je     0x1011bfb6
1011bb6b:	8b 78 04             	mov    edi,DWORD PTR [eax+0x4]
1011bb6e:	f3 0f 10 4f 24       	movss  xmm1,DWORD PTR [edi+0x24]
1011bb73:	f3 0f 10 47 20       	movss  xmm0,DWORD PTR [edi+0x20]
1011bb78:	f3 0f 59 c0          	mulss  xmm0,xmm0
1011bb7c:	f3 0f 59 c9          	mulss  xmm1,xmm1
1011bb80:	f3 0f 58 c1          	addss  xmm0,xmm1
1011bb84:	0f 57 c9             	xorps  xmm1,xmm1
1011bb87:	0f 5a c0             	cvtps2pd xmm0,xmm0
1011bb8a:	66 0f 2e c8          	ucomisd xmm1,xmm0
1011bb8e:	77 06                	ja     0x1011bb96
1011bb90:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
1011bb94:	eb 05                	jmp    0x1011bb9b
1011bb96:	e8 f5 02 05 00       	call   0x1016be90
1011bb9b:	f3 0f 10 3d e0 1e 1a 	movss  xmm7,DWORD PTR ds:0x101a1ee0
1011bba2:	10 
1011bba3:	0f 57 c9             	xorps  xmm1,xmm1
1011bba6:	f3 0f 10 1d a0 1e 1a 	movss  xmm3,DWORD PTR ds:0x101a1ea0
1011bbad:	10 
1011bbae:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
1011bbb2:	0f 2f cf             	comiss xmm1,xmm7
1011bbb5:	76 59                	jbe    0x1011bc10
1011bbb7:	f7 87 a8 01 00 00 00 	test   DWORD PTR [edi+0x1a8],0x44000
1011bbbe:	40 04 00 
1011bbc1:	75 4d                	jne    0x1011bc10
1011bbc3:	f3 0f 10 86 9c 01 00 	movss  xmm0,DWORD PTR [esi+0x19c]
1011bbca:	00 
1011bbcb:	0f 2f d8             	comiss xmm3,xmm0
1011bbce:	76 17                	jbe    0x1011bbe7
1011bbd0:	c7 05 5c 1f 23 10 03 	mov    DWORD PTR ds:0x10231f5c,0x3
1011bbd7:	00 00 00 
1011bbda:	0f 28 c3             	movaps xmm0,xmm3
1011bbdd:	c7 86 9c 01 00 00 00 	mov    DWORD PTR [esi+0x19c],0x40400000
1011bbe4:	00 40 40 
1011bbe7:	80 3d 0a 1f 23 10 00 	cmp    BYTE PTR ds:0x10231f0a,0x0
1011bbee:	75 27                	jne    0x1011bc17
1011bbf0:	0f 5a c0             	cvtps2pd xmm0,xmm0
1011bbf3:	f2 0f 59 05 88 1e 1a 	mulsd  xmm0,QWORD PTR ds:0x101a1e88
1011bbfa:	10 
1011bbfb:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1011bbff:	f3 0f 11 86 9c 01 00 	movss  DWORD PTR [esi+0x19c],xmm0
1011bc06:	00 
1011bc07:	c6 05 0a 1f 23 10 01 	mov    BYTE PTR ds:0x10231f0a,0x1
1011bc0e:	eb 07                	jmp    0x1011bc17
1011bc10:	c6 05 0a 1f 23 10 00 	mov    BYTE PTR ds:0x10231f0a,0x0
1011bc17:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1011bc1d:	f3 0f 10 25 e0 79 1b 	movss  xmm4,DWORD PTR ds:0x101b79e0
1011bc24:	10 
1011bc25:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1011bc28:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x40000
1011bc2f:	00 04 00 
1011bc32:	74 43                	je     0x1011bc77
1011bc34:	0f 2f a6 9c 01 00 00 	comiss xmm4,DWORD PTR [esi+0x19c]
1011bc3b:	76 14                	jbe    0x1011bc51
1011bc3d:	c7 05 5c 1f 23 10 07 	mov    DWORD PTR ds:0x10231f5c,0x7
1011bc44:	00 00 00 
1011bc47:	c7 86 9c 01 00 00 00 	mov    DWORD PTR [esi+0x19c],0x40e00000
1011bc4e:	00 e0 40 
1011bc51:	80 3d 0f 1f 23 10 00 	cmp    BYTE PTR ds:0x10231f0f,0x0
1011bc58:	75 24                	jne    0x1011bc7e
1011bc5a:	c6 05 0f 1f 23 10 01 	mov    BYTE PTR ds:0x10231f0f,0x1
1011bc61:	f3 0f 10 86 9c 01 00 	movss  xmm0,DWORD PTR [esi+0x19c]
1011bc68:	00 
1011bc69:	f3 0f 59 c3          	mulss  xmm0,xmm3
1011bc6d:	f3 0f 11 86 9c 01 00 	movss  DWORD PTR [esi+0x19c],xmm0
1011bc74:	00 
1011bc75:	eb 07                	jmp    0x1011bc7e
1011bc77:	c6 05 0f 1f 23 10 00 	mov    BYTE PTR ds:0x10231f0f,0x0
1011bc7e:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1011bc84:	f3 0f 10 2d 80 13 1a 	movss  xmm5,DWORD PTR ds:0x101a1380
1011bc8b:	10 
1011bc8c:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1011bc8f:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x4000
1011bc96:	40 00 00 
1011bc99:	74 52                	je     0x1011bced
1011bc9b:	80 3d 0e 1f 23 10 00 	cmp    BYTE PTR ds:0x10231f0e,0x0
1011bca2:	75 21                	jne    0x1011bcc5
1011bca4:	c6 05 0e 1f 23 10 01 	mov    BYTE PTR ds:0x10231f0e,0x1
1011bcab:	f3 0f 10 86 9c 01 00 	movss  xmm0,DWORD PTR [esi+0x19c]
1011bcb2:	00 
1011bcb3:	f3 0f 59 05 d8 1d 1a 	mulss  xmm0,DWORD PTR ds:0x101a1dd8
1011bcba:	10 
1011bcbb:	f3 0f 11 86 9c 01 00 	movss  DWORD PTR [esi+0x19c],xmm0
1011bcc2:	00 
1011bcc3:	eb 08                	jmp    0x1011bccd
1011bcc5:	f3 0f 10 86 9c 01 00 	movss  xmm0,DWORD PTR [esi+0x19c]
1011bccc:	00 
1011bccd:	0f 2f cf             	comiss xmm1,xmm7
1011bcd0:	76 22                	jbe    0x1011bcf4
1011bcd2:	0f 2f e8             	comiss xmm5,xmm0
1011bcd5:	76 1d                	jbe    0x1011bcf4
1011bcd7:	c7 05 5c 1f 23 10 02 	mov    DWORD PTR ds:0x10231f5c,0x2
1011bcde:	00 00 00 
1011bce1:	c7 86 9c 01 00 00 00 	mov    DWORD PTR [esi+0x19c],0x40000000
1011bce8:	00 00 40 
1011bceb:	eb 07                	jmp    0x1011bcf4
1011bced:	c6 05 0e 1f 23 10 00 	mov    BYTE PTR ds:0x10231f0e,0x0
1011bcf4:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1011bcfa:	f3 0f 10 15 d8 1e 1a 	movss  xmm2,DWORD PTR ds:0x101a1ed8
1011bd01:	10 
1011bd02:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1011bd05:	f7 80 a8 01 00 00 00 	test   DWORD PTR [eax+0x1a8],0x200
1011bd0c:	02 00 00 
1011bd0f:	75 52                	jne    0x1011bd63
1011bd11:	80 3d 0b 1f 23 10 00 	cmp    BYTE PTR ds:0x10231f0b,0x0
1011bd18:	75 1d                	jne    0x1011bd37
1011bd1a:	c6 05 0b 1f 23 10 01 	mov    BYTE PTR ds:0x10231f0b,0x1
1011bd21:	f3 0f 10 86 9c 01 00 	movss  xmm0,DWORD PTR [esi+0x19c]
1011bd28:	00 
1011bd29:	f3 0f 58 c2          	addss  xmm0,xmm2
1011bd2d:	f3 0f 11 86 9c 01 00 	movss  DWORD PTR [esi+0x19c],xmm0
1011bd34:	00 
1011bd35:	eb 08                	jmp    0x1011bd3f
1011bd37:	f3 0f 10 86 9c 01 00 	movss  xmm0,DWORD PTR [esi+0x19c]
1011bd3e:	00 
1011bd3f:	0f 2f d0             	comiss xmm2,xmm0
1011bd42:	76 14                	jbe    0x1011bd58
1011bd44:	c7 05 5c 1f 23 10 08 	mov    DWORD PTR ds:0x10231f5c,0x8
1011bd4b:	00 00 00 
1011bd4e:	c7 86 9c 01 00 00 00 	mov    DWORD PTR [esi+0x19c],0x41000000
1011bd55:	00 00 41 
1011bd58:	80 3d 0b 1f 23 10 00 	cmp    BYTE PTR ds:0x10231f0b,0x0
1011bd5f:	75 39                	jne    0x1011bd9a
1011bd61:	eb 10                	jmp    0x1011bd73
1011bd63:	80 3d 0b 1f 23 10 00 	cmp    BYTE PTR ds:0x10231f0b,0x0
1011bd6a:	74 07                	je     0x1011bd73
1011bd6c:	c6 05 0b 1f 23 10 00 	mov    BYTE PTR ds:0x10231f0b,0x0
1011bd73:	80 3d 0a 1f 23 10 00 	cmp    BYTE PTR ds:0x10231f0a,0x0
1011bd7a:	75 1e                	jne    0x1011bd9a
1011bd7c:	80 3d 0e 1f 23 10 00 	cmp    BYTE PTR ds:0x10231f0e,0x0
1011bd83:	75 15                	jne    0x1011bd9a
1011bd85:	a1 5c 1f 23 10       	mov    eax,ds:0x10231f5c
1011bd8a:	33 c9                	xor    ecx,ecx
1011bd8c:	38 0d 0f 1f 23 10    	cmp    BYTE PTR ds:0x10231f0f,cl
1011bd92:	0f 44 c1             	cmove  eax,ecx
1011bd95:	a3 5c 1f 23 10       	mov    ds:0x10231f5c,eax
1011bd9a:	83 be 68 01 00 00 0f 	cmp    DWORD PTR [esi+0x168],0xf
1011bda1:	f3 0f 10 35 90 13 1a 	movss  xmm6,DWORD PTR ds:0x101a1390
1011bda8:	10 
1011bda9:	75 12                	jne    0x1011bdbd
1011bdab:	c7 86 9c 01 00 00 00 	mov    DWORD PTR [esi+0x19c],0x40e00000
1011bdb2:	00 e0 40 
1011bdb5:	0f 28 cc             	movaps xmm1,xmm4
1011bdb8:	e9 00 01 00 00       	jmp    0x1011bebd
1011bdbd:	f3 0f 10 8e 9c 01 00 	movss  xmm1,DWORD PTR [esi+0x19c]
1011bdc4:	00 
1011bdc5:	0f 2f f1             	comiss xmm6,xmm1
1011bdc8:	76 1a                	jbe    0x1011bde4
1011bdca:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
1011bdd1:	10 
1011bdd2:	66 0f d6 86 8c 01 00 	movq   QWORD PTR [esi+0x18c],xmm0
1011bdd9:	00 
1011bdda:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
1011bddf:	e9 4f 01 00 00       	jmp    0x1011bf33
1011bde4:	0f 2f ce             	comiss xmm1,xmm6
1011bde7:	72 1a                	jb     0x1011be03
1011bde9:	0f 2f e9             	comiss xmm5,xmm1
1011bdec:	76 15                	jbe    0x1011be03
1011bdee:	f3 0f 10 05 5c b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab65c
1011bdf5:	10 
1011bdf6:	c7 44 24 14 46 08 0f 	mov    DWORD PTR [esp+0x14],0x3c0f0846
1011bdfd:	3c 
1011bdfe:	e9 21 01 00 00       	jmp    0x1011bf24
1011be03:	0f 2f cd             	comiss xmm1,xmm5
1011be06:	72 1a                	jb     0x1011be22
1011be08:	0f 2f d9             	comiss xmm3,xmm1
1011be0b:	76 15                	jbe    0x1011be22
1011be0d:	f3 0f 10 05 54 68 1e 	movss  xmm0,DWORD PTR ds:0x101e6854
1011be14:	10 
1011be15:	c7 44 24 14 4d f3 8e 	mov    DWORD PTR [esp+0x14],0x3c8ef34d
1011be1c:	3c 
1011be1d:	e9 02 01 00 00       	jmp    0x1011bf24
1011be22:	0f 2f cb             	comiss xmm1,xmm3
1011be25:	f3 0f 10 05 b8 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1eb8
1011be2c:	10 
1011be2d:	72 1a                	jb     0x1011be49
1011be2f:	0f 2f c1             	comiss xmm0,xmm1
1011be32:	76 15                	jbe    0x1011be49
1011be34:	f3 0f 10 05 60 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab660
1011be3b:	10 
1011be3c:	c7 44 24 14 70 77 d6 	mov    DWORD PTR [esp+0x14],0x3cd67770
1011be43:	3c 
1011be44:	e9 db 00 00 00       	jmp    0x1011bf24
1011be49:	0f 2f c8             	comiss xmm1,xmm0
1011be4c:	f3 0f 10 05 24 97 1a 	movss  xmm0,DWORD PTR ds:0x101a9724
1011be53:	10 
1011be54:	72 1a                	jb     0x1011be70
1011be56:	0f 2f c1             	comiss xmm0,xmm1
1011be59:	76 15                	jbe    0x1011be70
1011be5b:	f3 0f 10 05 64 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab664
1011be62:	10 
1011be63:	c7 44 24 14 4d f3 0e 	mov    DWORD PTR [esp+0x14],0x3d0ef34d
1011be6a:	3d 
1011be6b:	e9 b4 00 00 00       	jmp    0x1011bf24
1011be70:	0f 2f c8             	comiss xmm1,xmm0
1011be73:	f3 0f 10 05 1c 5e 1a 	movss  xmm0,DWORD PTR ds:0x101a5e1c
1011be7a:	10 
1011be7b:	72 1a                	jb     0x1011be97
1011be7d:	0f 2f c1             	comiss xmm0,xmm1
1011be80:	76 15                	jbe    0x1011be97
1011be82:	f3 0f 10 05 58 68 1e 	movss  xmm0,DWORD PTR ds:0x101e6858
1011be89:	10 
1011be8a:	c7 44 24 14 e3 aa 32 	mov    DWORD PTR [esp+0x14],0x3d32aae3
1011be91:	3d 
1011be92:	e9 8d 00 00 00       	jmp    0x1011bf24
1011be97:	0f 2f c8             	comiss xmm1,xmm0
1011be9a:	72 17                	jb     0x1011beb3
1011be9c:	0f 2f e1             	comiss xmm4,xmm1
1011be9f:	76 12                	jbe    0x1011beb3
1011bea1:	f3 0f 10 05 68 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab668
1011bea8:	10 
1011bea9:	c7 44 24 14 78 62 56 	mov    DWORD PTR [esp+0x14],0x3d566278
1011beb0:	3d 
1011beb1:	eb 71                	jmp    0x1011bf24
1011beb3:	0f 2f cc             	comiss xmm1,xmm4
1011beb6:	72 17                	jb     0x1011becf
1011beb8:	0f 2f d1             	comiss xmm2,xmm1
1011bebb:	76 12                	jbe    0x1011becf
1011bebd:	f3 0f 10 05 5c 68 1e 	movss  xmm0,DWORD PTR ds:0x101e685c
1011bec4:	10 
1011bec5:	c7 44 24 14 91 0f 7a 	mov    DWORD PTR [esp+0x14],0x3d7a0f91
1011becc:	3d 
1011becd:	eb 55                	jmp    0x1011bf24
1011becf:	0f 2f ca             	comiss xmm1,xmm2
1011bed2:	f3 0f 10 05 dc 1e 1a 	movss  xmm0,DWORD PTR ds:0x101a1edc
1011bed9:	10 
1011beda:	72 17                	jb     0x1011bef3
1011bedc:	0f 2f c1             	comiss xmm0,xmm1
1011bedf:	76 12                	jbe    0x1011bef3
1011bee1:	f3 0f 10 05 60 68 1e 	movss  xmm0,DWORD PTR ds:0x101e6860
1011bee8:	10 
1011bee9:	c7 44 24 14 55 de 8e 	mov    DWORD PTR [esp+0x14],0x3d8ede55
1011bef0:	3d 
1011bef1:	eb 31                	jmp    0x1011bf24
1011bef3:	0f 2f c8             	comiss xmm1,xmm0
1011bef6:	72 17                	jb     0x1011bf0f
1011bef8:	0f 2f f9             	comiss xmm7,xmm1
1011befb:	76 12                	jbe    0x1011bf0f
1011befd:	f3 0f 10 05 64 68 1e 	movss  xmm0,DWORD PTR ds:0x101e6864
1011bf04:	10 
1011bf05:	c7 44 24 14 a3 af a0 	mov    DWORD PTR [esp+0x14],0x3da0afa3
1011bf0c:	3d 
1011bf0d:	eb 15                	jmp    0x1011bf24
1011bf0f:	0f 2f cf             	comiss xmm1,xmm7
1011bf12:	72 25                	jb     0x1011bf39
1011bf14:	f3 0f 10 05 6c b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab66c
1011bf1b:	10 
1011bf1c:	c7 44 24 14 f1 80 b2 	mov    DWORD PTR [esp+0x14],0x3db280f1
1011bf23:	3d 
1011bf24:	8b 44 24 14          	mov    eax,DWORD PTR [esp+0x14]
1011bf28:	0f 14 c0             	unpcklps xmm0,xmm0
1011bf2b:	66 0f d6 86 8c 01 00 	movq   QWORD PTR [esi+0x18c],xmm0
1011bf32:	00 
1011bf33:	89 86 94 01 00 00    	mov    DWORD PTR [esi+0x194],eax
1011bf39:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011bf3e:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1011bf42:	0f 2f 86 a0 01 00 00 	comiss xmm0,DWORD PTR [esi+0x1a0]
1011bf49:	76 2c                	jbe    0x1011bf77
1011bf4b:	f3 0f 5c ce          	subss  xmm1,xmm6
1011bf4f:	f3 0f 11 8e 9c 01 00 	movss  DWORD PTR [esi+0x19c],xmm1
1011bf56:	00 
1011bf57:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1011bf5c:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1011bf60:	0f 5a c0             	cvtps2pd xmm0,xmm0
1011bf63:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
1011bf6a:	10 
1011bf6b:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1011bf6f:	f3 0f 11 86 a0 01 00 	movss  DWORD PTR [esi+0x1a0],xmm0
1011bf76:	00 
1011bf77:	0f 57 c0             	xorps  xmm0,xmm0
1011bf7a:	0f 2f c1             	comiss xmm0,xmm1
1011bf7d:	76 0d                	jbe    0x1011bf8c
1011bf7f:	c7 86 9c 01 00 00 00 	mov    DWORD PTR [esi+0x19c],0x0
1011bf86:	00 00 00 
1011bf89:	0f 57 c9             	xorps  xmm1,xmm1
1011bf8c:	66 0f 6e 05 5c 1f 23 	movd   xmm0,DWORD PTR ds:0x10231f5c
1011bf93:	10 
1011bf94:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1011bf97:	0f 2f c1             	comiss xmm0,xmm1
1011bf9a:	76 0b                	jbe    0x1011bfa7
1011bf9c:	f3 0f 11 86 9c 01 00 	movss  DWORD PTR [esi+0x19c],xmm0
1011bfa3:	00 
1011bfa4:	0f 28 c8             	movaps xmm1,xmm0
1011bfa7:	0f 2f cf             	comiss xmm1,xmm7
1011bfaa:	76 0a                	jbe    0x1011bfb6
1011bfac:	c7 86 9c 01 00 00 00 	mov    DWORD PTR [esi+0x19c],0x41200000
1011bfb3:	00 20 41 
1011bfb6:	5f                   	pop    edi
1011bfb7:	5e                   	pop    esi
1011bfb8:	8b e5                	mov    esp,ebp
1011bfba:	5d                   	pop    ebp
1011bfbb:	c3                   	ret
