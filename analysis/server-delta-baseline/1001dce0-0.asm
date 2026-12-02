
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001dce0 <.text+0x1cce0>:
1001dce0:	55                   	push   ebp
1001dce1:	8b ec                	mov    ebp,esp
1001dce3:	83 3d 0c 2e 22 10 00 	cmp    DWORD PTR ds:0x10222e0c,0x0
1001dcea:	56                   	push   esi
1001dceb:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1001dcee:	75 13                	jne    0x1001dd03
1001dcf0:	56                   	push   esi
1001dcf1:	e8 ca 00 00 00       	call   0x1001ddc0
1001dcf6:	83 c4 04             	add    esp,0x4
1001dcf9:	c7 05 0c 2e 22 10 01 	mov    DWORD PTR ds:0x10222e0c,0x1
1001dd00:	00 00 00 
1001dd03:	53                   	push   ebx
1001dd04:	8b 5d 10             	mov    ebx,DWORD PTR [ebp+0x10]
1001dd07:	57                   	push   edi
1001dd08:	8b 7b 48             	mov    edi,DWORD PTR [ebx+0x48]
1001dd0b:	83 e7 0f             	and    edi,0xf
1001dd0e:	74 63                	je     0x1001dd73
1001dd10:	83 ff 01             	cmp    edi,0x1
1001dd13:	74 2a                	je     0x1001dd3f
1001dd15:	ff 35 e8 1a 21 10    	push   DWORD PTR ds:0x10211ae8
1001dd1b:	56                   	push   esi
1001dd1c:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001dd22:	ff 35 0c 1b 21 10    	push   DWORD PTR ds:0x10211b0c
1001dd28:	56                   	push   esi
1001dd29:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001dd2f:	ff 35 30 1b 21 10    	push   DWORD PTR ds:0x10211b30
1001dd35:	56                   	push   esi
1001dd36:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001dd3c:	83 c4 18             	add    esp,0x18
1001dd3f:	ff 35 54 1b 21 10    	push   DWORD PTR ds:0x10211b54
1001dd45:	56                   	push   esi
1001dd46:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001dd4c:	ff 35 78 1b 21 10    	push   DWORD PTR ds:0x10211b78
1001dd52:	56                   	push   esi
1001dd53:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001dd59:	ff 35 9c 1b 21 10    	push   DWORD PTR ds:0x10211b9c
1001dd5f:	56                   	push   esi
1001dd60:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001dd66:	83 c4 18             	add    esp,0x18
1001dd69:	83 ff 02             	cmp    edi,0x2
1001dd6c:	74 22                	je     0x1001dd90
1001dd6e:	83 ff 01             	cmp    edi,0x1
1001dd71:	74 1d                	je     0x1001dd90
1001dd73:	ff 35 c0 1b 21 10    	push   DWORD PTR ds:0x10211bc0
1001dd79:	56                   	push   esi
1001dd7a:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001dd80:	ff 35 e4 1b 21 10    	push   DWORD PTR ds:0x10211be4
1001dd86:	56                   	push   esi
1001dd87:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001dd8d:	83 c4 10             	add    esp,0x10
1001dd90:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1001dd93:	5f                   	pop    edi
1001dd94:	f3 0f 2c 48 5c       	cvttss2si ecx,DWORD PTR [eax+0x5c]
1001dd99:	f3 0f 2c 43 5c       	cvttss2si eax,DWORD PTR [ebx+0x5c]
1001dd9e:	5b                   	pop    ebx
1001dd9f:	3b c8                	cmp    ecx,eax
1001dda1:	75 10                	jne    0x1001ddb3
1001dda3:	ff 35 08 1c 21 10    	push   DWORD PTR ds:0x10211c08
1001dda9:	56                   	push   esi
1001ddaa:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001ddb0:	83 c4 08             	add    esp,0x8
1001ddb3:	5e                   	pop    esi
1001ddb4:	5d                   	pop    ebp
1001ddb5:	c3                   	ret
