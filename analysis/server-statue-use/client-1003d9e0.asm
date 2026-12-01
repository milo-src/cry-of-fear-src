
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1003d9e0 <.text+0x3c9e0>:
1003d9e0:	55                   	push   ebp
1003d9e1:	8b ec                	mov    ebp,esp
1003d9e3:	81 ec 84 00 00 00    	sub    esp,0x84
1003d9e9:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1003d9ee:	33 c5                	xor    eax,ebp
1003d9f0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1003d9f3:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1003d9f6:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1003d9f9:	50                   	push   eax
1003d9fa:	e8 51 2e 04 00       	call   0x10080850
1003d9ff:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
1003da04:	83 c4 08             	add    esp,0x8
1003da07:	83 b8 54 14 00 00 00 	cmp    DWORD PTR [eax+0x1454],0x0
1003da0e:	0f 84 6d 01 00 00    	je     0x1003db81
1003da14:	e8 97 2e 04 00       	call   0x100808b0
1003da19:	8b 0d 00 26 1b 10    	mov    ecx,DWORD PTR ds:0x101b2600
1003da1f:	8b 89 54 14 00 00    	mov    ecx,DWORD PTR [ecx+0x1454]
1003da25:	89 81 c8 00 00 00    	mov    DWORD PTR [ecx+0xc8],eax
1003da2b:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
1003da30:	8b 88 54 14 00 00    	mov    ecx,DWORD PTR [eax+0x1454]
1003da36:	83 b9 c8 00 00 00 00 	cmp    DWORD PTR [ecx+0xc8],0x0
1003da3d:	75 3b                	jne    0x1003da7a
1003da3f:	8b 01                	mov    eax,DWORD PTR [ecx]
1003da41:	8b 40 28             	mov    eax,DWORD PTR [eax+0x28]
1003da44:	ff d0                	call   eax
1003da46:	84 c0                	test   al,al
1003da48:	74 12                	je     0x1003da5c
1003da4a:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
1003da4f:	6a 00                	push   0x0
1003da51:	8b 88 54 14 00 00    	mov    ecx,DWORD PTR [eax+0x1454]
1003da57:	8b 01                	mov    eax,DWORD PTR [ecx]
1003da59:	ff 50 24             	call   DWORD PTR [eax+0x24]
1003da5c:	8b 0d 00 26 1b 10    	mov    ecx,DWORD PTR ds:0x101b2600
1003da62:	e8 69 d0 06 00       	call   0x100aaad0
1003da67:	b8 01 00 00 00       	mov    eax,0x1
1003da6c:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1003da6f:	33 cd                	xor    ecx,ebp
1003da71:	e8 4a 68 07 00       	call   0x100b42c0
1003da76:	8b e5                	mov    esp,ebp
1003da78:	5d                   	pop    ebp
1003da79:	c3                   	ret
1003da7a:	e8 e1 2f 04 00       	call   0x10080a60
1003da7f:	50                   	push   eax
1003da80:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1003da86:	68 04 6b 14 10       	push   0x10146b04
1003da8b:	50                   	push   eax
1003da8c:	e8 6f ee fc ff       	call   0x1000c900
1003da91:	8d 8d 7c ff ff ff    	lea    ecx,[ebp-0x84]
1003da97:	83 c4 0c             	add    esp,0xc
1003da9a:	8d 51 01             	lea    edx,[ecx+0x1]
1003da9d:	0f 1f 00             	nop    DWORD PTR [eax]
1003daa0:	8a 01                	mov    al,BYTE PTR [ecx]
1003daa2:	41                   	inc    ecx
1003daa3:	84 c0                	test   al,al
1003daa5:	75 f9                	jne    0x1003daa0
1003daa7:	2b ca                	sub    ecx,edx
1003daa9:	83 f9 01             	cmp    ecx,0x1
1003daac:	0f 86 c1 00 00 00    	jbe    0x1003db73
1003dab2:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1003dab8:	50                   	push   eax
1003dab9:	e8 82 ab fc ff       	call   0x10008640
1003dabe:	83 c4 04             	add    esp,0x4
1003dac1:	85 c0                	test   eax,eax
1003dac3:	0f 84 82 00 00 00    	je     0x1003db4b
1003dac9:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
1003dace:	56                   	push   esi
1003dacf:	8b 80 54 14 00 00    	mov    eax,DWORD PTR [eax+0x1454]
1003dad5:	8b 80 d0 00 00 00    	mov    eax,DWORD PTR [eax+0xd0]
1003dadb:	8b 30                	mov    esi,DWORD PTR [eax]
1003dadd:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1003dae3:	50                   	push   eax
1003dae4:	e8 57 ab fc ff       	call   0x10008640
1003dae9:	83 c4 04             	add    esp,0x4
1003daec:	50                   	push   eax
1003daed:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
1003daf2:	8b 88 54 14 00 00    	mov    ecx,DWORD PTR [eax+0x1454]
1003daf8:	8b 89 d0 00 00 00    	mov    ecx,DWORD PTR [ecx+0xd0]
1003dafe:	ff 96 fc 01 00 00    	call   DWORD PTR [esi+0x1fc]
1003db04:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
1003db09:	8b 88 54 14 00 00    	mov    ecx,DWORD PTR [eax+0x1454]
1003db0f:	8b 01                	mov    eax,DWORD PTR [ecx]
1003db11:	8b 40 28             	mov    eax,DWORD PTR [eax+0x28]
1003db14:	ff d0                	call   eax
1003db16:	5e                   	pop    esi
1003db17:	84 c0                	test   al,al
1003db19:	75 66                	jne    0x1003db81
1003db1b:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
1003db20:	6a 01                	push   0x1
1003db22:	8b 88 54 14 00 00    	mov    ecx,DWORD PTR [eax+0x1454]
1003db28:	8b 01                	mov    eax,DWORD PTR [ecx]
1003db2a:	ff 50 24             	call   DWORD PTR [eax+0x24]
1003db2d:	8b 0d 00 26 1b 10    	mov    ecx,DWORD PTR ds:0x101b2600
1003db33:	e8 98 cf 06 00       	call   0x100aaad0
1003db38:	b8 01 00 00 00       	mov    eax,0x1
1003db3d:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1003db40:	33 cd                	xor    ecx,ebp
1003db42:	e8 79 67 07 00       	call   0x100b42c0
1003db47:	8b e5                	mov    esp,ebp
1003db49:	5d                   	pop    ebp
1003db4a:	c3                   	ret
1003db4b:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1003db51:	50                   	push   eax
1003db52:	68 08 6b 14 10       	push   0x10146b08
1003db57:	ff 15 a8 26 1b 10    	call   DWORD PTR ds:0x101b26a8
1003db5d:	83 c4 08             	add    esp,0x8
1003db60:	b8 01 00 00 00       	mov    eax,0x1
1003db65:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1003db68:	33 cd                	xor    ecx,ebp
1003db6a:	e8 51 67 07 00       	call   0x100b42c0
1003db6f:	8b e5                	mov    esp,ebp
1003db71:	5d                   	pop    ebp
1003db72:	c3                   	ret
1003db73:	68 1c 6b 14 10       	push   0x10146b1c
1003db78:	ff 15 a8 26 1b 10    	call   DWORD PTR ds:0x101b26a8
1003db7e:	83 c4 04             	add    esp,0x4
1003db81:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1003db84:	b8 01 00 00 00       	mov    eax,0x1
1003db89:	33 cd                	xor    ecx,ebp
1003db8b:	e8 30 67 07 00       	call   0x100b42c0
1003db90:	8b e5                	mov    esp,ebp
1003db92:	5d                   	pop    ebp
1003db93:	c3                   	ret
