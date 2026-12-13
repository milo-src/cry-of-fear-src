
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003cbc0 <.text+0x3bbc0>:
1003cbc0:	55                   	push   ebp
1003cbc1:	8b ec                	mov    ebp,esp
1003cbc3:	83 ec 0c             	sub    esp,0xc
1003cbc6:	56                   	push   esi
1003cbc7:	8b f1                	mov    esi,ecx
1003cbc9:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
1003cbcc:	57                   	push   edi
1003cbcd:	8b 01                	mov    eax,DWORD PTR [ecx]
1003cbcf:	83 e8 01             	sub    eax,0x1
1003cbd2:	0f 84 9f 01 00 00    	je     0x1003cd77
1003cbd8:	83 e8 01             	sub    eax,0x1
1003cbdb:	0f 84 06 01 00 00    	je     0x1003cce7
1003cbe1:	83 e8 01             	sub    eax,0x1
1003cbe4:	74 10                	je     0x1003cbf6
1003cbe6:	51                   	push   ecx
1003cbe7:	8b ce                	mov    ecx,esi
1003cbe9:	e8 22 27 08 00       	call   0x100bf310
1003cbee:	5f                   	pop    edi
1003cbef:	5e                   	pop    esi
1003cbf0:	8b e5                	mov    esp,ebp
1003cbf2:	5d                   	pop    ebp
1003cbf3:	c2 04 00             	ret    0x4
1003cbf6:	f3 0f 2c 05 14 68 22 	cvttss2si eax,DWORD PTR ds:0x10226814
1003cbfd:	10 
1003cbfe:	6a 00                	push   0x0
1003cc00:	6a 00                	push   0x0
1003cc02:	6a 04                	push   0x4
1003cc04:	50                   	push   eax
1003cc05:	51                   	push   ecx
1003cc06:	8b ce                	mov    ecx,esi
1003cc08:	c7 04 24 00 00 5c 42 	mov    DWORD PTR [esp],0x425c0000
1003cc0f:	e8 3c ad 04 00       	call   0x10087950
1003cc14:	8b f8                	mov    edi,eax
1003cc16:	85 ff                	test   edi,edi
1003cc18:	0f 84 cf 01 00 00    	je     0x1003cded
1003cc1e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003cc21:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
1003cc28:	74 60                	je     0x1003cc8a
1003cc2a:	f3 0f 10 1d 1c 1f 1a 	movss  xmm3,DWORD PTR ds:0x101a1f1c
1003cc31:	10 
1003cc32:	c7 40 68 00 00 a0 40 	mov    DWORD PTR [eax+0x68],0x40a00000
1003cc39:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003cc3e:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1003cc41:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
1003cc46:	f3 0f 10 61 20       	movss  xmm4,DWORD PTR [ecx+0x20]
1003cc4b:	f3 0f 10 48 30       	movss  xmm1,DWORD PTR [eax+0x30]
1003cc50:	f3 0f 59 c3          	mulss  xmm0,xmm3
1003cc54:	f3 0f 5c e0          	subss  xmm4,xmm0
1003cc58:	f3 0f 10 40 2c       	movss  xmm0,DWORD PTR [eax+0x2c]
1003cc5d:	f3 0f 10 51 24       	movss  xmm2,DWORD PTR [ecx+0x24]
1003cc62:	f3 0f 59 c3          	mulss  xmm0,xmm3
1003cc66:	f3 0f 59 cb          	mulss  xmm1,xmm3
1003cc6a:	f3 0f 5c d0          	subss  xmm2,xmm0
1003cc6e:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
1003cc73:	f3 0f 5c c1          	subss  xmm0,xmm1
1003cc77:	0f 14 e2             	unpcklps xmm4,xmm2
1003cc7a:	66 0f d6 61 20       	movq   QWORD PTR [ecx+0x20],xmm4
1003cc7f:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1003cc84:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1003cc87:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1003cc8a:	8b 07                	mov    eax,DWORD PTR [edi]
1003cc8c:	8b cf                	mov    ecx,edi
1003cc8e:	ff 50 50             	call   DWORD PTR [eax+0x50]
1003cc91:	85 c0                	test   eax,eax
1003cc93:	74 2f                	je     0x1003ccc4
1003cc95:	8b 07                	mov    eax,DWORD PTR [edi]
1003cc97:	8b cf                	mov    ecx,edi
1003cc99:	ff 50 50             	call   DWORD PTR [eax+0x50]
1003cc9c:	83 f8 01             	cmp    eax,0x1
1003cc9f:	74 23                	je     0x1003ccc4
1003cca1:	6a 05                	push   0x5
1003cca3:	6a fb                	push   0xfffffffb
1003cca5:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003ccab:	6a 03                	push   0x3
1003ccad:	6a 00                	push   0x0
1003ccaf:	8d 78 64             	lea    edi,[eax+0x64]
1003ccb2:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003ccb8:	8b 0c 85 bc 22 21 10 	mov    ecx,DWORD PTR [eax*4+0x102122bc]
1003ccbf:	e9 47 01 00 00       	jmp    0x1003ce0b
1003ccc4:	6a 05                	push   0x5
1003ccc6:	6a fb                	push   0xfffffffb
1003ccc8:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003ccce:	6a 01                	push   0x1
1003ccd0:	6a 00                	push   0x0
1003ccd2:	8d 78 3c             	lea    edi,[eax+0x3c]
1003ccd5:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003ccdb:	8b 0c 85 d0 22 21 10 	mov    ecx,DWORD PTR [eax*4+0x102122d0]
1003cce2:	e9 24 01 00 00       	jmp    0x1003ce0b
1003cce7:	f3 0f 2c 05 10 68 22 	cvttss2si eax,DWORD PTR ds:0x10226810
1003ccee:	10 
1003ccef:	6a 00                	push   0x0
1003ccf1:	6a 00                	push   0x0
1003ccf3:	6a 04                	push   0x4
1003ccf5:	50                   	push   eax
1003ccf6:	51                   	push   ecx
1003ccf7:	8b ce                	mov    ecx,esi
1003ccf9:	c7 04 24 00 00 5c 42 	mov    DWORD PTR [esp],0x425c0000
1003cd00:	e8 4b ac 04 00       	call   0x10087950
1003cd05:	8b f8                	mov    edi,eax
1003cd07:	85 ff                	test   edi,edi
1003cd09:	0f 84 de 00 00 00    	je     0x1003cded
1003cd0f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003cd12:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
1003cd19:	0f 84 6b ff ff ff    	je     0x1003cc8a
1003cd1f:	f3 0f 10 0d 1c 1f 1a 	movss  xmm1,DWORD PTR ds:0x101a1f1c
1003cd26:	10 
1003cd27:	c7 40 70 00 00 90 41 	mov    DWORD PTR [eax+0x70],0x41900000
1003cd2e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003cd31:	c7 40 68 00 00 a0 40 	mov    DWORD PTR [eax+0x68],0x40a00000
1003cd38:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003cd3d:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1003cd40:	f3 0f 10 58 40       	movss  xmm3,DWORD PTR [eax+0x40]
1003cd45:	f3 0f 10 50 44       	movss  xmm2,DWORD PTR [eax+0x44]
1003cd4a:	f3 0f 10 40 48       	movss  xmm0,DWORD PTR [eax+0x48]
1003cd4f:	f3 0f 59 d9          	mulss  xmm3,xmm1
1003cd53:	f3 0f 59 d1          	mulss  xmm2,xmm1
1003cd57:	f3 0f 58 59 20       	addss  xmm3,DWORD PTR [ecx+0x20]
1003cd5c:	f3 0f 59 c1          	mulss  xmm0,xmm1
1003cd60:	f3 0f 58 51 24       	addss  xmm2,DWORD PTR [ecx+0x24]
1003cd65:	f3 0f 58 41 28       	addss  xmm0,DWORD PTR [ecx+0x28]
1003cd6a:	0f 14 da             	unpcklps xmm3,xmm2
1003cd6d:	66 0f d6 59 20       	movq   QWORD PTR [ecx+0x20],xmm3
1003cd72:	e9 08 ff ff ff       	jmp    0x1003cc7f
1003cd77:	f3 0f 2c 05 10 68 22 	cvttss2si eax,DWORD PTR ds:0x10226810
1003cd7e:	10 
1003cd7f:	6a 00                	push   0x0
1003cd81:	6a 00                	push   0x0
1003cd83:	6a 04                	push   0x4
1003cd85:	50                   	push   eax
1003cd86:	51                   	push   ecx
1003cd87:	8b ce                	mov    ecx,esi
1003cd89:	c7 04 24 00 00 5c 42 	mov    DWORD PTR [esp],0x425c0000
1003cd90:	e8 bb ab 04 00       	call   0x10087950
1003cd95:	8b f8                	mov    edi,eax
1003cd97:	85 ff                	test   edi,edi
1003cd99:	74 52                	je     0x1003cded
1003cd9b:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003cd9e:	f6 80 a8 01 00 00 28 	test   BYTE PTR [eax+0x1a8],0x28
1003cda5:	0f 84 df fe ff ff    	je     0x1003cc8a
1003cdab:	f3 0f 10 1d 1c 1f 1a 	movss  xmm3,DWORD PTR ds:0x101a1f1c
1003cdb2:	10 
1003cdb3:	c7 40 70 00 00 90 c1 	mov    DWORD PTR [eax+0x70],0xc1900000
1003cdba:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1003cdbd:	c7 40 68 00 00 a0 40 	mov    DWORD PTR [eax+0x68],0x40a00000
1003cdc4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003cdc9:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1003cdcc:	f3 0f 10 40 40       	movss  xmm0,DWORD PTR [eax+0x40]
1003cdd1:	f3 0f 10 61 20       	movss  xmm4,DWORD PTR [ecx+0x20]
1003cdd6:	f3 0f 10 48 48       	movss  xmm1,DWORD PTR [eax+0x48]
1003cddb:	f3 0f 59 c3          	mulss  xmm0,xmm3
1003cddf:	f3 0f 5c e0          	subss  xmm4,xmm0
1003cde3:	f3 0f 10 40 44       	movss  xmm0,DWORD PTR [eax+0x44]
1003cde8:	e9 70 fe ff ff       	jmp    0x1003cc5d
1003cded:	6a 05                	push   0x5
1003cdef:	6a fb                	push   0xfffffffb
1003cdf1:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003cdf7:	6a 00                	push   0x0
1003cdf9:	6a 00                	push   0x0
1003cdfb:	8d 78 64             	lea    edi,[eax+0x64]
1003cdfe:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003ce04:	8b 0c 85 cc 22 21 10 	mov    ecx,DWORD PTR [eax*4+0x102122cc]
1003ce0b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003ce0e:	83 c4 10             	add    esp,0x10
1003ce11:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
1003ce17:	57                   	push   edi
1003ce18:	6a 00                	push   0x0
1003ce1a:	83 ec 08             	sub    esp,0x8
1003ce1d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003ce24:	3f 
1003ce25:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003ce2c:	51                   	push   ecx
1003ce2d:	6a 01                	push   0x1
1003ce2f:	50                   	push   eax
1003ce30:	e8 bb fb 0b 00       	call   0x100fc9f0
1003ce35:	6a 01                	push   0x1
1003ce37:	6a 00                	push   0x0
1003ce39:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
1003ce3f:	83 c4 24             	add    esp,0x24
1003ce42:	85 c0                	test   eax,eax
1003ce44:	74 07                	je     0x1003ce4d
1003ce46:	8b ce                	mov    ecx,esi
1003ce48:	e8 73 fc ff ff       	call   0x1003cac0
1003ce4d:	5f                   	pop    edi
1003ce4e:	5e                   	pop    esi
1003ce4f:	8b e5                	mov    esp,ebp
1003ce51:	5d                   	pop    ebp
1003ce52:	c2 04 00             	ret    0x4
