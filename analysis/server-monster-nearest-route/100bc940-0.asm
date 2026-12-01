
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100bc940 <.text+0xbb940>:
100bc940:	55                   	push   ebp
100bc941:	8b ec                	mov    ebp,esp
100bc943:	83 e4 f8             	and    esp,0xfffffff8
100bc946:	f3 0f 10 45 24       	movss  xmm0,DWORD PTR [ebp+0x24]
100bc94b:	83 ec 5c             	sub    esp,0x5c
100bc94e:	0f 2e 05 70 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1370
100bc955:	53                   	push   ebx
100bc956:	56                   	push   esi
100bc957:	57                   	push   edi
100bc958:	8b d9                	mov    ebx,ecx
100bc95a:	9f                   	lahf
100bc95b:	f6 c4 44             	test   ah,0x44
100bc95e:	7a 0d                	jp     0x100bc96d
100bc960:	f3 0f 10 05 20 5e 1a 	movss  xmm0,DWORD PTR ds:0x101a5e20
100bc967:	10 
100bc968:	f3 0f 11 45 24       	movss  DWORD PTR [ebp+0x24],xmm0
100bc96d:	0f 5a c8             	cvtps2pd xmm1,xmm0
100bc970:	f3 0f 10 45 20       	movss  xmm0,DWORD PTR [ebp+0x20]
100bc975:	f2 0f 59 0d 48 1e 1a 	mulsd  xmm1,QWORD PTR ds:0x101a1e48
100bc97c:	10 
100bc97d:	0f 5a c0             	cvtps2pd xmm0,xmm0
100bc980:	66 0f 2f c1          	comisd xmm0,xmm1
100bc984:	76 09                	jbe    0x100bc98f
100bc986:	66 0f 5a c1          	cvtpd2ps xmm0,xmm1
100bc98a:	f3 0f 11 45 20       	movss  DWORD PTR [ebp+0x20],xmm0
100bc98f:	83 3d b0 38 22 10 00 	cmp    DWORD PTR ds:0x102238b0,0x0
100bc996:	0f 84 fd 01 00 00    	je     0x100bcb99
100bc99c:	83 3d b4 38 22 10 00 	cmp    DWORD PTR ds:0x102238b4,0x0
100bc9a3:	0f 84 f0 01 00 00    	je     0x100bcb99
100bc9a9:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100bc9ac:	b9 b0 38 22 10       	mov    ecx,0x102238b0
100bc9b1:	53                   	push   ebx
100bc9b2:	83 c0 08             	add    eax,0x8
100bc9b5:	50                   	push   eax
100bc9b6:	e8 75 0b 01 00       	call   0x100cd530
100bc9bb:	8b f0                	mov    esi,eax
100bc9bd:	b9 b0 38 22 10       	mov    ecx,0x102238b0
100bc9c2:	53                   	push   ebx
100bc9c3:	89 74 24 14          	mov    DWORD PTR [esp+0x14],esi
100bc9c7:	e8 84 14 01 00       	call   0x100cde50
100bc9cc:	89 44 24 14          	mov    DWORD PTR [esp+0x14],eax
100bc9d0:	83 fe ff             	cmp    esi,0xffffffff
100bc9d3:	75 2c                	jne    0x100bca01
100bc9d5:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100bc9da:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100bc9dd:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100bc9e3:	03 01                	add    eax,DWORD PTR [ecx]
100bc9e5:	50                   	push   eax
100bc9e6:	68 f4 4f 1d 10       	push   0x101d4ff4
100bc9eb:	6a 02                	push   0x2
100bc9ed:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100bc9f3:	83 c4 0c             	add    esp,0xc
100bc9f6:	33 c0                	xor    eax,eax
100bc9f8:	5f                   	pop    edi
100bc9f9:	5e                   	pop    esi
100bc9fa:	5b                   	pop    ebx
100bc9fb:	8b e5                	mov    esp,ebp
100bc9fd:	5d                   	pop    ebp
100bc9fe:	c2 20 00             	ret    0x20
100bca01:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
100bca06:	33 ff                	xor    edi,edi
100bca08:	f3 0f 58 45 14       	addss  xmm0,DWORD PTR [ebp+0x14]
100bca0d:	8b 0d c8 38 22 10    	mov    ecx,DWORD PTR ds:0x102238c8
100bca13:	f3 0f 11 44 24 18    	movss  DWORD PTR [esp+0x18],xmm0
100bca19:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
100bca1e:	f3 0f 58 45 18       	addss  xmm0,DWORD PTR [ebp+0x18]
100bca23:	f3 0f 11 44 24 1c    	movss  DWORD PTR [esp+0x1c],xmm0
100bca29:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
100bca2e:	f3 0f 58 45 1c       	addss  xmm0,DWORD PTR [ebp+0x1c]
100bca33:	f3 0f 11 44 24 20    	movss  DWORD PTR [esp+0x20],xmm0
100bca39:	85 c9                	test   ecx,ecx
100bca3b:	0f 8e 68 01 00 00    	jle    0x100bcba9
100bca41:	a1 78 59 22 10       	mov    eax,ds:0x10225978
100bca46:	03 c7                	add    eax,edi
100bca48:	99                   	cdq
100bca49:	f7 f9                	idiv   ecx
100bca4b:	6a 00                	push   0x0
100bca4d:	ff 74 24 18          	push   DWORD PTR [esp+0x18]
100bca51:	6b f2 58             	imul   esi,edx,0x58
100bca54:	b9 b0 38 22 10       	mov    ecx,0x102238b0
100bca59:	52                   	push   edx
100bca5a:	ff 74 24 1c          	push   DWORD PTR [esp+0x1c]
100bca5e:	8d 42 01             	lea    eax,[edx+0x1]
100bca61:	a3 78 59 22 10       	mov    ds:0x10225978,eax
100bca66:	03 35 bc 38 22 10    	add    esi,DWORD PTR ds:0x102238bc
100bca6c:	e8 bf 1d 01 00       	call   0x100ce830
100bca71:	3b 44 24 10          	cmp    eax,DWORD PTR [esp+0x10]
100bca75:	0f 84 e1 00 00 00    	je     0x100bcb5c
100bca7b:	f3 0f 10 4d 0c       	movss  xmm1,DWORD PTR [ebp+0xc]
100bca80:	f3 0f 5c 4e 04       	subss  xmm1,DWORD PTR [esi+0x4]
100bca85:	f3 0f 10 55 08       	movss  xmm2,DWORD PTR [ebp+0x8]
100bca8a:	f3 0f 5c 16          	subss  xmm2,DWORD PTR [esi]
100bca8e:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
100bca93:	f3 0f 5c 46 08       	subss  xmm0,DWORD PTR [esi+0x8]
100bca98:	f3 0f 59 c9          	mulss  xmm1,xmm1
100bca9c:	f3 0f 59 d2          	mulss  xmm2,xmm2
100bcaa0:	f3 0f 59 c0          	mulss  xmm0,xmm0
100bcaa4:	f3 0f 58 ca          	addss  xmm1,xmm2
100bcaa8:	f3 0f 58 c8          	addss  xmm1,xmm0
100bcaac:	0f 5a c1             	cvtps2pd xmm0,xmm1
100bcaaf:	0f 57 c9             	xorps  xmm1,xmm1
100bcab2:	66 0f 2e c8          	ucomisd xmm1,xmm0
100bcab6:	77 06                	ja     0x100bcabe
100bcab8:	f2 0f 51 c0          	sqrtsd xmm0,xmm0
100bcabc:	eb 05                	jmp    0x100bcac3
100bcabe:	e8 cd f3 0a 00       	call   0x1016be90
100bcac3:	0f 57 c9             	xorps  xmm1,xmm1
100bcac6:	f2 0f 5a c8          	cvtsd2ss xmm1,xmm0
100bcaca:	0f 2f 4d 20          	comiss xmm1,DWORD PTR [ebp+0x20]
100bcace:	0f 86 88 00 00 00    	jbe    0x100bcb5c
100bcad4:	f3 0f 10 45 24       	movss  xmm0,DWORD PTR [ebp+0x24]
100bcad9:	0f 2f c1             	comiss xmm0,xmm1
100bcadc:	76 7e                	jbe    0x100bcb5c
100bcade:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
100bcae1:	8b 88 0c 02 00 00    	mov    ecx,DWORD PTR [eax+0x20c]
100bcae7:	f3 0f 10 90 7c 01 00 	movss  xmm2,DWORD PTR [eax+0x17c]
100bcaee:	00 
100bcaef:	f3 0f 10 88 80 01 00 	movss  xmm1,DWORD PTR [eax+0x180]
100bcaf6:	00 
100bcaf7:	f3 0f 10 80 78 01 00 	movss  xmm0,DWORD PTR [eax+0x178]
100bcafe:	00 
100bcaff:	8d 44 24 30          	lea    eax,[esp+0x30]
100bcb03:	f3 0f 58 56 04       	addss  xmm2,DWORD PTR [esi+0x4]
100bcb08:	f3 0f 58 4e 08       	addss  xmm1,DWORD PTR [esi+0x8]
100bcb0d:	f3 0f 58 06          	addss  xmm0,DWORD PTR [esi]
100bcb11:	50                   	push   eax
100bcb12:	51                   	push   ecx
100bcb13:	6a 01                	push   0x1
100bcb15:	8d 44 24 24          	lea    eax,[esp+0x24]
100bcb19:	f3 0f 11 54 24 34    	movss  DWORD PTR [esp+0x34],xmm2
100bcb1f:	50                   	push   eax
100bcb20:	8d 44 24 34          	lea    eax,[esp+0x34]
100bcb24:	f3 0f 11 44 24 34    	movss  DWORD PTR [esp+0x34],xmm0
100bcb2a:	50                   	push   eax
100bcb2b:	f3 0f 11 4c 24 40    	movss  DWORD PTR [esp+0x40],xmm1
100bcb31:	e8 ca dc 05 00       	call   0x1011a800
100bcb36:	f3 0f 10 44 24 54    	movss  xmm0,DWORD PTR [esp+0x54]
100bcb3c:	83 c4 14             	add    esp,0x14
100bcb3f:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
100bcb46:	9f                   	lahf
100bcb47:	f6 c4 44             	test   ah,0x44
100bcb4a:	7a 10                	jp     0x100bcb5c
100bcb4c:	6a 00                	push   0x0
100bcb4e:	6a 40                	push   0x40
100bcb50:	56                   	push   esi
100bcb51:	8b cb                	mov    ecx,ebx
100bcb53:	e8 68 00 00 00       	call   0x100bcbc0
100bcb58:	85 c0                	test   eax,eax
100bcb5a:	75 1a                	jne    0x100bcb76
100bcb5c:	8b 0d c8 38 22 10    	mov    ecx,DWORD PTR ds:0x102238c8
100bcb62:	47                   	inc    edi
100bcb63:	3b f9                	cmp    edi,ecx
100bcb65:	0f 8c d6 fe ff ff    	jl     0x100bca41
100bcb6b:	33 c0                	xor    eax,eax
100bcb6d:	5f                   	pop    edi
100bcb6e:	5e                   	pop    esi
100bcb6f:	5b                   	pop    ebx
100bcb70:	8b e5                	mov    esp,ebp
100bcb72:	5d                   	pop    ebp
100bcb73:	c2 20 00             	ret    0x20
100bcb76:	f3 0f 7e 06          	movq   xmm0,QWORD PTR [esi]
100bcb7a:	66 0f d6 83 c4 02 00 	movq   QWORD PTR [ebx+0x2c4],xmm0
100bcb81:	00 
100bcb82:	8b 46 08             	mov    eax,DWORD PTR [esi+0x8]
100bcb85:	89 83 cc 02 00 00    	mov    DWORD PTR [ebx+0x2cc],eax
100bcb8b:	b8 01 00 00 00       	mov    eax,0x1
100bcb90:	5f                   	pop    edi
100bcb91:	5e                   	pop    esi
100bcb92:	5b                   	pop    ebx
100bcb93:	8b e5                	mov    esp,ebp
100bcb95:	5d                   	pop    ebp
100bcb96:	c2 20 00             	ret    0x20
100bcb99:	68 cc 4f 1d 10       	push   0x101d4fcc
100bcb9e:	6a 02                	push   0x2
100bcba0:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100bcba6:	83 c4 08             	add    esp,0x8
100bcba9:	5f                   	pop    edi
100bcbaa:	5e                   	pop    esi
100bcbab:	33 c0                	xor    eax,eax
100bcbad:	5b                   	pop    ebx
100bcbae:	8b e5                	mov    esp,ebp
100bcbb0:	5d                   	pop    ebp
100bcbb1:	c2 20 00             	ret    0x20
