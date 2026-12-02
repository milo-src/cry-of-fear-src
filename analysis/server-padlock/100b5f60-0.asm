
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b5f60 <.text+0xb4f60>:
100b5f60:	55                   	push   ebp
100b5f61:	8b ec                	mov    ebp,esp
100b5f63:	83 ec 0c             	sub    esp,0xc
100b5f66:	56                   	push   esi
100b5f67:	57                   	push   edi
100b5f68:	8b f9                	mov    edi,ecx
100b5f6a:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
100b5f6d:	f3 0f 2c 86 58 02 00 	cvttss2si eax,DWORD PTR [esi+0x258]
100b5f74:	00 
100b5f75:	50                   	push   eax
100b5f76:	e8 35 02 00 00       	call   0x100b61b0
100b5f7b:	83 c4 04             	add    esp,0x4
100b5f7e:	39 86 48 02 00 00    	cmp    DWORD PTR [esi+0x248],eax
100b5f84:	0f 85 19 01 00 00    	jne    0x100b60a3
100b5f8a:	f3 0f 2c 86 5c 02 00 	cvttss2si eax,DWORD PTR [esi+0x25c]
100b5f91:	00 
100b5f92:	50                   	push   eax
100b5f93:	e8 18 02 00 00       	call   0x100b61b0
100b5f98:	83 c4 04             	add    esp,0x4
100b5f9b:	39 86 4c 02 00 00    	cmp    DWORD PTR [esi+0x24c],eax
100b5fa1:	0f 85 fc 00 00 00    	jne    0x100b60a3
100b5fa7:	f3 0f 2c 86 60 02 00 	cvttss2si eax,DWORD PTR [esi+0x260]
100b5fae:	00 
100b5faf:	50                   	push   eax
100b5fb0:	e8 fb 01 00 00       	call   0x100b61b0
100b5fb5:	83 c4 04             	add    esp,0x4
100b5fb8:	39 86 50 02 00 00    	cmp    DWORD PTR [esi+0x250],eax
100b5fbe:	0f 85 df 00 00 00    	jne    0x100b60a3
100b5fc4:	f3 0f 2c 86 64 02 00 	cvttss2si eax,DWORD PTR [esi+0x264]
100b5fcb:	00 
100b5fcc:	50                   	push   eax
100b5fcd:	e8 de 01 00 00       	call   0x100b61b0
100b5fd2:	83 c4 04             	add    esp,0x4
100b5fd5:	39 86 54 02 00 00    	cmp    DWORD PTR [esi+0x254],eax
100b5fdb:	0f 85 c2 00 00 00    	jne    0x100b60a3
100b5fe1:	6a 64                	push   0x64
100b5fe3:	6a 00                	push   0x0
100b5fe5:	83 ec 08             	sub    esp,0x8
100b5fe8:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100b5fef:	3f 
100b5ff0:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100b5ff7:	68 dc 20 1d 10       	push   0x101d20dc
100b5ffc:	6a 02                	push   0x2
100b5ffe:	ff b6 0c 02 00 00    	push   DWORD PTR [esi+0x20c]
100b6004:	e8 e7 69 04 00       	call   0x100fc9f0
100b6009:	83 c4 1c             	add    esp,0x1c
100b600c:	8b cf                	mov    ecx,edi
100b600e:	68 08 64 1b 10       	push   0x101b6408
100b6013:	e8 c8 03 00 00       	call   0x100b63e0
100b6018:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100b601b:	68 30 21 1a 10       	push   0x101a2130
100b6020:	6a 00                	push   0x0
100b6022:	c7 80 14 01 00 00 01 	mov    DWORD PTR [eax+0x114],0x1
100b6029:	00 00 00 
100b602c:	e8 2f 24 06 00       	call   0x10118460
100b6031:	8b f0                	mov    esi,eax
100b6033:	83 c4 08             	add    esp,0x8
100b6036:	85 f6                	test   esi,esi
100b6038:	74 53                	je     0x100b608d
100b603a:	6a 00                	push   0x0
100b603c:	ff 76 04             	push   DWORD PTR [esi+0x4]
100b603f:	e8 9c c5 f5 ff       	call   0x100125e0
100b6044:	83 c4 04             	add    esp,0x4
100b6047:	8d 88 50 23 00 00    	lea    ecx,[eax+0x2350]
100b604d:	e8 ee 16 f6 ff       	call   0x10017740
100b6052:	6a 05                	push   0x5
100b6054:	68 ff 00 00 00       	push   0xff
100b6059:	83 ec 08             	sub    esp,0x8
100b605c:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
100b6063:	8d 45 f4             	lea    eax,[ebp-0xc]
100b6066:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
100b606d:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
100b6074:	c7 44 24 04 00 00 20 	mov    DWORD PTR [esp+0x4],0x41200000
100b607b:	41 
100b607c:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100b6083:	50                   	push   eax
100b6084:	56                   	push   esi
100b6085:	e8 76 3b 06 00       	call   0x10119c00
100b608a:	83 c4 18             	add    esp,0x18
100b608d:	8b 07                	mov    eax,DWORD PTR [edi]
100b608f:	51                   	push   ecx
100b6090:	8b cf                	mov    ecx,edi
100b6092:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100b6099:	ff 50 08             	call   DWORD PTR [eax+0x8]
100b609c:	c7 47 78 b0 60 0b 10 	mov    DWORD PTR [edi+0x78],0x100b60b0
100b60a3:	5f                   	pop    edi
100b60a4:	5e                   	pop    esi
100b60a5:	8b e5                	mov    esp,ebp
100b60a7:	5d                   	pop    ebp
100b60a8:	c3                   	ret
