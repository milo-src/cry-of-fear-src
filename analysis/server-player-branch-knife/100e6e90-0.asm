
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e6e90 <.text+0xe5e90>:
100e6e90:	55                   	push   ebp
100e6e91:	8b ec                	mov    ebp,esp
100e6e93:	83 ec 68             	sub    esp,0x68
100e6e96:	56                   	push   esi
100e6e97:	8b f1                	mov    esi,ecx
100e6e99:	57                   	push   edi
100e6e9a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e6e9d:	83 c0 74             	add    eax,0x74
100e6ea0:	50                   	push   eax
100e6ea1:	e8 7a 24 03 00       	call   0x10119320
100e6ea6:	8b 06                	mov    eax,DWORD PTR [esi]
100e6ea8:	8d 4d f4             	lea    ecx,[ebp-0xc]
100e6eab:	83 c4 04             	add    esp,0x4
100e6eae:	51                   	push   ecx
100e6eaf:	8b ce                	mov    ecx,esi
100e6eb1:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
100e6eb7:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e6ebc:	f3 0f 10 05 70 b6 1a 	movss  xmm0,DWORD PTR ds:0x101ab670
100e6ec3:	10 
100e6ec4:	f3 0f 10 65 f4       	movss  xmm4,DWORD PTR [ebp-0xc]
100e6ec9:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
100e6ece:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
100e6ed3:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
100e6ed8:	8d 45 98             	lea    eax,[ebp-0x68]
100e6edb:	f3 0f 59 c8          	mulss  xmm1,xmm0
100e6edf:	50                   	push   eax
100e6ee0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e6ee3:	f3 0f 59 d0          	mulss  xmm2,xmm0
100e6ee7:	f3 0f 59 d8          	mulss  xmm3,xmm0
100e6eeb:	f3 0f 58 e1          	addss  xmm4,xmm1
100e6eef:	f3 0f 10 4d f8       	movss  xmm1,DWORD PTR [ebp-0x8]
100e6ef4:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100e6ef9:	f3 0f 58 ca          	addss  xmm1,xmm2
100e6efd:	f3 0f 58 c3          	addss  xmm0,xmm3
100e6f01:	f3 0f 11 65 e8       	movss  DWORD PTR [ebp-0x18],xmm4
100e6f06:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
100e6f0b:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
100e6f10:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e6f16:	8d 45 e8             	lea    eax,[ebp-0x18]
100e6f19:	6a 00                	push   0x0
100e6f1b:	50                   	push   eax
100e6f1c:	8d 45 f4             	lea    eax,[ebp-0xc]
100e6f1f:	50                   	push   eax
100e6f20:	e8 db 38 03 00       	call   0x1011a800
100e6f25:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e6f2a:	83 c4 14             	add    esp,0x14
100e6f2d:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e6f34:	10 
100e6f35:	0f 2f c1             	comiss xmm0,xmm1
100e6f38:	0f 82 c3 00 00 00    	jb     0x100e7001
100e6f3e:	8d 45 98             	lea    eax,[ebp-0x68]
100e6f41:	50                   	push   eax
100e6f42:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e6f45:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e6f4b:	8d 45 e8             	lea    eax,[ebp-0x18]
100e6f4e:	6a 03                	push   0x3
100e6f50:	6a 00                	push   0x0
100e6f52:	50                   	push   eax
100e6f53:	8d 45 f4             	lea    eax,[ebp-0xc]
100e6f56:	50                   	push   eax
100e6f57:	e8 84 38 03 00       	call   0x1011a7e0
100e6f5c:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100e6f63:	10 
100e6f64:	83 c4 18             	add    esp,0x18
100e6f67:	0f 2f 45 a8          	comiss xmm0,DWORD PTR [ebp-0x58]
100e6f6b:	0f 86 c3 01 00 00    	jbe    0x100e7134
100e6f71:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e6f74:	85 c0                	test   eax,eax
100e6f76:	75 0e                	jne    0x100e6f86
100e6f78:	50                   	push   eax
100e6f79:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e6f7f:	83 c4 04             	add    esp,0x4
100e6f82:	85 c0                	test   eax,eax
100e6f84:	74 13                	je     0x100e6f99
100e6f86:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
100e6f89:	85 c9                	test   ecx,ecx
100e6f8b:	74 0c                	je     0x100e6f99
100e6f8d:	8b 01                	mov    eax,DWORD PTR [ecx]
100e6f8f:	ff 90 c0 00 00 00    	call   DWORD PTR [eax+0xc0]
100e6f95:	85 c0                	test   eax,eax
100e6f97:	74 4b                	je     0x100e6fe4
100e6f99:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e6f9c:	8b ce                	mov    ecx,esi
100e6f9e:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100e6fa4:	50                   	push   eax
100e6fa5:	8d 45 dc             	lea    eax,[ebp-0x24]
100e6fa8:	c7 45 dc 00 00 80 41 	mov    DWORD PTR [ebp-0x24],0x41800000
100e6faf:	50                   	push   eax
100e6fb0:	8d 45 d0             	lea    eax,[ebp-0x30]
100e6fb3:	c7 45 e0 00 00 80 41 	mov    DWORD PTR [ebp-0x20],0x41800000
100e6fba:	50                   	push   eax
100e6fbb:	8d 45 98             	lea    eax,[ebp-0x68]
100e6fbe:	c7 45 e4 00 00 90 41 	mov    DWORD PTR [ebp-0x1c],0x41900000
100e6fc5:	50                   	push   eax
100e6fc6:	8d 45 f4             	lea    eax,[ebp-0xc]
100e6fc9:	c7 45 d0 00 00 80 c1 	mov    DWORD PTR [ebp-0x30],0xc1800000
100e6fd0:	50                   	push   eax
100e6fd1:	c7 45 d4 00 00 80 c1 	mov    DWORD PTR [ebp-0x2c],0xc1800000
100e6fd8:	c7 45 d8 00 00 90 c1 	mov    DWORD PTR [ebp-0x28],0xc1900000
100e6fdf:	e8 3c 88 ff ff       	call   0x100df820
100e6fe4:	f3 0f 7e 45 ac       	movq   xmm0,QWORD PTR [ebp-0x54]
100e6fe9:	8b 45 b4             	mov    eax,DWORD PTR [ebp-0x4c]
100e6fec:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e6ff3:	10 
100e6ff4:	66 0f d6 45 e8       	movq   QWORD PTR [ebp-0x18],xmm0
100e6ff9:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e6ffe:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
100e7001:	0f 2f c8             	comiss xmm1,xmm0
100e7004:	0f 86 2a 01 00 00    	jbe    0x100e7134
100e700a:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e700d:	85 c0                	test   eax,eax
100e700f:	75 0e                	jne    0x100e701f
100e7011:	50                   	push   eax
100e7012:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e7018:	83 c4 04             	add    esp,0x4
100e701b:	85 c0                	test   eax,eax
100e701d:	74 7c                	je     0x100e709b
100e701f:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
100e7022:	85 ff                	test   edi,edi
100e7024:	74 75                	je     0x100e709b
100e7026:	e8 45 50 03 00       	call   0x1011c070
100e702b:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100e7031:	8d 45 98             	lea    eax,[ebp-0x68]
100e7034:	68 00 10 00 04       	push   0x4001000
100e7039:	50                   	push   eax
100e703a:	83 ec 0c             	sub    esp,0xc
100e703d:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
100e7040:	8b cc                	mov    ecx,esp
100e7042:	51                   	push   ecx
100e7043:	89 01                	mov    DWORD PTR [ecx],eax
100e7045:	8b 42 2c             	mov    eax,DWORD PTR [edx+0x2c]
100e7048:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100e704b:	8b 42 30             	mov    eax,DWORD PTR [edx+0x30]
100e704e:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100e7051:	8b cf                	mov    ecx,edi
100e7053:	f3 0f 10 05 48 68 22 	movss  xmm0,DWORD PTR ds:0x10226848
100e705a:	10 
100e705b:	8b 07                	mov    eax,DWORD PTR [edi]
100e705d:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100e7062:	ff 76 04             	push   DWORD PTR [esi+0x4]
100e7065:	ff 50 60             	call   DWORD PTR [eax+0x60]
100e7068:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e706b:	50                   	push   eax
100e706c:	50                   	push   eax
100e706d:	e8 7e 48 03 00       	call   0x1011b8f0
100e7072:	8b 07                	mov    eax,DWORD PTR [edi]
100e7074:	83 c4 08             	add    esp,0x8
100e7077:	8b cf                	mov    ecx,edi
100e7079:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e707c:	85 c0                	test   eax,eax
100e707e:	74 1b                	je     0x100e709b
100e7080:	8b 07                	mov    eax,DWORD PTR [edi]
100e7082:	8b cf                	mov    ecx,edi
100e7084:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e7087:	83 f8 01             	cmp    eax,0x1
100e708a:	74 0f                	je     0x100e709b
100e708c:	6a 0a                	push   0xa
100e708e:	6a f6                	push   0xfffffff6
100e7090:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e7096:	83 c4 08             	add    esp,0x8
100e7099:	eb 3b                	jmp    0x100e70d6
100e709b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e709e:	83 ec 10             	sub    esp,0x10
100e70a1:	83 c0 08             	add    eax,0x8
100e70a4:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e70ab:	40 
100e70ac:	c7 44 24 08 9a 99 19 	mov    DWORD PTR [esp+0x8],0x3e19999a
100e70b3:	3e 
100e70b4:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e70bb:	3e 
100e70bc:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100e70c3:	50                   	push   eax
100e70c4:	e8 17 2d 03 00       	call   0x10119de0
100e70c9:	6a 0a                	push   0xa
100e70cb:	6a f6                	push   0xfffffff6
100e70cd:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100e70d3:	83 c4 1c             	add    esp,0x1c
100e70d6:	83 c0 64             	add    eax,0x64
100e70d9:	50                   	push   eax
100e70da:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e70dd:	6a 00                	push   0x0
100e70df:	83 ec 08             	sub    esp,0x8
100e70e2:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e70e9:	3f 
100e70ea:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e70f1:	68 d0 b3 1a 10       	push   0x101ab3d0
100e70f6:	6a 01                	push   0x1
100e70f8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e70fe:	e8 ed 58 01 00       	call   0x100fc9f0
100e7103:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7106:	83 c4 0c             	add    esp,0xc
100e7109:	83 c0 08             	add    eax,0x8
100e710c:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e7113:	40 
100e7114:	c7 44 24 08 cd cc cc 	mov    DWORD PTR [esp+0x8],0x3dcccccd
100e711b:	3d 
100e711c:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3e800000
100e7123:	3e 
100e7124:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100e712b:	50                   	push   eax
100e712c:	e8 af 2c 03 00       	call   0x10119de0
100e7131:	83 c4 14             	add    esp,0x14
100e7134:	5f                   	pop    edi
100e7135:	5e                   	pop    esi
100e7136:	8b e5                	mov    esp,ebp
100e7138:	5d                   	pop    ebp
100e7139:	c3                   	ret
