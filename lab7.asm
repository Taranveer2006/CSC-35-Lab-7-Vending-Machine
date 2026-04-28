#---------------------------------------------------------------
# Lab 7: Vending Machine
#---------------------------------------------------------------
.intel_syntax noprefix

.data

# String Constants

 	title: .asciz "Fluff-a-matic Vending Machine\n"
 	centsMsg: .asciz "How many cents were entered: "
 	selectMsg: .asciz "Your selection: "
 	changeMsg: .asciz "Your change is "
 	centsWord: .asciz " cents\n"
 	dispMsg: .asciz "Dispensing:\n"
 	qtrLabel: .asciz " quarter(s)\n"
 	dimeLabel: .asciz " dime(s)\n"
 	nickLabel: .asciz " nickel(s)\n"
 	penLabel: .asciz " penny(s)\n"
 	insufFunds: .asciz "You have insufficient funds"

CatNip:

 	.asciz "1. Cat Nip (85 cents)\n"

String:

 	.asciz "2. String (25 cents)\n"

Ball:

 	.asciz "3. Bouncy Ball (60 cents)\n"

Snacks:

 	.asciz "4. Cat Snacks (42 cents)\n"

Items:

 	.quad CatNip
 	.quad String
 	.quad Ball
 	.quad Snacks

Costs:

 	.quad 85
 	.quad 25
 	.quad 60
 	.quad 42

Variables:

 	cents:     .quad 0
	choice:    .quad 0
	cost:      .quad 0
	change:    .quad 0
	quarters:  .quad 0
	dimes:     .quad 0
	nickels:   .quad 0
	pennies:   .quad 0

.text
.global Program

Program:

# Display Vending Machine

 	lea rcx, title
	call PrintStrZ

	lea rcx, [CatNip]
	call PrintStrZ

	lea rcx, [String]
	call PrintStrZ

	lea rcx, [Ball]
	call PrintStrZ

	lea rcx, [Snacks]
	call PrintStrZ

# Get User Input

	lea rcx, centsMsg
    	call PrintStrZ
   	call ScanInt64
   	mov cents, rcx

    	lea rcx, selectMsg
   	call PrintStrZ
   	call ScanInt64
   	mov choice, rcx

# Look Up Item Using Table

	mov r10, choice
	sub r10, 1
	mov choice, r10

	mov rcx, [Items + r10 * 8]
    	call PrintStrZ
    	mov rax, [Costs + r10 * 8]
    	mov cost, rax

# Calculate Change

	mov rax, cents
    	sub rax, cost
    	mov change, rax
    	cmp rax, 0
    	jl insufFundsLabel1
    	jmp calcChange

insufFundsLabel1:

	lea rcx, insufFunds
	call PrintStrZ
	jmp End

calcChange:

	lea rcx, changeMsg
	call PrintStrZ

	mov rcx, change
	call PrintInt64

	lea rcx, centsWord
	call PrintStrZ

# Make Change

	mov rax, change
    	xor rdx, rdx
    	mov rcx, 25
    	div rcx
    	mov quarters, rax
    	mov change, rdx

    	mov rax, change
    	xor rdx, rdx
    	mov rcx, 10
    	div rcx
    	mov dimes, rax
    	mov change, rdx

    	mov rax, change
    	xor rdx, rdx
    	mov rcx, 5
    	div rcx
    	mov nickels, rax
    	mov pennies, rdx

# Display Coin Breakdown

	lea rcx, dispMsg
	call PrintStrZ

	mov rcx, quarters
	call PrintInt64

	lea rcx, qtrLabel
	call PrintStrZ

	mov rcx, dimes
	call PrintInt64

	lea rcx, dimeLabel
	call PrintStrZ

	mov rcx, nickels
	call PrintInt64

	lea rcx, nickLabel
	call PrintStrZ

	mov rcx, pennies
	call PrintInt64

	lea rcx, penLabel
	call PrintStrZ

End:

	call ProgramEnd
