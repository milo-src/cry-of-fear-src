
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100aad70 <.text+0xa9d70>:
100aad70:	55                   	push   ebp
100aad71:	8b ec                	mov    ebp,esp
100aad73:	83 ec 10             	sub    esp,0x10
100aad76:	56                   	push   esi
100aad77:	57                   	push   edi
100aad78:	83 ec 08             	sub    esp,0x8
100aad7b:	8b f9                	mov    edi,ecx
100aad7d:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
100aad80:	c7 44 24 04 00 00 96 	mov    DWORD PTR [esp+0x4],0x43960000
100aad87:	43 
100aad88:	c7 04 24 00 00 48 43 	mov    DWORD PTR [esp],0x43480000
100aad8f:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100aad95:	f3 0f 10 5e 50       	movss  xmm3,DWORD PTR [esi+0x50]
100aad9a:	f3 0f 10 56 54       	movss  xmm2,DWORD PTR [esi+0x54]
100aad9f:	f3 0f 10 46 58       	movss  xmm0,DWORD PTR [esi+0x58]
100aada4:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100aada7:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
100aadaa:	f3 0f 10 4d fc       	movss  xmm1,DWORD PTR [ebp-0x4]
100aadaf:	83 c1 20             	add    ecx,0x20
100aadb2:	f3 0f 59 d9          	mulss  xmm3,xmm1
100aadb6:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x42c80000
100aadbd:	42 
100aadbe:	f3 0f 59 d1          	mulss  xmm2,xmm1
100aadc2:	c7 04 24 00 00 c8 c2 	mov    DWORD PTR [esp],0xc2c80000
100aadc9:	f3 0f 59 c1          	mulss  xmm0,xmm1
100aadcd:	0f 14 da             	unpcklps xmm3,xmm2
100aadd0:	66 0f d6 19          	movq   QWORD PTR [ecx],xmm3
100aadd4:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
100aadd9:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
100aaddc:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100aaddf:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
100aade2:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100aade8:	d8 46 20             	fadd   DWORD PTR [esi+0x20]
100aadeb:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x42c80000
100aadf2:	42 
100aadf3:	c7 04 24 00 00 c8 c2 	mov    DWORD PTR [esp],0xc2c80000
100aadfa:	d9 5e 20             	fstp   DWORD PTR [esi+0x20]
100aadfd:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
100aae00:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100aae06:	d8 46 24             	fadd   DWORD PTR [esi+0x24]
100aae09:	83 c4 08             	add    esp,0x8
100aae0c:	d9 5e 24             	fstp   DWORD PTR [esi+0x24]
100aae0f:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100aae12:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [eax+0x28]
100aae17:	0f 2f 05 70 13 1a 10 	comiss xmm0,DWORD PTR ds:0x101a1370
100aae1e:	72 0a                	jb     0x100aae2a
100aae20:	f3 0f 58 05 28 1f 1a 	addss  xmm0,DWORD PTR ds:0x101a1f28
100aae27:	10 
100aae28:	eb 08                	jmp    0x100aae32
100aae2a:	f3 0f 5c 05 28 1f 1a 	subss  xmm0,DWORD PTR ds:0x101a1f28
100aae31:	10 
100aae32:	f3 0f 11 40 28       	movss  DWORD PTR [eax+0x28],xmm0
100aae37:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100aae3a:	51                   	push   ecx
100aae3b:	8b cf                	mov    ecx,edi
100aae3d:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100aae44:	c7 80 08 01 00 00 0a 	mov    DWORD PTR [eax+0x108],0xa
100aae4b:	00 00 00 
100aae4e:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100aae51:	c7 80 1c 01 00 00 00 	mov    DWORD PTR [eax+0x11c],0x3f000000
100aae58:	00 00 3f 
100aae5b:	8b 07                	mov    eax,DWORD PTR [edi]
100aae5d:	ff 50 08             	call   DWORD PTR [eax+0x8]
100aae60:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100aae63:	68 70 a9 1c 10       	push   0x101ca970
100aae68:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
100aae6f:	00 00 00 
100aae72:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100aae75:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100aae7b:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100aae81:	68 34 2f 22 10       	push   0x10222f34
100aae86:	68 34 2f 22 10       	push   0x10222f34
100aae8b:	ff 77 04             	push   DWORD PTR [edi+0x4]
100aae8e:	e8 9d f1 06 00       	call   0x1011a030
100aae93:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100aae96:	83 c4 0c             	add    esp,0xc
100aae99:	81 88 18 01 00 00 80 	or     DWORD PTR [eax+0x118],0x80
100aaea0:	00 00 00 
100aaea3:	c7 44 24 04 00 00 c0 	mov    DWORD PTR [esp+0x4],0x3fc00000
100aaeaa:	3f 
100aaeab:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
100aaeb2:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100aaeb8:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100aaebb:	83 c4 08             	add    esp,0x8
100aaebe:	d9 98 fc 01 00 00    	fstp   DWORD PTR [eax+0x1fc]
100aaec4:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100aaec7:	f3 0f 7e 05 34 2f 22 	movq   xmm0,QWORD PTR ds:0x10222f34
100aaece:	10 
100aaecf:	5f                   	pop    edi
100aaed0:	5e                   	pop    esi
100aaed1:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
100aaed6:	a1 3c 2f 22 10       	mov    eax,ds:0x10222f3c
100aaedb:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
100aaede:	8b e5                	mov    esp,ebp
100aaee0:	5d                   	pop    ebp
100aaee1:	c3                   	ret
