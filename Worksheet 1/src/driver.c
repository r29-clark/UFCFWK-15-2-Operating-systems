int __attribute__((cdec1)) asm_main(void);

int main(void){
    int ret_status;
    ret_status = asm_main();
    return ret_status;
}
