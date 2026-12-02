
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10090740 <.text+0x8f740>:
10090740:	55                   	push   ebp
10090741:	8b ec                	mov    ebp,esp
10090743:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10090746:	ff 75 10             	push   DWORD PTR [ebp+0x10]
10090749:	e8 02 01 ff ff       	call   0x10080850
1009074e:	83 c4 08             	add    esp,0x8
10090751:	e8 5a 01 ff ff       	call   0x100808b0
10090756:	83 3d b0 58 54 10 03 	cmp    DWORD PTR ds:0x105458b0,0x3
1009075d:	75 0f                	jne    0x1009076e
1009075f:	c7 05 c0 58 54 10 01 	mov    DWORD PTR ds:0x105458c0,0x1
10090766:	00 00 00 
10090769:	a3 c4 58 54 10       	mov    ds:0x105458c4,eax
1009076e:	b8 01 00 00 00       	mov    eax,0x1
10090773:	5d                   	pop    ebp
10090774:	c3                   	ret
