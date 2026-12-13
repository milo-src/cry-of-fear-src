
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1004be50 <.text+0x4ae50>:
1004be50:	55                   	push   ebp
1004be51:	8b ec                	mov    ebp,esp
1004be53:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
1004be57:	56                   	push   esi
1004be58:	8b f1                	mov    esi,ecx
1004be5a:	0f 84 95 00 00 00    	je     0x1004bef5
1004be60:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1004be63:	8b 91 f8 01 00 00    	mov    edx,DWORD PTR [ecx+0x1f8]
1004be69:	85 d2                	test   edx,edx
1004be6b:	74 34                	je     0x1004bea1
1004be6d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004be72:	6a 64                	push   0x64
1004be74:	6a 00                	push   0x0
1004be76:	83 ec 08             	sub    esp,0x8
1004be79:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004be7f:	03 c2                	add    eax,edx
1004be81:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1004be88:	3f 
1004be89:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1004be90:	50                   	push   eax
1004be91:	6a 04                	push   0x4
1004be93:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1004be99:	e8 52 0b 0b 00       	call   0x100fc9f0
1004be9e:	83 c4 1c             	add    esp,0x1c
1004bea1:	8b 8e 1c 01 00 00    	mov    ecx,DWORD PTR [esi+0x11c]
1004bea7:	85 c9                	test   ecx,ecx
1004bea9:	74 1d                	je     0x1004bec8
1004beab:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004beb0:	6a 00                	push   0x0
1004beb2:	6a 05                	push   0x5
1004beb4:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1004beba:	03 c1                	add    eax,ecx
1004bebc:	50                   	push   eax
1004bebd:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1004bec0:	e8 4b d9 0c 00       	call   0x10119810
1004bec5:	83 c4 10             	add    esp,0x10
1004bec8:	c7 86 14 01 00 00 00 	mov    DWORD PTR [esi+0x114],0x0
1004becf:	00 00 00 
1004bed2:	c7 86 18 01 00 00 00 	mov    DWORD PTR [esi+0x118],0x0
1004bed9:	00 00 00 
1004bedc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1004bee1:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1004bee5:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
1004beec:	10 
1004beed:	f3 0f 11 86 28 01 00 	movss  DWORD PTR [esi+0x128],xmm0
1004bef4:	00 
1004bef5:	5e                   	pop    esi
1004bef6:	5d                   	pop    ebp
1004bef7:	c2 04 00             	ret    0x4
