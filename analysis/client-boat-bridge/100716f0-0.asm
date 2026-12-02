
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100716f0 <.text+0x706f0>:
100716f0:	55                   	push   ebp
100716f1:	8b ec                	mov    ebp,esp
100716f3:	83 ec 0c             	sub    esp,0xc
100716f6:	ff 75 10             	push   DWORD PTR [ebp+0x10]
100716f9:	ff 75 14             	push   DWORD PTR [ebp+0x14]
100716fc:	e8 4f f1 00 00       	call   0x10080850
10071701:	e8 0a f2 00 00       	call   0x10080910
10071706:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10071709:	e8 02 f2 00 00       	call   0x10080910
1007170e:	d9 5d f8             	fstp   DWORD PTR [ebp-0x8]
10071711:	e8 fa f1 00 00       	call   0x10080910
10071716:	d9 5d f4             	fstp   DWORD PTR [ebp-0xc]
10071719:	e8 f2 f2 00 00       	call   0x10080a10
1007171e:	83 ec 08             	sub    esp,0x8
10071721:	66 0f 6e c0          	movd   xmm0,eax
10071725:	8b c4                	mov    eax,esp
10071727:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1007172a:	f3 0f 11 44 24 0c    	movss  DWORD PTR [esp+0xc],xmm0
10071730:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10071735:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
10071739:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
1007173e:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
10071743:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
10071748:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
1007174d:	e8 3e 4a 01 00       	call   0x10086190
10071752:	83 c4 10             	add    esp,0x10
10071755:	b8 01 00 00 00       	mov    eax,0x1
1007175a:	8b e5                	mov    esp,ebp
1007175c:	5d                   	pop    ebp
1007175d:	c3                   	ret
