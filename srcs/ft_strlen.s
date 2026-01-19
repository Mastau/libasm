.text
.global ft_strlen

ft_strlen:
	movq $0, %rax

compare:
	cmpb $0, (%rdi, %rax)
	je done
	incq %rax
	jmp compare

done:
	ret
