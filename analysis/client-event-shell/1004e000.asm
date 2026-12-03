
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1004e000 <.text+0x4d000>:
1004e000:	55                   	push   ebp
1004e001:	8b ec                	mov    ebp,esp
1004e003:	83 ec 0c             	sub    esp,0xc
1004e006:	ff 75 18             	push   DWORD PTR [ebp+0x18]
1004e009:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
1004e00e:	8d 45 f4             	lea    eax,[ebp-0xc]
1004e011:	ff 75 14             	push   DWORD PTR [ebp+0x14]
1004e014:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
1004e01b:	51                   	push   ecx
1004e01c:	c7 04 24 00 00 20 40 	mov    DWORD PTR [esp],0x40200000
1004e023:	50                   	push   eax
1004e024:	a1 54 27 1b 10       	mov    eax,ds:0x101b2754
1004e029:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1004e02c:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
1004e033:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1004e036:	f3 0f 11 45 f8       	movss  DWORD PTR [ebp-0x8],xmm0
1004e03b:	8b 80 c0 00 00 00    	mov    eax,DWORD PTR [eax+0xc0]
1004e041:	ff d0                	call   eax
1004e043:	83 c4 18             	add    esp,0x18
1004e046:	8b e5                	mov    esp,ebp
1004e048:	5d                   	pop    ebp
1004e049:	c3                   	ret
