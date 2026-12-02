
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10093d90 <.text+0x92d90>:
10093d90:	68 a8 ed 14 10       	push   0x1014eda8
10093d95:	ff 15 44 26 1b 10    	call   DWORD PTR ds:0x101b2644
10093d9b:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10093d9e:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
10093da3:	83 c4 04             	add    esp,0x4
10093da6:	0f 57 c9             	xorps  xmm1,xmm1
10093da9:	0f 2e c1             	ucomiss xmm0,xmm1
10093dac:	9f                   	lahf
10093dad:	f6 c4 44             	test   ah,0x44
10093db0:	7b 14                	jnp    0x10093dc6
10093db2:	e8 e9 1a ff ff       	call   0x100858a0
10093db7:	e8 c4 1b ff ff       	call   0x10085980
10093dbc:	e8 8f ea ff ff       	call   0x10092850
10093dc1:	e8 ca e5 ff ff       	call   0x10092390
