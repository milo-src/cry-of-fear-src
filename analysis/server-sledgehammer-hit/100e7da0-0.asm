
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100e7da0 <.text+0xe6da0>:
100e7da0:	55                   	push   ebp
100e7da1:	8b ec                	mov    ebp,esp
100e7da3:	83 ec 68             	sub    esp,0x68
100e7da6:	56                   	push   esi
100e7da7:	57                   	push   edi
100e7da8:	8b f1                	mov    esi,ecx
100e7daa:	e8 01 e0 00 00       	call   0x100f5db0
100e7daf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7db2:	83 c0 74             	add    eax,0x74
100e7db5:	50                   	push   eax
100e7db6:	e8 65 15 03 00       	call   0x10119320
100e7dbb:	8b 06                	mov    eax,DWORD PTR [esi]
100e7dbd:	8d 4d f4             	lea    ecx,[ebp-0xc]
100e7dc0:	83 c4 04             	add    esp,0x4
100e7dc3:	51                   	push   ecx
100e7dc4:	8b ce                	mov    ecx,esi
100e7dc6:	ff 90 28 02 00 00    	call   DWORD PTR [eax+0x228]
100e7dcc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100e7dd1:	f3 0f 10 05 28 97 1a 	movss  xmm0,DWORD PTR ds:0x101a9728
100e7dd8:	10 
100e7dd9:	f3 0f 10 65 f4       	movss  xmm4,DWORD PTR [ebp-0xc]
100e7dde:	f3 0f 10 48 28       	movss  xmm1,DWORD PTR [eax+0x28]
100e7de3:	f3 0f 10 50 2c       	movss  xmm2,DWORD PTR [eax+0x2c]
100e7de8:	f3 0f 10 58 30       	movss  xmm3,DWORD PTR [eax+0x30]
100e7ded:	8d 45 98             	lea    eax,[ebp-0x68]
100e7df0:	f3 0f 59 c8          	mulss  xmm1,xmm0
100e7df4:	50                   	push   eax
100e7df5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7df8:	f3 0f 59 d0          	mulss  xmm2,xmm0
100e7dfc:	f3 0f 59 d8          	mulss  xmm3,xmm0
100e7e00:	f3 0f 58 e1          	addss  xmm4,xmm1
100e7e04:	f3 0f 10 4d f8       	movss  xmm1,DWORD PTR [ebp-0x8]
100e7e09:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100e7e0e:	f3 0f 58 ca          	addss  xmm1,xmm2
100e7e12:	f3 0f 58 c3          	addss  xmm0,xmm3
100e7e16:	f3 0f 11 65 e8       	movss  DWORD PTR [ebp-0x18],xmm4
100e7e1b:	f3 0f 11 4d ec       	movss  DWORD PTR [ebp-0x14],xmm1
100e7e20:	f3 0f 11 45 f0       	movss  DWORD PTR [ebp-0x10],xmm0
100e7e25:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e7e2b:	8d 45 e8             	lea    eax,[ebp-0x18]
100e7e2e:	6a 00                	push   0x0
100e7e30:	50                   	push   eax
100e7e31:	8d 45 f4             	lea    eax,[ebp-0xc]
100e7e34:	50                   	push   eax
100e7e35:	e8 c6 29 03 00       	call   0x1011a800
100e7e3a:	83 c4 08             	add    esp,0x8
100e7e3d:	8b ce                	mov    ecx,esi
100e7e3f:	c7 44 24 08 00 00 00 	mov    DWORD PTR [esp+0x8],0x41000000
100e7e46:	41 
100e7e47:	c7 44 24 04 00 00 80 	mov    DWORD PTR [esp+0x4],0x3f800000
100e7e4e:	3f 
100e7e4f:	c7 04 24 00 00 80 c0 	mov    DWORD PTR [esp],0xc0800000
100e7e56:	e8 55 13 01 00       	call   0x100f91b0
100e7e5b:	f3 0f 10 86 f0 21 00 	movss  xmm0,DWORD PTR [esi+0x21f0]
100e7e62:	00 
100e7e63:	f3 0f 5c 05 d8 1e 1a 	subss  xmm0,DWORD PTR ds:0x101a1ed8
100e7e6a:	10 
100e7e6b:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e7e72:	10 
100e7e73:	f3 0f 11 86 f0 21 00 	movss  DWORD PTR [esi+0x21f0],xmm0
100e7e7a:	00 
100e7e7b:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e7e80:	0f 2f c1             	comiss xmm0,xmm1
100e7e83:	0f 82 c3 00 00 00    	jb     0x100e7f4c
100e7e89:	8d 45 98             	lea    eax,[ebp-0x68]
100e7e8c:	50                   	push   eax
100e7e8d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7e90:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e7e96:	8d 45 e8             	lea    eax,[ebp-0x18]
100e7e99:	6a 03                	push   0x3
100e7e9b:	6a 00                	push   0x0
100e7e9d:	50                   	push   eax
100e7e9e:	8d 45 f4             	lea    eax,[ebp-0xc]
100e7ea1:	50                   	push   eax
100e7ea2:	e8 39 29 03 00       	call   0x1011a7e0
100e7ea7:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
100e7eae:	10 
100e7eaf:	83 c4 18             	add    esp,0x18
100e7eb2:	0f 2f 45 a8          	comiss xmm0,DWORD PTR [ebp-0x58]
100e7eb6:	0f 86 e4 01 00 00    	jbe    0x100e80a0
100e7ebc:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e7ebf:	85 c0                	test   eax,eax
100e7ec1:	75 0e                	jne    0x100e7ed1
100e7ec3:	50                   	push   eax
100e7ec4:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e7eca:	83 c4 04             	add    esp,0x4
100e7ecd:	85 c0                	test   eax,eax
100e7ecf:	74 13                	je     0x100e7ee4
100e7ed1:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
100e7ed4:	85 c9                	test   ecx,ecx
100e7ed6:	74 0c                	je     0x100e7ee4
100e7ed8:	8b 01                	mov    eax,DWORD PTR [ecx]
100e7eda:	ff 90 c0 00 00 00    	call   DWORD PTR [eax+0xc0]
100e7ee0:	85 c0                	test   eax,eax
100e7ee2:	74 4b                	je     0x100e7f2f
100e7ee4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7ee7:	8b ce                	mov    ecx,esi
100e7ee9:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100e7eef:	50                   	push   eax
100e7ef0:	8d 45 dc             	lea    eax,[ebp-0x24]
100e7ef3:	c7 45 dc 00 00 80 41 	mov    DWORD PTR [ebp-0x24],0x41800000
100e7efa:	50                   	push   eax
100e7efb:	8d 45 d0             	lea    eax,[ebp-0x30]
100e7efe:	c7 45 e0 00 00 80 41 	mov    DWORD PTR [ebp-0x20],0x41800000
100e7f05:	50                   	push   eax
100e7f06:	8d 45 98             	lea    eax,[ebp-0x68]
100e7f09:	c7 45 e4 00 00 90 41 	mov    DWORD PTR [ebp-0x1c],0x41900000
100e7f10:	50                   	push   eax
100e7f11:	8d 45 f4             	lea    eax,[ebp-0xc]
100e7f14:	c7 45 d0 00 00 80 c1 	mov    DWORD PTR [ebp-0x30],0xc1800000
100e7f1b:	50                   	push   eax
100e7f1c:	c7 45 d4 00 00 80 c1 	mov    DWORD PTR [ebp-0x2c],0xc1800000
100e7f23:	c7 45 d8 00 00 90 c1 	mov    DWORD PTR [ebp-0x28],0xc1900000
100e7f2a:	e8 f1 78 ff ff       	call   0x100df820
100e7f2f:	f3 0f 7e 45 ac       	movq   xmm0,QWORD PTR [ebp-0x54]
100e7f34:	8b 45 b4             	mov    eax,DWORD PTR [ebp-0x4c]
100e7f37:	f3 0f 10 0d 90 13 1a 	movss  xmm1,DWORD PTR ds:0x101a1390
100e7f3e:	10 
100e7f3f:	66 0f d6 45 e8       	movq   QWORD PTR [ebp-0x18],xmm0
100e7f44:	f3 0f 10 45 a8       	movss  xmm0,DWORD PTR [ebp-0x58]
100e7f49:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
100e7f4c:	0f 2f c8             	comiss xmm1,xmm0
100e7f4f:	0f 86 4b 01 00 00    	jbe    0x100e80a0
100e7f55:	8b 45 c8             	mov    eax,DWORD PTR [ebp-0x38]
100e7f58:	85 c0                	test   eax,eax
100e7f5a:	75 12                	jne    0x100e7f6e
100e7f5c:	50                   	push   eax
100e7f5d:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
100e7f63:	83 c4 04             	add    esp,0x4
100e7f66:	85 c0                	test   eax,eax
100e7f68:	0f 84 d3 00 00 00    	je     0x100e8041
100e7f6e:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
100e7f71:	85 ff                	test   edi,edi
100e7f73:	0f 84 c8 00 00 00    	je     0x100e8041
100e7f79:	e8 f2 40 03 00       	call   0x1011c070
100e7f7e:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100e7f84:	8d 45 98             	lea    eax,[ebp-0x68]
100e7f87:	68 00 10 00 0d       	push   0xd001000
100e7f8c:	50                   	push   eax
100e7f8d:	83 ec 0c             	sub    esp,0xc
100e7f90:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
100e7f93:	8b cc                	mov    ecx,esp
100e7f95:	51                   	push   ecx
100e7f96:	89 01                	mov    DWORD PTR [ecx],eax
100e7f98:	8b 42 2c             	mov    eax,DWORD PTR [edx+0x2c]
100e7f9b:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100e7f9e:	8b 42 30             	mov    eax,DWORD PTR [edx+0x30]
100e7fa1:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100e7fa4:	8b cf                	mov    ecx,edi
100e7fa6:	f3 0f 10 05 4c 68 22 	movss  xmm0,DWORD PTR ds:0x1022684c
100e7fad:	10 
100e7fae:	8b 07                	mov    eax,DWORD PTR [edi]
100e7fb0:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100e7fb5:	ff 76 04             	push   DWORD PTR [esi+0x4]
100e7fb8:	ff 50 60             	call   DWORD PTR [eax+0x60]
100e7fbb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7fbe:	50                   	push   eax
100e7fbf:	50                   	push   eax
100e7fc0:	e8 2b 39 03 00       	call   0x1011b8f0
100e7fc5:	8b 07                	mov    eax,DWORD PTR [edi]
100e7fc7:	83 c4 08             	add    esp,0x8
100e7fca:	8b cf                	mov    ecx,edi
100e7fcc:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e7fcf:	85 c0                	test   eax,eax
100e7fd1:	74 6e                	je     0x100e8041
100e7fd3:	8b 07                	mov    eax,DWORD PTR [edi]
100e7fd5:	8b cf                	mov    ecx,edi
100e7fd7:	ff 50 50             	call   DWORD PTR [eax+0x50]
100e7fda:	83 f8 01             	cmp    eax,0x1
100e7fdd:	74 62                	je     0x100e8041
100e7fdf:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e7fe2:	6a 64                	push   0x64
100e7fe4:	6a 00                	push   0x0
100e7fe6:	83 ec 08             	sub    esp,0x8
100e7fe9:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e7ff0:	3f 
100e7ff1:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e7ff8:	68 38 af 1a 10       	push   0x101aaf38
100e7ffd:	6a 01                	push   0x1
100e7fff:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e8005:	e8 e6 49 01 00       	call   0x100fc9f0
100e800a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e800d:	83 c4 0c             	add    esp,0xc
100e8010:	83 c0 08             	add    eax,0x8
100e8013:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e801a:	40 
100e801b:	c7 44 24 08 cd cc cc 	mov    DWORD PTR [esp+0x8],0x3dcccccd
100e8022:	3d 
100e8023:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
100e802a:	3f 
100e802b:	c7 04 24 00 00 00 41 	mov    DWORD PTR [esp],0x41000000
100e8032:	50                   	push   eax
100e8033:	e8 a8 1d 03 00       	call   0x10119de0
100e8038:	83 c4 14             	add    esp,0x14
100e803b:	5f                   	pop    edi
100e803c:	5e                   	pop    esi
100e803d:	8b e5                	mov    esp,ebp
100e803f:	5d                   	pop    ebp
100e8040:	c3                   	ret
100e8041:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e8044:	83 ec 10             	sub    esp,0x10
100e8047:	83 c0 08             	add    eax,0x8
100e804a:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [esp+0xc],0x40000000
100e8051:	40 
100e8052:	c7 44 24 08 cd cc cc 	mov    DWORD PTR [esp+0x8],0x3dcccccd
100e8059:	3d 
100e805a:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x3f000000
100e8061:	3f 
100e8062:	c7 04 24 00 00 00 41 	mov    DWORD PTR [esp],0x41000000
100e8069:	50                   	push   eax
100e806a:	e8 71 1d 03 00       	call   0x10119de0
100e806f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100e8072:	83 c4 14             	add    esp,0x14
100e8075:	6a 64                	push   0x64
100e8077:	6a 00                	push   0x0
100e8079:	83 ec 08             	sub    esp,0x8
100e807c:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100e8083:	3f 
100e8084:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100e808b:	68 24 9b 1b 10       	push   0x101b9b24
100e8090:	6a 01                	push   0x1
100e8092:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100e8098:	e8 53 49 01 00       	call   0x100fc9f0
100e809d:	83 c4 1c             	add    esp,0x1c
100e80a0:	5f                   	pop    edi
100e80a1:	5e                   	pop    esi
100e80a2:	8b e5                	mov    esp,ebp
100e80a4:	5d                   	pop    ebp
100e80a5:	c3                   	ret
