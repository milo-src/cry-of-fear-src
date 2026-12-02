
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008cee0 <.text+0x8bee0>:
1008cee0:	55                   	push   ebp
1008cee1:	8b ec                	mov    ebp,esp
1008cee3:	81 ec 14 0c 00 00    	sub    esp,0xc14
1008cee9:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1008ceee:	33 c5                	xor    eax,ebp
1008cef0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1008cef3:	56                   	push   esi
1008cef4:	57                   	push   edi
1008cef5:	8b f9                	mov    edi,ecx
1008cef7:	89 bd 18 f4 ff ff    	mov    DWORD PTR [ebp-0xbe8],edi
1008cefd:	ff 15 c8 57 54 10    	call   DWORD PTR ds:0x105457c8
1008cf03:	89 47 30             	mov    DWORD PTR [edi+0x30],eax
1008cf06:	85 c0                	test   eax,eax
1008cf08:	0f 84 ed 04 00 00    	je     0x1008d3fb
1008cf0e:	8b 4f 18             	mov    ecx,DWORD PTR [edi+0x18]
1008cf11:	89 8d 3c f4 ff ff    	mov    DWORD PTR [ebp-0xbc4],ecx
1008cf17:	8b 0d c0 2b 54 10    	mov    ecx,DWORD PTR ds:0x10542bc0
1008cf1d:	85 c9                	test   ecx,ecx
1008cf1f:	74 0b                	je     0x1008cf2c
1008cf21:	3b c8                	cmp    ecx,eax
1008cf23:	75 07                	jne    0x1008cf2c
1008cf25:	c7 47 18 00 00 00 00 	mov    DWORD PTR [edi+0x18],0x0
1008cf2c:	ff 15 d4 57 54 10    	call   DWORD PTR ds:0x105457d4
1008cf32:	3b 47 30             	cmp    eax,DWORD PTR [edi+0x30]
1008cf35:	75 0d                	jne    0x1008cf44
1008cf37:	f6 05 dc d1 18 10 01 	test   BYTE PTR ds:0x1018d1dc,0x1
1008cf3e:	0f 85 b7 04 00 00    	jne    0x1008d3fb
1008cf44:	83 3d c0 58 54 10 00 	cmp    DWORD PTR ds:0x105458c0,0x0
1008cf4b:	74 22                	je     0x1008cf6f
1008cf4d:	ff 15 d4 26 1b 10    	call   DWORD PTR ds:0x101b26d4
1008cf53:	85 c0                	test   eax,eax
1008cf55:	74 18                	je     0x1008cf6f
1008cf57:	05 48 0b 00 00       	add    eax,0xb48
1008cf5c:	c7 05 c0 58 54 10 00 	mov    DWORD PTR ds:0x105458c0,0x0
1008cf63:	00 00 00 
1008cf66:	50                   	push   eax
1008cf67:	e8 14 ec fb ff       	call   0x1004bb80
1008cf6c:	83 c4 04             	add    esp,0x4
