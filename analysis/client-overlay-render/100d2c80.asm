
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100d2c80 <.text+0xd1c80>:
100d2c80:	8b 4c 24 0c          	mov    ecx,DWORD PTR [esp+0xc]
100d2c84:	0f b6 44 24 08       	movzx  eax,BYTE PTR [esp+0x8]
100d2c89:	8b d7                	mov    edx,edi
100d2c8b:	8b 7c 24 04          	mov    edi,DWORD PTR [esp+0x4]
100d2c8f:	85 c9                	test   ecx,ecx
100d2c91:	0f 84 3c 01 00 00    	je     0x100d2dd3
100d2c97:	69 c0 01 01 01 01    	imul   eax,eax,0x1010101
100d2c9d:	83 f9 20             	cmp    ecx,0x20
100d2ca0:	0f 86 df 00 00 00    	jbe    0x100d2d85
100d2ca6:	81 f9 80 00 00 00    	cmp    ecx,0x80
100d2cac:	0f 82 8b 00 00 00    	jb     0x100d2d3d
100d2cb2:	0f ba 25 dc 9e 55 10 	bt     DWORD PTR ds:0x10559edc,0x1
100d2cb9:	01 
100d2cba:	73 09                	jae    0x100d2cc5
100d2cbc:	f3 aa                	rep stos BYTE PTR es:[edi],al
100d2cbe:	8b 44 24 04          	mov    eax,DWORD PTR [esp+0x4]
100d2cc2:	8b fa                	mov    edi,edx
100d2cc4:	c3                   	ret
100d2cc5:	0f ba 25 08 06 19 10 	bt     DWORD PTR ds:0x10190608,0x1
100d2ccc:	01 
100d2ccd:	0f 83 b2 00 00 00    	jae    0x100d2d85
100d2cd3:	66 0f 6e c0          	movd   xmm0,eax
100d2cd7:	66 0f 70 c0 00       	pshufd xmm0,xmm0,0x0
100d2cdc:	03 cf                	add    ecx,edi
100d2cde:	0f 11 07             	movups XMMWORD PTR [edi],xmm0
100d2ce1:	83 c7 10             	add    edi,0x10
100d2ce4:	83 e7 f0             	and    edi,0xfffffff0
100d2ce7:	2b cf                	sub    ecx,edi
100d2ce9:	81 f9 80 00 00 00    	cmp    ecx,0x80
100d2cef:	76 4c                	jbe    0x100d2d3d
100d2cf1:	8d a4 24 00 00 00 00 	lea    esp,[esp+0x0]
100d2cf8:	8d a4 24 00 00 00 00 	lea    esp,[esp+0x0]
100d2cff:	90                   	nop
100d2d00:	66 0f 7f 07          	movdqa XMMWORD PTR [edi],xmm0
100d2d04:	66 0f 7f 47 10       	movdqa XMMWORD PTR [edi+0x10],xmm0
100d2d09:	66 0f 7f 47 20       	movdqa XMMWORD PTR [edi+0x20],xmm0
100d2d0e:	66 0f 7f 47 30       	movdqa XMMWORD PTR [edi+0x30],xmm0
100d2d13:	66 0f 7f 47 40       	movdqa XMMWORD PTR [edi+0x40],xmm0
100d2d18:	66 0f 7f 47 50       	movdqa XMMWORD PTR [edi+0x50],xmm0
100d2d1d:	66 0f 7f 47 60       	movdqa XMMWORD PTR [edi+0x60],xmm0
100d2d22:	66 0f 7f 47 70       	movdqa XMMWORD PTR [edi+0x70],xmm0
100d2d27:	8d bf 80 00 00 00    	lea    edi,[edi+0x80]
100d2d2d:	81 e9 80 00 00 00    	sub    ecx,0x80
100d2d33:	f7 c1 00 ff ff ff    	test   ecx,0xffffff00
100d2d39:	75 c5                	jne    0x100d2d00
100d2d3b:	eb 13                	jmp    0x100d2d50
100d2d3d:	0f ba 25 08 06 19 10 	bt     DWORD PTR ds:0x10190608,0x1
100d2d44:	01 
100d2d45:	73 3e                	jae    0x100d2d85
100d2d47:	66 0f 6e c0          	movd   xmm0,eax
100d2d4b:	66 0f 70 c0 00       	pshufd xmm0,xmm0,0x0
100d2d50:	83 f9 20             	cmp    ecx,0x20
100d2d53:	72 1c                	jb     0x100d2d71
100d2d55:	f3 0f 7f 07          	movdqu XMMWORD PTR [edi],xmm0
100d2d59:	f3 0f 7f 47 10       	movdqu XMMWORD PTR [edi+0x10],xmm0
100d2d5e:	83 c7 20             	add    edi,0x20
100d2d61:	83 e9 20             	sub    ecx,0x20
100d2d64:	83 f9 20             	cmp    ecx,0x20
100d2d67:	73 ec                	jae    0x100d2d55
100d2d69:	f7 c1 1f 00 00 00    	test   ecx,0x1f
100d2d6f:	74 62                	je     0x100d2dd3
100d2d71:	8d 7c 0f e0          	lea    edi,[edi+ecx*1-0x20]
100d2d75:	f3 0f 7f 07          	movdqu XMMWORD PTR [edi],xmm0
100d2d79:	f3 0f 7f 47 10       	movdqu XMMWORD PTR [edi+0x10],xmm0
100d2d7e:	8b 44 24 04          	mov    eax,DWORD PTR [esp+0x4]
100d2d82:	8b fa                	mov    edi,edx
100d2d84:	c3                   	ret
100d2d85:	f7 c1 03 00 00 00    	test   ecx,0x3
100d2d8b:	74 0e                	je     0x100d2d9b
100d2d8d:	88 07                	mov    BYTE PTR [edi],al
100d2d8f:	47                   	inc    edi
100d2d90:	83 e9 01             	sub    ecx,0x1
100d2d93:	f7 c1 03 00 00 00    	test   ecx,0x3
100d2d99:	75 f2                	jne    0x100d2d8d
100d2d9b:	f7 c1 04 00 00 00    	test   ecx,0x4
100d2da1:	74 08                	je     0x100d2dab
100d2da3:	89 07                	mov    DWORD PTR [edi],eax
100d2da5:	83 c7 04             	add    edi,0x4
100d2da8:	83 e9 04             	sub    ecx,0x4
100d2dab:	f7 c1 f8 ff ff ff    	test   ecx,0xfffffff8
100d2db1:	74 20                	je     0x100d2dd3
100d2db3:	8d a4 24 00 00 00 00 	lea    esp,[esp+0x0]
100d2dba:	8d 9b 00 00 00 00    	lea    ebx,[ebx+0x0]
100d2dc0:	89 07                	mov    DWORD PTR [edi],eax
100d2dc2:	89 47 04             	mov    DWORD PTR [edi+0x4],eax
100d2dc5:	83 c7 08             	add    edi,0x8
100d2dc8:	83 e9 08             	sub    ecx,0x8
100d2dcb:	f7 c1 f8 ff ff ff    	test   ecx,0xfffffff8
100d2dd1:	75 ed                	jne    0x100d2dc0
100d2dd3:	8b 44 24 04          	mov    eax,DWORD PTR [esp+0x4]
100d2dd7:	8b fa                	mov    edi,edx
100d2dd9:	c3                   	ret
