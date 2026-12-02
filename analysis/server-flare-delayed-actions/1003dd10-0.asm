
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1003dd10 <.text+0x3cd10>:
1003dd10:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003dd15:	f3 0f 10 05 30 67 22 	movss  xmm0,DWORD PTR ds:0x10226730
1003dd1c:	10 
1003dd1d:	56                   	push   esi
1003dd1e:	8b f1                	mov    esi,ecx
1003dd20:	f3 0f 58 00          	addss  xmm0,DWORD PTR [eax]
1003dd24:	6a 64                	push   0x64
1003dd26:	6a 00                	push   0x0
1003dd28:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003dd2b:	83 ec 08             	sub    esp,0x8
1003dd2e:	f3 0f 11 80 08 02 00 	movss  DWORD PTR [eax+0x208],xmm0
1003dd35:	00 
1003dd36:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003dd39:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003dd40:	3f 
1003dd41:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003dd48:	68 f4 af 1a 10       	push   0x101aaff4
1003dd4d:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
1003dd54:	00 00 00 
1003dd57:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003dd5d:	6a 00                	push   0x0
1003dd5f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003dd62:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003dd68:	e8 83 ec 0b 00       	call   0x100fc9f0
1003dd6d:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003dd73:	83 c4 1c             	add    esp,0x1c
1003dd76:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003dd79:	6a 64                	push   0x64
1003dd7b:	6a 00                	push   0x0
1003dd7d:	83 ec 08             	sub    esp,0x8
1003dd80:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1003dd87:	3f 
1003dd88:	c7 04 24 9a 99 99 3e 	mov    DWORD PTR [esp],0x3e99999a
1003dd8f:	68 c8 8a 1a 10       	push   0x101a8ac8
1003dd94:	6a 01                	push   0x1
1003dd96:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003dd9c:	e8 4f ec 0b 00       	call   0x100fc9f0
1003dda1:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1003dda6:	83 c4 1c             	add    esp,0x1c
1003dda9:	80 be f9 01 00 00 00 	cmp    BYTE PTR [esi+0x1f9],0x0
1003ddb0:	f3 0f 10 00          	movss  xmm0,DWORD PTR [eax]
1003ddb4:	0f 5a c0             	cvtps2pd xmm0,xmm0
1003ddb7:	f2 0f 58 05 18 b0 1a 	addsd  xmm0,QWORD PTR ds:0x101ab018
1003ddbe:	10 
1003ddbf:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
1003ddc3:	f3 0f 11 86 fc 01 00 	movss  DWORD PTR [esi+0x1fc],xmm0
1003ddca:	00 
1003ddcb:	75 0d                	jne    0x1003ddda
1003ddcd:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003ddd3:	83 88 d0 05 00 00 10 	or     DWORD PTR [eax+0x5d0],0x10
1003ddda:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003dde0:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003dde3:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003dde9:	6a 00                	push   0x0
1003ddeb:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1003ddf1:	6a 01                	push   0x1
1003ddf3:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003ddf9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003ddfc:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003de02:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1003de08:	50                   	push   eax
1003de09:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003de0f:	68 98 af 1a 10       	push   0x101aaf98
1003de14:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003de1a:	6a 01                	push   0x1
1003de1c:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003de22:	68 cc dc 1a 10       	push   0x101adccc
1003de27:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003de2d:	6a 00                	push   0x0
1003de2f:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003de35:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003de3b:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003de41:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003de44:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003de4a:	6a 00                	push   0x0
1003de4c:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1003de52:	6a 01                	push   0x1
1003de54:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003de5a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003de5d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003de63:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1003de69:	50                   	push   eax
1003de6a:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003de70:	83 c4 40             	add    esp,0x40
1003de73:	68 ac af 1a 10       	push   0x101aafac
1003de78:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003de7e:	6a 01                	push   0x1
1003de80:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003de86:	68 cc dc 1a 10       	push   0x101adccc
1003de8b:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003de91:	6a 00                	push   0x0
1003de93:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003de99:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003de9f:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003dea5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003dea8:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003deae:	6a 00                	push   0x0
1003deb0:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1003deb6:	6a 01                	push   0x1
1003deb8:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003debe:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003dec1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003dec7:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1003decd:	50                   	push   eax
1003dece:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003ded4:	68 c4 af 1a 10       	push   0x101aafc4
1003ded9:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003dedf:	6a 01                	push   0x1
1003dee1:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003dee7:	68 cc dc 1a 10       	push   0x101adccc
1003deec:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003def2:	6a 00                	push   0x0
1003def4:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003defa:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1003df00:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1003df06:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1003df09:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003df0f:	6a 00                	push   0x0
1003df11:	ff 35 90 64 22 10    	push   DWORD PTR ds:0x10226490
1003df17:	6a 01                	push   0x1
1003df19:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1003df1f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1003df22:	83 c4 48             	add    esp,0x48
1003df25:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1003df2b:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1003df31:	50                   	push   eax
1003df32:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003df38:	68 dc af 1a 10       	push   0x101aafdc
1003df3d:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003df43:	6a 01                	push   0x1
1003df45:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1003df4b:	68 cc dc 1a 10       	push   0x101adccc
1003df50:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1003df56:	6a 02                	push   0x2
1003df58:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
1003df5e:	83 c4 18             	add    esp,0x18
1003df61:	5e                   	pop    esi
1003df62:	ff 25 04 30 22 10    	jmp    DWORD PTR ds:0x10223004
