
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10090f10 <.text+0x8ff10>:
10090f10:	55                   	push   ebp
10090f11:	8b ec                	mov    ebp,esp
10090f13:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
10090f16:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
10090f19:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
10090f1c:	f3 0f 10 0a          	movss  xmm1,DWORD PTR [edx]
10090f20:	f3 0f 59 09          	mulss  xmm1,DWORD PTR [ecx]
10090f24:	f3 0f 10 41 10       	movss  xmm0,DWORD PTR [ecx+0x10]
10090f29:	f3 0f 59 42 04       	mulss  xmm0,DWORD PTR [edx+0x4]
10090f2e:	f3 0f 58 c8          	addss  xmm1,xmm0
10090f32:	f3 0f 10 42 08       	movss  xmm0,DWORD PTR [edx+0x8]
10090f37:	f3 0f 59 41 20       	mulss  xmm0,DWORD PTR [ecx+0x20]
10090f3c:	f3 0f 58 c8          	addss  xmm1,xmm0
10090f40:	f3 0f 11 08          	movss  DWORD PTR [eax],xmm1
10090f44:	f3 0f 10 49 14       	movss  xmm1,DWORD PTR [ecx+0x14]
10090f49:	f3 0f 59 4a 04       	mulss  xmm1,DWORD PTR [edx+0x4]
10090f4e:	f3 0f 10 41 04       	movss  xmm0,DWORD PTR [ecx+0x4]
10090f53:	f3 0f 59 02          	mulss  xmm0,DWORD PTR [edx]
10090f57:	f3 0f 58 c8          	addss  xmm1,xmm0
10090f5b:	f3 0f 10 41 24       	movss  xmm0,DWORD PTR [ecx+0x24]
10090f60:	f3 0f 59 42 08       	mulss  xmm0,DWORD PTR [edx+0x8]
10090f65:	f3 0f 58 c8          	addss  xmm1,xmm0
10090f69:	f3 0f 11 48 04       	movss  DWORD PTR [eax+0x4],xmm1
10090f6e:	f3 0f 10 49 18       	movss  xmm1,DWORD PTR [ecx+0x18]
10090f73:	f3 0f 59 4a 04       	mulss  xmm1,DWORD PTR [edx+0x4]
10090f78:	f3 0f 10 41 08       	movss  xmm0,DWORD PTR [ecx+0x8]
10090f7d:	f3 0f 59 02          	mulss  xmm0,DWORD PTR [edx]
10090f81:	f3 0f 58 c8          	addss  xmm1,xmm0
10090f85:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
10090f8a:	f3 0f 59 42 08       	mulss  xmm0,DWORD PTR [edx+0x8]
10090f8f:	f3 0f 58 c8          	addss  xmm1,xmm0
10090f93:	f3 0f 11 48 08       	movss  DWORD PTR [eax+0x8],xmm1
10090f98:	f3 0f 10 49 1c       	movss  xmm1,DWORD PTR [ecx+0x1c]
10090f9d:	f3 0f 59 4a 04       	mulss  xmm1,DWORD PTR [edx+0x4]
10090fa2:	f3 0f 10 41 0c       	movss  xmm0,DWORD PTR [ecx+0xc]
10090fa7:	f3 0f 59 02          	mulss  xmm0,DWORD PTR [edx]
10090fab:	f3 0f 58 c8          	addss  xmm1,xmm0
10090faf:	f3 0f 10 41 2c       	movss  xmm0,DWORD PTR [ecx+0x2c]
10090fb4:	f3 0f 59 42 08       	mulss  xmm0,DWORD PTR [edx+0x8]
10090fb9:	f3 0f 58 c8          	addss  xmm1,xmm0
10090fbd:	f3 0f 58 4a 0c       	addss  xmm1,DWORD PTR [edx+0xc]
10090fc2:	f3 0f 11 48 0c       	movss  DWORD PTR [eax+0xc],xmm1
10090fc7:	f3 0f 10 4a 14       	movss  xmm1,DWORD PTR [edx+0x14]
10090fcc:	f3 0f 59 49 10       	mulss  xmm1,DWORD PTR [ecx+0x10]
10090fd1:	f3 0f 10 42 10       	movss  xmm0,DWORD PTR [edx+0x10]
10090fd6:	f3 0f 59 01          	mulss  xmm0,DWORD PTR [ecx]
10090fda:	f3 0f 58 c8          	addss  xmm1,xmm0
10090fde:	f3 0f 10 42 18       	movss  xmm0,DWORD PTR [edx+0x18]
10090fe3:	f3 0f 59 41 20       	mulss  xmm0,DWORD PTR [ecx+0x20]
10090fe8:	f3 0f 58 c8          	addss  xmm1,xmm0
10090fec:	f3 0f 11 48 10       	movss  DWORD PTR [eax+0x10],xmm1
10090ff1:	f3 0f 10 4a 14       	movss  xmm1,DWORD PTR [edx+0x14]
10090ff6:	f3 0f 59 49 14       	mulss  xmm1,DWORD PTR [ecx+0x14]
10090ffb:	f3 0f 10 42 10       	movss  xmm0,DWORD PTR [edx+0x10]
10091000:	f3 0f 59 41 04       	mulss  xmm0,DWORD PTR [ecx+0x4]
10091005:	f3 0f 58 c8          	addss  xmm1,xmm0
10091009:	f3 0f 10 42 18       	movss  xmm0,DWORD PTR [edx+0x18]
1009100e:	f3 0f 59 41 24       	mulss  xmm0,DWORD PTR [ecx+0x24]
10091013:	f3 0f 58 c8          	addss  xmm1,xmm0
10091017:	f3 0f 11 48 14       	movss  DWORD PTR [eax+0x14],xmm1
1009101c:	f3 0f 10 4a 14       	movss  xmm1,DWORD PTR [edx+0x14]
10091021:	f3 0f 59 49 18       	mulss  xmm1,DWORD PTR [ecx+0x18]
10091026:	f3 0f 10 42 10       	movss  xmm0,DWORD PTR [edx+0x10]
1009102b:	f3 0f 59 41 08       	mulss  xmm0,DWORD PTR [ecx+0x8]
10091030:	f3 0f 58 c8          	addss  xmm1,xmm0
10091034:	f3 0f 10 42 18       	movss  xmm0,DWORD PTR [edx+0x18]
10091039:	f3 0f 59 41 28       	mulss  xmm0,DWORD PTR [ecx+0x28]
1009103e:	f3 0f 58 c8          	addss  xmm1,xmm0
10091042:	f3 0f 11 48 18       	movss  DWORD PTR [eax+0x18],xmm1
10091047:	f3 0f 10 4a 14       	movss  xmm1,DWORD PTR [edx+0x14]
1009104c:	f3 0f 59 49 1c       	mulss  xmm1,DWORD PTR [ecx+0x1c]
10091051:	f3 0f 10 42 10       	movss  xmm0,DWORD PTR [edx+0x10]
10091056:	f3 0f 59 41 0c       	mulss  xmm0,DWORD PTR [ecx+0xc]
1009105b:	f3 0f 58 c8          	addss  xmm1,xmm0
1009105f:	f3 0f 10 41 2c       	movss  xmm0,DWORD PTR [ecx+0x2c]
10091064:	f3 0f 59 42 18       	mulss  xmm0,DWORD PTR [edx+0x18]
10091069:	f3 0f 58 c8          	addss  xmm1,xmm0
1009106d:	f3 0f 58 4a 1c       	addss  xmm1,DWORD PTR [edx+0x1c]
10091072:	f3 0f 11 48 1c       	movss  DWORD PTR [eax+0x1c],xmm1
10091077:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
1009107c:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
10091081:	f3 0f 59 49 10       	mulss  xmm1,DWORD PTR [ecx+0x10]
10091086:	f3 0f 59 01          	mulss  xmm0,DWORD PTR [ecx]
1009108a:	f3 0f 58 c8          	addss  xmm1,xmm0
1009108e:	f3 0f 10 41 20       	movss  xmm0,DWORD PTR [ecx+0x20]
10091093:	f3 0f 59 42 28       	mulss  xmm0,DWORD PTR [edx+0x28]
10091098:	f3 0f 58 c8          	addss  xmm1,xmm0
1009109c:	f3 0f 11 48 20       	movss  DWORD PTR [eax+0x20],xmm1
100910a1:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
100910a6:	f3 0f 59 49 14       	mulss  xmm1,DWORD PTR [ecx+0x14]
100910ab:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
100910b0:	f3 0f 59 41 04       	mulss  xmm0,DWORD PTR [ecx+0x4]
100910b5:	f3 0f 58 c8          	addss  xmm1,xmm0
100910b9:	f3 0f 10 41 24       	movss  xmm0,DWORD PTR [ecx+0x24]
100910be:	f3 0f 59 42 28       	mulss  xmm0,DWORD PTR [edx+0x28]
100910c3:	f3 0f 58 c8          	addss  xmm1,xmm0
100910c7:	f3 0f 11 48 24       	movss  DWORD PTR [eax+0x24],xmm1
100910cc:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
100910d1:	f3 0f 59 49 18       	mulss  xmm1,DWORD PTR [ecx+0x18]
100910d6:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
100910db:	f3 0f 59 41 08       	mulss  xmm0,DWORD PTR [ecx+0x8]
100910e0:	f3 0f 58 c8          	addss  xmm1,xmm0
100910e4:	f3 0f 10 41 28       	movss  xmm0,DWORD PTR [ecx+0x28]
100910e9:	f3 0f 59 42 28       	mulss  xmm0,DWORD PTR [edx+0x28]
100910ee:	f3 0f 58 c8          	addss  xmm1,xmm0
100910f2:	f3 0f 11 48 28       	movss  DWORD PTR [eax+0x28],xmm1
100910f7:	f3 0f 10 42 20       	movss  xmm0,DWORD PTR [edx+0x20]
100910fc:	f3 0f 10 4a 24       	movss  xmm1,DWORD PTR [edx+0x24]
10091101:	f3 0f 59 49 1c       	mulss  xmm1,DWORD PTR [ecx+0x1c]
10091106:	f3 0f 59 41 0c       	mulss  xmm0,DWORD PTR [ecx+0xc]
1009110b:	f3 0f 58 c8          	addss  xmm1,xmm0
1009110f:	f3 0f 10 41 2c       	movss  xmm0,DWORD PTR [ecx+0x2c]
10091114:	f3 0f 59 42 28       	mulss  xmm0,DWORD PTR [edx+0x28]
10091119:	f3 0f 58 c8          	addss  xmm1,xmm0
1009111d:	f3 0f 58 4a 2c       	addss  xmm1,DWORD PTR [edx+0x2c]
10091122:	f3 0f 11 48 2c       	movss  DWORD PTR [eax+0x2c],xmm1
10091127:	5d                   	pop    ebp
10091128:	c3                   	ret
