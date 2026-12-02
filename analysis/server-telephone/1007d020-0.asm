
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007d020 <.text+0x7c020>:
1007d020:	56                   	push   esi
1007d021:	8b f1                	mov    esi,ecx
1007d023:	57                   	push   edi
1007d024:	8d 8e dc 00 00 00    	lea    ecx,[esi+0xdc]
1007d02a:	e8 51 a7 f9 ff       	call   0x10017780
1007d02f:	85 c0                	test   eax,eax
1007d031:	74 4f                	je     0x1007d082
1007d033:	8b 06                	mov    eax,DWORD PTR [esi]
1007d035:	51                   	push   ecx
1007d036:	8b ce                	mov    ecx,esi
1007d038:	c7 46 78 a0 cb 07 10 	mov    DWORD PTR [esi+0x78],0x1007cba0
1007d03f:	c7 04 24 33 33 c3 40 	mov    DWORD PTR [esp],0x40c33333
1007d046:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007d049:	8d 8e dc 00 00 00    	lea    ecx,[esi+0xdc]
1007d04f:	e8 4c a7 f9 ff       	call   0x100177a0
1007d054:	6a 64                	push   0x64
1007d056:	6a 00                	push   0x0
1007d058:	83 ec 08             	sub    esp,0x8
1007d05b:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1007d05e:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007d065:	3f 
1007d066:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007d06d:	68 1c c6 1b 10       	push   0x101bc61c
1007d072:	6a 00                	push   0x0
1007d074:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1007d07a:	e8 71 f9 07 00       	call   0x100fc9f0
1007d07f:	83 c4 1c             	add    esp,0x1c
1007d082:	5f                   	pop    edi
1007d083:	5e                   	pop    esi
1007d084:	c3                   	ret
