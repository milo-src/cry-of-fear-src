
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006dc90 <.text+0x6cc90>:
1006dc90:	55                   	push   ebp
1006dc91:	8b ec                	mov    ebp,esp
1006dc93:	83 ec 28             	sub    esp,0x28
1006dc96:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
1006dc9c:	f3 0f 10 2d 00 1f 1a 	movss  xmm5,DWORD PTR ds:0x101a1f00
1006dca3:	10 
1006dca4:	f3 0f 10 15 28 1f 1a 	movss  xmm2,DWORD PTR ds:0x101a1f28
1006dcab:	10 
1006dcac:	f3 0f 10 1d 70 b6 1a 	movss  xmm3,DWORD PTR ds:0x101ab670
1006dcb3:	10 
1006dcb4:	f3 0f 10 42 2c       	movss  xmm0,DWORD PTR [edx+0x2c]
1006dcb9:	f3 0f 10 4a 40       	movss  xmm1,DWORD PTR [edx+0x40]
1006dcbe:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1006dcc3:	f3 0f 10 42 30       	movss  xmm0,DWORD PTR [edx+0x30]
1006dcc8:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1006dccd:	f3 0f 10 42 3c       	movss  xmm0,DWORD PTR [edx+0x3c]
1006dcd2:	f3 0f 10 7a 38       	movss  xmm7,DWORD PTR [edx+0x38]
1006dcd7:	f3 0f 10 62 44       	movss  xmm4,DWORD PTR [edx+0x44]
1006dcdc:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
1006dce1:	f3 0f 10 42 34       	movss  xmm0,DWORD PTR [edx+0x34]
1006dce6:	f3 0f 59 c2          	mulss  xmm0,xmm2
1006dcea:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
1006dced:	f3 0f 10 72 48       	movss  xmm6,DWORD PTR [edx+0x48]
1006dcf2:	f3 0f 59 cd          	mulss  xmm1,xmm5
1006dcf6:	6a 02                	push   0x2
1006dcf8:	f3 0f 59 fa          	mulss  xmm7,xmm2
1006dcfc:	f3 0f 58 c8          	addss  xmm1,xmm0
1006dd00:	f3 0f 59 e5          	mulss  xmm4,xmm5
1006dd04:	f3 0f 10 42 28       	movss  xmm0,DWORD PTR [edx+0x28]
1006dd09:	f3 0f 59 c3          	mulss  xmm0,xmm3
1006dd0d:	f3 0f 58 fc          	addss  xmm7,xmm4
1006dd11:	f3 0f 59 f5          	mulss  xmm6,xmm5
1006dd15:	f3 0f 58 c8          	addss  xmm1,xmm0
1006dd19:	f3 0f 10 25 b8 22 1a 	movss  xmm4,DWORD PTR ds:0x101a22b8
1006dd20:	10 
1006dd21:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1006dd26:	f3 0f 59 c3          	mulss  xmm0,xmm3
1006dd2a:	ff b1 00 02 00 00    	push   DWORD PTR [ecx+0x200]
1006dd30:	f3 0f 11 4d e4       	movss  DWORD PTR [ebp-0x1c],xmm1
1006dd35:	f3 0f 10 4d f4       	movss  xmm1,DWORD PTR [ebp-0xc]
1006dd3a:	f3 0f 58 f8          	addss  xmm7,xmm0
1006dd3e:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
1006dd43:	f3 0f 59 c2          	mulss  xmm0,xmm2
1006dd47:	51                   	push   ecx
1006dd48:	f3 0f 59 cb          	mulss  xmm1,xmm3
1006dd4c:	f3 0f 58 c6          	addss  xmm0,xmm6
1006dd50:	f3 0f 11 7d e8       	movss  DWORD PTR [ebp-0x18],xmm7
1006dd55:	f3 0f 10 1d f4 1e 1a 	movss  xmm3,DWORD PTR ds:0x101a1ef4
1006dd5c:	10 
1006dd5d:	f3 0f 58 c1          	addss  xmm0,xmm1
1006dd61:	f3 0f 11 45 ec       	movss  DWORD PTR [ebp-0x14],xmm0
1006dd66:	f3 0f 10 42 44       	movss  xmm0,DWORD PTR [edx+0x44]
1006dd6b:	f3 0f 10 88 78 01 00 	movss  xmm1,DWORD PTR [eax+0x178]
1006dd72:	00 
1006dd73:	f3 0f 58 48 08       	addss  xmm1,DWORD PTR [eax+0x8]
1006dd78:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
1006dd7d:	f3 0f 10 42 48       	movss  xmm0,DWORD PTR [edx+0x48]
1006dd82:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
1006dd87:	f3 0f 10 42 2c       	movss  xmm0,DWORD PTR [edx+0x2c]
1006dd8c:	f3 0f 10 b0 7c 01 00 	movss  xmm6,DWORD PTR [eax+0x17c]
1006dd93:	00 
1006dd94:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
1006dd99:	f3 0f 11 45 f4       	movss  DWORD PTR [ebp-0xc],xmm0
1006dd9e:	f3 0f 58 f2          	addss  xmm6,xmm2
1006dda2:	f3 0f 10 42 30       	movss  xmm0,DWORD PTR [edx+0x30]
1006dda7:	f3 0f 11 45 fc       	movss  DWORD PTR [ebp-0x4],xmm0
1006ddac:	f3 0f 10 42 28       	movss  xmm0,DWORD PTR [edx+0x28]
1006ddb1:	f3 0f 59 c4          	mulss  xmm0,xmm4
1006ddb5:	f3 0f 10 a8 80 01 00 	movss  xmm5,DWORD PTR [eax+0x180]
1006ddbc:	00 
1006ddbd:	f3 0f 10 78 10       	movss  xmm7,DWORD PTR [eax+0x10]
1006ddc2:	f3 0f 58 c8          	addss  xmm1,xmm0
1006ddc6:	f3 0f 10 42 40       	movss  xmm0,DWORD PTR [edx+0x40]
1006ddcb:	f3 0f 59 c3          	mulss  xmm0,xmm3
1006ddcf:	f3 0f 58 fd          	addss  xmm7,xmm5
1006ddd3:	f3 0f 58 c8          	addss  xmm1,xmm0
1006ddd7:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
1006dddc:	f3 0f 59 c4          	mulss  xmm0,xmm4
1006dde0:	f3 0f 58 f0          	addss  xmm6,xmm0
1006dde4:	f3 0f 11 4d d8       	movss  DWORD PTR [ebp-0x28],xmm1
1006dde9:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
1006ddee:	f3 0f 59 c3          	mulss  xmm0,xmm3
1006ddf2:	f3 0f 58 f0          	addss  xmm6,xmm0
1006ddf6:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1006ddfb:	f3 0f 59 c4          	mulss  xmm0,xmm4
1006ddff:	f3 0f 58 f8          	addss  xmm7,xmm0
1006de03:	f3 0f 11 75 dc       	movss  DWORD PTR [ebp-0x24],xmm6
1006de08:	f3 0f 10 45 f0       	movss  xmm0,DWORD PTR [ebp-0x10]
1006de0d:	f3 0f 59 c3          	mulss  xmm0,xmm3
1006de11:	f3 0f 58 f8          	addss  xmm7,xmm0
1006de15:	f3 0f 11 7d e0       	movss  DWORD PTR [ebp-0x20],xmm7
1006de1a:	f3 0f 10 40 54       	movss  xmm0,DWORD PTR [eax+0x54]
1006de1f:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1006de24:	8d 45 e4             	lea    eax,[ebp-0x1c]
1006de27:	50                   	push   eax
1006de28:	8d 45 d8             	lea    eax,[ebp-0x28]
1006de2b:	50                   	push   eax
1006de2c:	e8 3f f1 0a 00       	call   0x1011cf70
1006de31:	83 c4 14             	add    esp,0x14
1006de34:	8b e5                	mov    esp,ebp
1006de36:	5d                   	pop    ebp
1006de37:	c3                   	ret
