
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10094020 <.text+0x93020>:
10094020:	55                   	push   ebp
10094021:	8b ec                	mov    ebp,esp
10094023:	83 ec 0c             	sub    esp,0xc
10094026:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
1009402a:	74 0e                	je     0x1009403a
1009402c:	c7 05 98 6b 55 10 00 	mov    DWORD PTR ds:0x10556b98,0x0
10094033:	00 00 00 
10094036:	8b e5                	mov    esp,ebp
10094038:	5d                   	pop    ebp
10094039:	c3                   	ret
1009403a:	83 3d 98 6b 55 10 00 	cmp    DWORD PTR ds:0x10556b98,0x0
10094041:	75 25                	jne    0x10094068
10094043:	8d 45 f4             	lea    eax,[ebp-0xc]
10094046:	50                   	push   eax
10094047:	ff 15 90 26 1b 10    	call   DWORD PTR ds:0x101b2690
1009404d:	8d 45 f4             	lea    eax,[ebp-0xc]
10094050:	68 60 6b 55 10       	push   0x10556b60
10094055:	50                   	push   eax
10094056:	e8 d5 cb ff ff       	call   0x10090c30
1009405b:	83 c4 0c             	add    esp,0xc
1009405e:	c7 05 98 6b 55 10 01 	mov    DWORD PTR ds:0x10556b98,0x1
10094065:	00 00 00 
10094068:	8b e5                	mov    esp,ebp
1009406a:	5d                   	pop    ebp
1009406b:	c3                   	ret
