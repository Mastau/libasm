.text
.global ft_write

ft_write:
	movq $1, %rax
	syscall
	
	cmpq $0, %rax
	jl error
	ret

error:
	negq %rax
	movq $-1, %rax
	ret
