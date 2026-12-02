
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001db50 <.text+0x1cb50>:
1001db50:	55                   	push   ebp
1001db51:	8b ec                	mov    ebp,esp
1001db53:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
1001db57:	8b 55 14             	mov    edx,DWORD PTR [ebp+0x14]
1001db5a:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
1001db5d:	f3 0f 7e 82 88 00 00 	movq   xmm0,QWORD PTR [edx+0x88]
1001db64:	00 
1001db65:	66 0f d6 41 10       	movq   QWORD PTR [ecx+0x10],xmm0
1001db6a:	8b 82 90 00 00 00    	mov    eax,DWORD PTR [edx+0x90]
1001db70:	89 41 18             	mov    DWORD PTR [ecx+0x18],eax
1001db73:	f3 0f 7e 82 d0 00 00 	movq   xmm0,QWORD PTR [edx+0xd0]
1001db7a:	00 
1001db7b:	66 0f d6 41 1c       	movq   QWORD PTR [ecx+0x1c],xmm0
1001db80:	8b 82 d8 00 00 00    	mov    eax,DWORD PTR [edx+0xd8]
1001db86:	89 41 24             	mov    DWORD PTR [ecx+0x24],eax
1001db89:	8b 82 b4 01 00 00    	mov    eax,DWORD PTR [edx+0x1b4]
1001db8f:	89 41 30             	mov    DWORD PTR [ecx+0x30],eax
1001db92:	66 8b 82 90 01 00 00 	mov    ax,WORD PTR [edx+0x190]
1001db99:	66 89 41 38          	mov    WORD PTR [ecx+0x38],ax
1001db9d:	0f b6 82 cc 01 00 00 	movzx  eax,BYTE PTR [edx+0x1cc]
1001dba4:	89 41 48             	mov    DWORD PTR [ecx+0x48],eax
1001dba7:	f3 0f 2c 82 d0 01 00 	cvttss2si eax,DWORD PTR [edx+0x1d0]
1001dbae:	00 
1001dbaf:	0f b6 c0             	movzx  eax,al
1001dbb2:	89 41 4c             	mov    DWORD PTR [ecx+0x4c],eax
1001dbb5:	f3 0f 2c 82 d4 01 00 	cvttss2si eax,DWORD PTR [edx+0x1d4]
1001dbbc:	00 
1001dbbd:	88 41 50             	mov    BYTE PTR [ecx+0x50],al
1001dbc0:	f3 0f 2c 82 d8 01 00 	cvttss2si eax,DWORD PTR [edx+0x1d8]
1001dbc7:	00 
1001dbc8:	88 41 51             	mov    BYTE PTR [ecx+0x51],al
1001dbcb:	f3 0f 2c 82 dc 01 00 	cvttss2si eax,DWORD PTR [edx+0x1dc]
1001dbd2:	00 
1001dbd3:	88 41 52             	mov    BYTE PTR [ecx+0x52],al
1001dbd6:	0f b6 82 e0 01 00 00 	movzx  eax,BYTE PTR [edx+0x1e0]
1001dbdd:	89 41 54             	mov    DWORD PTR [ecx+0x54],eax
1001dbe0:	74 71                	je     0x1001dc53
1001dbe2:	f3 0f 7e 45 1c       	movq   xmm0,QWORD PTR [ebp+0x1c]
1001dbe7:	8b 45 24             	mov    eax,DWORD PTR [ebp+0x24]
1001dbea:	66 0f d6 41 7c       	movq   QWORD PTR [ecx+0x7c],xmm0
1001dbef:	f3 0f 7e 45 28       	movq   xmm0,QWORD PTR [ebp+0x28]
1001dbf4:	89 81 84 00 00 00    	mov    DWORD PTR [ecx+0x84],eax
1001dbfa:	8b 45 30             	mov    eax,DWORD PTR [ebp+0x30]
1001dbfd:	66 0f d6 81 88 00 00 	movq   QWORD PTR [ecx+0x88],xmm0
1001dc04:	00 
1001dc05:	f3 0f 10 05 90 13 1a 	movss  xmm0,DWORD PTR ds:0x101a1390
1001dc0c:	10 
1001dc0d:	89 81 90 00 00 00    	mov    DWORD PTR [ecx+0x90],eax
1001dc13:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1001dc16:	89 41 34             	mov    DWORD PTR [ecx+0x34],eax
1001dc19:	8b 45 18             	mov    eax,DWORD PTR [ebp+0x18]
1001dc1c:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1001dc1f:	c7 81 9c 00 00 00 00 	mov    DWORD PTR [ecx+0x9c],0x3f800000
1001dc26:	00 80 3f 
1001dc29:	c7 41 58 03 00 00 00 	mov    DWORD PTR [ecx+0x58],0x3
1001dc30:	8b 82 c8 01 00 00    	mov    eax,DWORD PTR [edx+0x1c8]
1001dc36:	89 41 40             	mov    DWORD PTR [ecx+0x40],eax
1001dc39:	b8 03 00 00 00       	mov    eax,0x3
1001dc3e:	66 89 41 3a          	mov    WORD PTR [ecx+0x3a],ax
1001dc42:	c7 41 60 00 00 80 3f 	mov    DWORD PTR [ecx+0x60],0x3f800000
1001dc49:	f3 0f 11 81 a0 00 00 	movss  DWORD PTR [ecx+0xa0],xmm0
1001dc50:	00 
1001dc51:	5d                   	pop    ebp
1001dc52:	c3                   	ret
1001dc53:	f3 0f 7e 82 5c 01 00 	movq   xmm0,QWORD PTR [edx+0x15c]
1001dc5a:	00 
1001dc5b:	66 0f d6 41 7c       	movq   QWORD PTR [ecx+0x7c],xmm0
1001dc60:	8b 82 64 01 00 00    	mov    eax,DWORD PTR [edx+0x164]
1001dc66:	89 81 84 00 00 00    	mov    DWORD PTR [ecx+0x84],eax
1001dc6c:	f3 0f 7e 82 68 01 00 	movq   xmm0,QWORD PTR [edx+0x168]
1001dc73:	00 
1001dc74:	66 0f d6 81 88 00 00 	movq   QWORD PTR [ecx+0x88],xmm0
1001dc7b:	00 
1001dc7c:	8b 82 70 01 00 00    	mov    eax,DWORD PTR [edx+0x170]
1001dc82:	89 81 90 00 00 00    	mov    DWORD PTR [ecx+0x90],eax
1001dc88:	c7 41 34 00 00 00 00 	mov    DWORD PTR [ecx+0x34],0x0
1001dc8f:	8b 82 34 01 00 00    	mov    eax,DWORD PTR [edx+0x134]
1001dc95:	89 41 28             	mov    DWORD PTR [ecx+0x28],eax
1001dc98:	8b 82 88 01 00 00    	mov    eax,DWORD PTR [edx+0x188]
1001dc9e:	89 41 58             	mov    DWORD PTR [ecx+0x58],eax
1001dca1:	8b 82 c8 01 00 00    	mov    eax,DWORD PTR [edx+0x1c8]
1001dca7:	89 41 40             	mov    DWORD PTR [ecx+0x40],eax
1001dcaa:	66 8b 82 8c 01 00 00 	mov    ax,WORD PTR [edx+0x18c]
1001dcb1:	66 89 41 3a          	mov    WORD PTR [ecx+0x3a],ax
1001dcb5:	8b 82 bc 01 00 00    	mov    eax,DWORD PTR [edx+0x1bc]
1001dcbb:	89 41 60             	mov    DWORD PTR [ecx+0x60],eax
1001dcbe:	f3 0f 10 82 9c 01 00 	movss  xmm0,DWORD PTR [edx+0x19c]
1001dcc5:	00 
1001dcc6:	f3 0f 11 81 a0 00 00 	movss  DWORD PTR [ecx+0xa0],xmm0
1001dccd:	00 
1001dcce:	5d                   	pop    ebp
1001dccf:	c3                   	ret
