
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10070000 <.text+0x6f000>:
10070000:	8b 41 04             	mov    eax,DWORD PTR [ecx+0x4]
10070003:	8b 88 b8 00 00 00    	mov    ecx,DWORD PTR [eax+0xb8]
10070009:	85 c9                	test   ecx,ecx
1007000b:	74 21                	je     0x1007002e
1007000d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10070012:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
10070018:	03 c1                	add    eax,ecx
1007001a:	50                   	push   eax
1007001b:	e8 70 69 0a 00       	call   0x10116990
10070020:	68 7c 97 1b 10       	push   0x101b977c
10070025:	e8 66 69 0a 00       	call   0x10116990
1007002a:	83 c4 08             	add    esp,0x8
1007002d:	c3                   	ret
1007002e:	b8 68 af 1a 10       	mov    eax,0x101aaf68
10070033:	50                   	push   eax
10070034:	e8 57 69 0a 00       	call   0x10116990
10070039:	68 7c 97 1b 10       	push   0x101b977c
1007003e:	e8 4d 69 0a 00       	call   0x10116990
10070043:	83 c4 08             	add    esp,0x8
10070046:	c3                   	ret
