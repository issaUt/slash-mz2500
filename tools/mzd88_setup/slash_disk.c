// slash用のD88生成。ネイティブ版とブラウザで同じコードを使う。
#include "slash_disk.h"
#include <string.h>
#ifdef __wasm__
__attribute__((import_module("env"),import_name("fail"),noreturn))
void disk_error(const char *);
void mzd88_error(const char *message) { disk_error(message); }
#endif
static uint16_t le16(const uint8_t *p) { return p[0] | (p[1]<<8); }
static void put_le32(uint8_t *p,uint32_t value) {
    for(int i=0;i<4;i++) p[i]=(uint8_t)(value>>(8*i));
}
static uint8_t *image;

static uint8_t input[MZD88_SIZE], buf[65536], embedded[32];
static char path[512];
static int base, boot, bridge;
static const char *keep[]={"algo manager","algo editor","calender","color simulation","directory","\x93\x64\x91\xec(calculator)"};

uint8_t *source_ptr(void){return input;}
uint8_t *file_ptr(void){return buf;}
char *path_ptr(void){return path;}

// 元のIPL領域とALGOのブロックだけを予約する。元画像には書き戻さない。
static void prepare_boot(void){
    uint8_t r[256], b[256], used[MZD88_DATA]={0};
    for(int t=0;t<160;t++){
        uint8_t off[4];put_le32(off,(uint32_t)mzd88_sector_offset(t,1));
        if(memcmp(input+32+4*t,off,4))mzd88_error("invalid track");
        for(int s=1;s<=16;s++){
            uint8_t *p=input+mzd88_sector_offset(t,s);
            if(p[0]!=t/2||p[1]!=t%2||p[2]!=s||p[3]!=1||le16(p+4)!=16||p[8]||le16(p+14)!=256)mzd88_error("invalid sector");
        }
    }
    uint8_t size[4];put_le32(size,MZD88_SIZE);
    if(input[27]!=16||memcmp(input+28,size,4))mzd88_error("invalid D88");
    memcpy(image,input,MZD88_SIZE);
    mzd88_read(0,r);mzd88_read(15,b);
    int n=0;
    while(n<16&&r[32+n]!=255){if(r[32+n]>63)mzd88_error("invalid IPL page");n++;}
    base=b[1];
    if(memcmp(r+1,"IPLPRO",6)||!n||le16(r+30)!=16||16+n*32!=base*2||
       base<MZD88_FIRST||b[255]!=1||le16(b+4)!=MZD88_BLOCKS)mzd88_error("invalid boot disk");
    memset(used,1,base-MZD88_FIRST);
    unsigned seen=0;
    for(int i=0;i<64;i++){
        char name[18];
        uint8_t raw[32];
        if(!mzd88_root_entry(i,name,raw))continue;
        int k=0;while(k<6&&strcmp(keep[k],name))k++;
        if(k==6){mzd88_clear_root_entry(i);continue;}
        int record=le16(raw+30), length=le16(raw+20);
        if((seen&(1u<<k))||raw[0]!=1||record%2)mzd88_error("invalid ALGO entry");
        seen|=1u<<k;
        int count=length?(length+511)/512:1;
        for(int j=0;j<count;j++){
            int block=record/2+j, bit=block-base;
            if(bit<0||block>=MZD88_BLOCKS||used[block-MZD88_FIRST]||
               !(b[6+bit/8]&(1<<(bit%8))))mzd88_error("invalid ALGO allocation");
            used[block-MZD88_FIRST]=1;
        }
    }
    if(seen!=63)mzd88_error("missing ALGO");
    memset(r,0xbf,256);
    for(int i=1;i<15;i++)mzd88_write(i,r);
    for(int i=base;i<MZD88_BLOCKS;i++)if(!used[i-MZD88_FIRST]){
        mzd88_write(2*i,r);mzd88_write(2*i+1,r);
    }
    mzd88_read(25,r);r[0]=3;mzd88_write(25,r);
    mzd88_set_bitmap(used);
}

void begin_disk(int is_boot,int year,int month,int day,int hour,int minute){
    struct tm setup_clock={0};
    setup_clock.tm_year=year-1900;setup_clock.tm_mon=month-1;setup_clock.tm_mday=day;
    setup_clock.tm_hour=hour;setup_clock.tm_min=minute;
    boot=is_boot;bridge=0;base=MZD88_FIRST;
    image=mzd88_blank(&setup_clock);
    if(boot)prepare_boot();
    else {
        // 非起動媒体の予約領域はWeb版のゼロ初期値に合わせる。
        uint8_t zero[256]={0};
        for(int r=24;r<MZD88_FIRST*2;r++)mzd88_write(r,zero);
    }
    image[26]=0;memset(image,0,17);
    memcpy(image,path,strlen(path)>17?17:strlen(path));
}

// 配布するOBJだけに純正LOCKを設定する。既存のALGOや階層下のデータには触れない。
static void protect_item(const uint8_t raw[32]){
    const char *slash=strchr(path,'/');
    int start=16;
    if(slash){
        if(strchr(slash+1,'/') || (strncmp(path,"bin/",4) && strncmp(path,"smusic/",7)))return;
        char name[18];uint8_t entry[32];
        int found=0;
        for(int i=0;i<64;i++){
            if(mzd88_root_entry(i,name,entry) && entry[0]==15 &&
               strlen(name)==(size_t)(slash-path) && !strncmp(name,path,strlen(name))){
                start=le16(entry+30);found=1;break;
            }
        }
        if(!found){mzd88_error("missing command directory");return;}
    }else if(strcmp(path,"SLASH") && strcmp(path,"slashkrn") && strcmp(path,"slash6000"))return;
    for(int record=start;record<start+8;record++){
        uint8_t sector[256];
        mzd88_read(record,sector);
        for(int off=0;off<256;off+=32){
            if(memcmp(sector+off,raw,32))continue;
            sector[off+18]|=1;
            mzd88_write(record,sector);
            return;
        }
    }
    mzd88_error("missing file to protect");
}

void add_item(int mode,int length,int load,int exec){
    if(mode==15){mzd88_mkdir(path);return;}
    if(mode<1||mode>4||length<0||length>65535)mzd88_error("invalid file");
    uint8_t raw[32];
    mzd88_add(path,buf,length,mode,load,exec,raw);
    if(mode==1 || !strcmp(path,"bin/ERRORS.MSG"))protect_item(raw);
    if(boot&&!strcmp(path,"SLASHBOOT")){
        mzd88_add("slash           ",buf,length,mode,load,exec,embedded);
        embedded[0]=4;embedded[17]=0;bridge=1;
        uint8_t r[256]={0};memcpy(r,embedded,32);
        r[32]=8;r[33]=9;r[34]=255;r[49]=8;r[50]=9;mzd88_write(3,r);
    }
}

// BASIC起動ディスクのビットマップはIPL直後が先頭。
uint8_t *finish_disk(void){
    if(boot){
        if(!bridge)mzd88_error("missing SLASHBOOT");
        uint8_t b[256], used[MZD88_DATA];
        mzd88_bitmap(used);mzd88_read(15,b);b[1]=(uint8_t)base;
        memset(b+6,0,249);
        for(int i=0;i<MZD88_BLOCKS-base;i++)if(used[i+base-MZD88_FIRST])b[6+i/8]|=1<<(i%8);
        mzd88_write(15,b);
    }
    return image;
}
