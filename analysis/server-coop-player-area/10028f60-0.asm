
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10028f60 <.text+0x27f60>:
10028f60:	55                   	push   ebp
10028f61:	8b ec                	mov    ebp,esp
10028f63:	56                   	push   esi
10028f64:	57                   	push   edi
10028f65:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10028f68:	8b f1                	mov    esi,ecx
10028f6a:	85 ff                	test   edi,edi
10028f6c:	0f 84 e0 00 00 00    	je     0x10029052
10028f72:	8b 07                	mov    eax,DWORD PTR [edi]
10028f74:	8b cf                	mov    ecx,edi
10028f76:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
10028f7c:	85 c0                	test   eax,eax
10028f7e:	0f 84 ce 00 00 00    	je     0x10029052
10028f84:	57                   	push   edi
10028f85:	ff b6 7c 01 00 00    	push   DWORD PTR [esi+0x17c]
10028f8b:	e8 d0 00 0f 00       	call   0x10119060
10028f90:	83 c4 08             	add    esp,0x8
10028f93:	85 c0                	test   eax,eax
10028f95:	0f 84 b7 00 00 00    	je     0x10029052
10028f9b:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10028fa0:	f3 0f 10 86 80 01 00 	movss  xmm0,DWORD PTR [esi+0x180]
10028fa7:	00 
10028fa8:	0f 2f 00             	comiss xmm0,DWORD PTR [eax]
10028fab:	0f 87 a1 00 00 00    	ja     0x10029052
10028fb1:	ff 77 04             	push   DWORD PTR [edi+0x4]
10028fb4:	e8 27 96 fe ff       	call   0x100125e0
10028fb9:	8b f8                	mov    edi,eax
10028fbb:	83 c4 04             	add    esp,0x4
10028fbe:	85 ff                	test   edi,edi
10028fc0:	0f 84 8c 00 00 00    	je     0x10029052
10028fc6:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10028fc9:	8b 91 d8 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d8]
10028fcf:	8b 0d 88 31 22 10    	mov    ecx,DWORD PTR ds:0x10223188
10028fd5:	03 91 98 00 00 00    	add    edx,DWORD PTR [ecx+0x98]
10028fdb:	52                   	push   edx
10028fdc:	6a 00                	push   0x0
10028fde:	e8 ad f5 0e 00       	call   0x10118590
10028fe3:	83 c4 08             	add    esp,0x8
10028fe6:	85 c0                	test   eax,eax
10028fe8:	74 4f                	je     0x10029039
10028fea:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10028fed:	83 b8 48 02 00 00 01 	cmp    DWORD PTR [eax+0x248],0x1
10028ff4:	75 31                	jne    0x10029027
10028ff6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10028ff9:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
10028fff:	85 c9                	test   ecx,ecx
10029001:	74 36                	je     0x10029039
10029003:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10029008:	51                   	push   ecx
10029009:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10029010:	6a 03                	push   0x3
10029012:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10029018:	56                   	push   esi
10029019:	03 c1                	add    eax,ecx
1002901b:	56                   	push   esi
1002901c:	50                   	push   eax
1002901d:	e8 ce 8f 0d 00       	call   0x10101ff0
10029022:	83 c4 14             	add    esp,0x14
10029025:	eb 12                	jmp    0x10029039
10029027:	6a 00                	push   0x0
10029029:	6a 02                	push   0x2
1002902b:	68 94 c2 1a 10       	push   0x101ac294
10029030:	57                   	push   edi
10029031:	e8 da 07 0f 00       	call   0x10119810
10029036:	83 c4 10             	add    esp,0x10
10029039:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1002903e:	f3 0f 10 86 84 01 00 	movss  xmm0,DWORD PTR [esi+0x184]
10029045:	00 
10029046:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1002904a:	f3 0f 11 86 80 01 00 	movss  DWORD PTR [esi+0x180],xmm0
10029051:	00 
10029052:	5f                   	pop    edi
10029053:	5e                   	pop    esi
10029054:	5d                   	pop    ebp
10029055:	c2 10 00             	ret    0x10
