
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10041ce0 <.text+0x40ce0>:
10041ce0:	55                   	push   ebp
10041ce1:	8b ec                	mov    ebp,esp
10041ce3:	83 ec 0c             	sub    esp,0xc
10041ce6:	56                   	push   esi
10041ce7:	6a 00                	push   0x0
10041ce9:	e8 e2 e5 ff ff       	call   0x100402d0
10041cee:	8b f0                	mov    esi,eax
10041cf0:	83 c4 04             	add    esp,0x4
10041cf3:	8b ce                	mov    ecx,esi
10041cf5:	8b 16                	mov    edx,DWORD PTR [esi]
10041cf7:	ff 52 2c             	call   DWORD PTR [edx+0x2c]
10041cfa:	8d 45 0c             	lea    eax,[ebp+0xc]
10041cfd:	50                   	push   eax
10041cfe:	56                   	push   esi
10041cff:	e8 dc 82 0d 00       	call   0x10119fe0
10041d04:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10041d07:	f3 0f 7e 45 18       	movq   xmm0,QWORD PTR [ebp+0x18]
10041d0c:	66 0f d6 41 20       	movq   QWORD PTR [ecx+0x20],xmm0
10041d11:	8b 45 20             	mov    eax,DWORD PTR [ebp+0x20]
10041d14:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
10041d17:	8d 45 18             	lea    eax,[ebp+0x18]
10041d1a:	50                   	push   eax
10041d1b:	8d 45 f4             	lea    eax,[ebp-0xc]
10041d1e:	50                   	push   eax
10041d1f:	e8 ac 8b 0d 00       	call   0x1011a8d0
10041d24:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10041d27:	83 c4 10             	add    esp,0x10
10041d2a:	f3 0f 7e 00          	movq   xmm0,QWORD PTR [eax]
10041d2e:	66 0f d6 41 50       	movq   QWORD PTR [ecx+0x50],xmm0
10041d33:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10041d36:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
10041d39:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
10041d3c:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
10041d3f:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
10041d45:	89 81 9c 01 00 00    	mov    DWORD PTR [ecx+0x19c],eax
10041d4b:	c7 46 78 e0 03 04 10 	mov    DWORD PTR [esi+0x78],0x100403e0
10041d52:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10041d57:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
10041d5b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041d5e:	0f 5a c0             	cvtps2pd xmm0,xmm0
10041d61:	5e                   	pop    esi
10041d62:	f2 0f 58 05 f8 1d 1a 	addsd  xmm0,QWORD PTR ds:0x101a1df8
10041d69:	10 
10041d6a:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
10041d6e:	f3 0f 11 80 04 01 00 	movss  DWORD PTR [eax+0x104],xmm0
10041d75:	00 
10041d76:	8b e5                	mov    esp,ebp
10041d78:	5d                   	pop    ebp
10041d79:	c3                   	ret
