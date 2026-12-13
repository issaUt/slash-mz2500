#include "slash_disk.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void mzd88_error(const char *message){
    fprintf(stderr,"error: %s\n",message);
    exit(1);
}

typedef struct {const char *name; int mode,len,load,exec; const unsigned char *data;} Item;
#include "assets.h"

int main(int argc,char **argv){
    uint8_t *input=source_ptr(), *buf=file_ptr();
    char *path=path_ptr();
    if(argc<4||argc>5){
        fprintf(stderr,"setup basic base|standard NEW.D88 BASIC.D88\nsetup sub|commands base|standard NEW.D88\n");
        return 2;
    }
    const int standard=!strcmp(argv[2],"standard");
    if(!standard&&strcmp(argv[2],"base"))mzd88_error("unknown preset");
    const Item *list;
    if(!strcmp(argv[1],"basic")&&argc==5){
        FILE *f=fopen(argv[4],"rb");
        if(!f||fread(input,1,MZD88_SIZE,f)!=MZD88_SIZE||fgetc(f)!=EOF||ferror(f))mzd88_error("expected single 2DD D88");
        fclose(f);
        list=standard?basic_standard:basic_base;
        strcpy(path,"SLASH BOOT " VERSION);
    }else if(!strcmp(argv[1],"sub")&&argc==4){
        list=standard?sub_standard:sub_base;
        strcpy(path,"BASIC SLASH " VERSION);
    }else if(!strcmp(argv[1],"commands")&&argc==4){
        list=standard?commands_standard:commands_base;
        strcpy(path,"SLASH CMD " VERSION);
    }else mzd88_error("invalid route or argument count");
#ifdef FIXED_TEST_TIME
    begin_disk(argc==5,2026,12,13,15,30);
#else
    time_t now=time(NULL);
    struct tm *d=localtime(&now);
    if(!d)mzd88_error("clock error");
    begin_disk(argc==5,d->tm_year+1900,d->tm_mon+1,d->tm_mday,d->tm_hour,d->tm_min);
#endif
    for(const Item *p=list;p->name;p++){
        strcpy(path,p->name);
        if(p->len)memcpy(buf,p->data,p->len);
        add_item(p->mode,p->len,p->load,p->exec);
    }
    uint8_t *image=finish_disk();
    FILE *out=fopen(argv[3],"wbx");
    if(!out)mzd88_error("cannot create output (already exists?)");
    size_t written=fwrite(image,1,MZD88_SIZE,out);
    int status=fclose(out);
    if(written!=MZD88_SIZE||status)mzd88_error("write failed");
    puts("D88 saved");
    return 0;
}
