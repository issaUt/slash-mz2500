// D88 writer: issaUt/mz2500-tools slash_disk.c (MIT), WebAssembly.
// D88/MZ filesystem layout follows issaUt/mz2500-tools (MIT).
// This module contains no BASIC, IPL, IOCS or ALGO image data.
(() => {
    'use strict';
    const HEADER = 0x2b0, TRACK = 16 * 272, SIZE = HEADER + 160 * TRACK;
    const RECORDS = 2560, BLOCKS = 1280, BASE = 24;
    const keepNames = ['algo manager', 'algo editor', 'calender', 'color simulation', 'directory', '電卓(calculator)'];
    const required = ['SLASH', 'SLASHBOOT', 'slashkrn', 'SLASH.CFG', 'SLASH.RC', 'bin/cp', 'bin/rm', 'bin/ls'];
    const fail = message => { throw new Error(message); };
    const u16 = (a, p) => a[p] | a[p + 1] << 8;
    const u32 = (a, p) => new DataView(a.buffer, a.byteOffset, a.byteLength).getUint32(p, true);

    const equal = (a, b) => a.length === b.length && a.every((v, i) => v === b[i]);
    const ascii = a => String.fromCharCode(...a);
    const hash = async bytes => Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256', bytes)), v => v.toString(16).padStart(2, '0')).join('');
    const sjis = new TextDecoder('shift_jis', {fatal: true});
    function offset(record) {
        const cylinder = Math.floor(record / 32), side = record % 32 < 16 ? 1 : 0;
        return HEADER + (cylinder * 2 + side) * TRACK + (record % 16) * 272 + 16;
    }
    function decode(source) {
        if (!(source instanceof Uint8Array) || source.length !== SIZE || u32(source, 0x1c) !== SIZE || source[0x1b] !== 0x10)
            fail('BASIC-M25 V2の標準2DD・単一D88を選んでください。');
        for (let t = 0; t < 160; t++) {
            if (u32(source, 0x20 + 4 * t) !== HEADER + t * TRACK) fail('対応していないD88のトラック配置です。');
            for (let s = 0; s < 16; s++) {
                const p = HEADER + t * TRACK + s * 272;
                if (source[p] !== (t >> 1) || source[p+1] !== (t & 1) || source[p+2] !== s+1 || source[p+3] !== 1 ||
                    u16(source, p+4) !== 16 || u16(source, p+14) !== 256 || source[p+8] !== 0)
                    fail('セクタ形式が異なるか、読取りエラーのあるD88です。');
            }
        }
        const data = new Uint8Array(RECORDS * 256);
        for (let r = 0; r < RECORDS; r++) for (let j = 0, p = offset(r); j < 256; j++) data[r*256+j] = source[p+j] ^ 255;
        return data;
    }
    function entry(data, dir, index) {
        const at = dir * 256 + index * 32, raw = data.slice(at, at+32), mode = raw[0];
        let end = 1; while (end < 18 && raw[end] !== 0 && raw[end] !== 13) end++;
        let name = '';
        if (mode !== 0 && mode !== 0x80) {
            try { name = sjis.decode(raw.subarray(1, end)); } catch { fail('ディレクトリのファイル名が不正です。'); }
        }
        return {at, raw, mode, name, length:u16(raw,20), load:u16(raw,22), exec:u16(raw,24), record:u16(raw,30)};
    }
    function entries(data, dir=16) {
        return Array.from({length:64}, (_,i) => entry(data,dir,i)).filter(e => e.mode !== 0 && e.mode !== 0x80);
    }
    function contents(data, e) {
        const size = e.mode === 4 ? e.length * 32 : e.length;
        if (size > data.length) fail('ファイルの長さが不正です。');
        const out = new Uint8Array(size);
        function record(r) {
            if (!Number.isInteger(r) || r < 0 || r >= RECORDS) fail('ファイルの記録位置が範囲外です。');
            return data.subarray(r*256,(r+1)*256);
        }
        if (e.mode === 3) {
            let r = e.record; const seen = new Set();
            for (let pos=0; pos<size; pos+=254) {
                if (r < 48 || seen.has(r)) fail('BSDのレコード連鎖が不正です。');
                seen.add(r); const part=record(r); out.set(part.subarray(0,Math.min(254,size-pos)),pos);r=u16(part,254);
            }
        } else if (e.mode === 4) {
            const table=record(e.record);
            for(let pos=0;pos<size;pos+=4096){
                if(pos/4096>=128)fail('BRDが大きすぎます。');
                const r=u16(table,pos/4096*2), count=Math.min(4096,size-pos);
                if(r<48||r*256+count>data.length)fail('BRDの記録位置が不正です。');
                out.set(data.subarray(r*256,r*256+count),pos);
            }
        } else {
            if(e.record%2 || e.record<48 || e.record*256+size>data.length)fail('連続ファイルの記録位置が不正です。');
            out.set(data.subarray(e.record*256,e.record*256+size));
        }
        return out;
    }
    function initial(source) {
        const data=decode(source), h=data.subarray(0,256), b=data.slice(15*256,16*256);
        if(ascii(h.subarray(1,7))!=='IPLPRO')fail('IPLPROを持つBASIC起動ディスクではありません。');
        let count=0;while(count<16 && h[32+count]!==255){if(h[32+count]>63)fail('IPLのページ指定が不正です。');count++;}
        const base=b[1], end=u16(h,30)+count*32;
        if(!count || u16(h,30)!==16 || end!==base*2 || base<24 || base>=256 || b[255]!==1 || u16(b,4)!==BLOCKS)
            fail('対応していないBASICディスクのIPL／データ配置です。');
        const root=entries(data), used=new Uint8Array(BLOCKS-BASE), preserved=[];
        used.fill(1,0,base-BASE);
        for(const name of keepNames){
            const matches=root.filter(e=>e.name===name);
            if(matches.length!==1 || matches[0].mode!==1)fail('必要なALGOファイルがありません: '+name);
            const e=matches[0], bytes=contents(data,e), first=e.record/2, length=Math.max(1,Math.ceil(e.length/512));
            for(let block=first;block<first+length;block++){
                const i=block-base;
                if(block<base||block>=BLOCKS||used[block-BASE]||!(b[6+(i>>3)]&(1<<(i&7))))fail('ALGOファイルの割当が不正です。');
                used[block-BASE]=1;
            }
            preserved.push({name,bytes,raw:e.raw,at:e.at});
        }
        return {data,base,end,used,preserved};
    }
    function pathParts(path){
        if(typeof path!=='string'||!path||path.startsWith('/')||path.includes('\\'))fail('slash収録データのパスが不正です。');
        const parts=path.split('/');
        if(parts.some(p=>!p||p==='.'||p==='..'||p.length>16||/[^\x20-\x7e]|[\\/:*?"<>|]/.test(p)))fail('slash収録データのファイル名が不正です。');
        return parts;
    }
    function abiValid(bytes, e){
        if(e.mode!==1||e.executable===false||['SLASH','SLASHBOOT'].includes(e.path)||e.path.startsWith('fuzzy/'))return;
        if(bytes.length<16)fail('ABIフッタがありません: '+e.path);
        const t=bytes.subarray(bytes.length-16), magic=ascii(t.subarray(0,8));
        if(magic==='slashAPP'){
            if(t[8]!==1||(t[9]&0xf9)||u16(t,10)!==e.load||u16(t,12)||u16(t,14)||bytes.length>49152)fail('APPのABIが不正です: '+e.path);
        }else if(magic!=='slashCMD'||![6,7].includes(t[8])||t[9]>2||bytes.length>(t[8]===6?8192:16384)||
            (t[8]===7&&bytes.length>8192&&t[9]===1)||u16(t,10)!==0xe000||u16(t,12)<1||u16(t,12)>4096||
            u16(t,14)<1||u16(t,14)>992||e.load!==0x6000||e.exec!==0x6000)fail('コマンドのABIが不正です: '+e.path);
    }
    async function payload(bundle,route){
        if(!bundle||bundle.schema!==1||!Array.isArray(bundle.entries)||!/^\d+\.\d+(?:\.\d+)?$/.test(bundle.version)||bundle.entries.length>256)
            fail('slash収録データの形式が不正です。');
        const result=[], seen=new Set();let total=0;
        for(const e of bundle.entries){
            if(!e||typeof e!=='object')fail('slash収録データの項目が不正です。');
            pathParts(e.path);if(seen.has(e.path)||keepNames.includes(e.path)||e.path==='slash'||e.path.trim()==='slash')fail('収録ファイルが重複または予約名です: '+e.path);
            seen.add(e.path);
            if(![1,2,3,4].includes(e.mode)||![e.load,e.exec,e.bytes].every(Number.isInteger)||e.load<0||e.load>65535||e.exec<0||e.exec>65535||
                e.bytes<0||e.bytes>65535||typeof e.data!=='string'||e.data.length>90000||!/^[a-f0-9]{64}$/.test(e.sha256))fail('収録ファイルの情報が不正です。');
            let bytes;try{bytes=Uint8Array.from(atob(e.data),ch=>ch.charCodeAt(0));}catch{fail('収録ファイルを読み込めません。');}
            total+=bytes.length;if(total>640*1024||bytes.length!==e.bytes||await hash(bytes)!==e.sha256)fail('収録ファイルのサイズ／ハッシュが一致しません: '+e.path);
            if(e.executable===false&&(e.load||e.exec))fail('データファイルの実行指定が不正です。');
            if(route!=='sub' || !['slash6000','slashinput'].includes(e.path))abiValid(bytes,e);
            if(e.mode===3&&!e.path.endsWith('.BBC')&&bytes.includes(10))fail('テキストに未変換の改行があります: '+e.path);
            result.push({...e,bytes});
        }
        if(route!=='basic'){
            const loaders = route==='sub' ? [['slashkrn',1,0x6000,16384],['slash6000',1,0x6000,16384],['slashinput',1,0xa000,8192],['StartSlash.bas',3,0,65535],['SLASH.CFG',3,0,65535]] : [];
            for(const [path,mode,address,max] of loaders){
                const e=result.find(f=>f.path===path);
                if(!e||e.mode!==mode||e.load!==address||e.exec!==address||!e.bytes.length||e.bytes.length>max)fail('サブプロセス版の構成が不正です: '+path);
            }
            if(!result.some(e=>e.path.startsWith('bin/')&&e.mode===1) ||
                result.some(e=>!e.path.startsWith('bin/')&&!loaders.some(([p])=>p===e.path)))fail('収録コマンドを確認してください。');
            return result;
        }
        if(required.some(p=>!seen.has(p)))fail('slashの起動に必要なファイルが不足しています。');
        const bridge=result.find(e=>e.path==='SLASHBOOT');
        if(bridge.mode!==1||bridge.load!==0x2000||bridge.exec!==0x2000||!bridge.bytes.length||bridge.bytes.length>8192)fail('SLASHBOOTの配置が不正です。');
        const shell=result.find(e=>e.path==='SLASH');
        if(shell.mode!==1||shell.load!==0x4000||shell.exec!==0x4000||!shell.bytes.length||shell.bytes.length>49152)fail('4000H起動用のSLASHを指定してください。');
        return result;
    }
    // 生成はmzd88のC版。入力と生成結果は独立した読取り処理で検査する。
    const wasmBytes = 'MZD88_WASM_BASE64';
    let modulePromise;
    async function create(input,bundle,options={}){
        const route=options.route??'basic', boot=route==='basic';
        if(!['basic','sub','commands'].includes(route))fail('未対応の生成方法です。');
        if(boot&&(!input||input.byteLength!==SIZE))fail('BASIC-M25 V2の標準2DD・単一D88を選んでください。');
        const source=boot?new Uint8Array(input).slice():null;
        const before=boot?await hash(source):null;
        const {data:original,end,preserved}=boot?initial(source):{end:0,preserved:[]};
        const list=await payload(bundle,route), date=options.date||new Date();
        modulePromise??=WebAssembly.compile(Uint8Array.from(atob(wasmBytes),c=>c.charCodeAt(0)));
        let api;
        const instance=await WebAssembly.instantiate(await modulePromise,{env:{fail(p){
            const bytes=new Uint8Array(api.memory.buffer,p);
            fail('D88作成エラー '+ascii(bytes.subarray(0,bytes.indexOf(0))));
        }}});
        api=instance.exports;
        function write(p,data){new Uint8Array(api.memory.buffer,p,data.length).set(data);}
        function setPath(path){
            if(path.length>=512)fail('パスが長すぎます。');
            write(api.path_ptr(),Uint8Array.from(path+'\0',c=>c.charCodeAt(0)));
        }
        setPath(({basic:'SLASH BOOT ',sub:'BASIC SLASH ',commands:'SLASH CMD '})[route]+bundle.version);
        if(boot)write(api.source_ptr(),source);
        api.begin_disk(+boot,date.getFullYear(),date.getMonth()+1,date.getDate(),date.getHours(),date.getMinutes());
        function add(e){
            setPath(e.path);write(api.file_ptr(),e.bytes);
            api.add_item(e.mode,e.bytes.length,e.load,e.exec);
        }
        if(boot)add(list.find(e=>e.path==='SLASHBOOT'));
        const dirs=[...new Set(list.flatMap(e=>{const p=pathParts(e.path);return p.slice(0,-1).map((_,i)=>p.slice(0,i+1).join('/'));}))].sort((a,b)=>a.split('/').length-b.split('/').length);
        for(const path of dirs){setPath(path);api.add_item(15,0,0,0);}
        for(const e of list)if(e.path!=='SLASHBOOT')add(e);
        const addr=api.finish_disk(),output=new Uint8Array(api.memory.buffer,addr,SIZE).slice();
        // Reopen the completed image and verify payloads and preserved system data.
        const check=decode(output);
        for(const e of list){const parts=pathParts(e.path);let dir=16;
            for(const p of parts.slice(0,-1)){const item=entries(check,dir).find(e=>e.name===p);if(!item||item.mode!==15)fail('生成後のディレクトリ検査に失敗しました。');dir=item.record;}
            const item=entries(check,dir).find(v=>v.name===parts.at(-1));
            const actual=item&&contents(check,item);
            if(!item||item.mode!==e.mode||item.load!==e.load||item.exec!==e.exec||!equal(actual.subarray(0,e.bytes.length),e.bytes))fail('生成後のファイル検査に失敗しました: '+e.path);
        }
        for(const old of preserved){const e=entries(check).find(e=>e.name===old.name);if(!e||!equal(e.raw,old.raw)||!equal(contents(check,e),old.bytes))fail('ALGO保持検査に失敗しました。');}
        for(let r=0;r<end;r++){
            if(r>=1&&r<24)continue;
            const expected=original.slice(r*256,(r+1)*256);if(r===25)expected[0]=3;
            if(!equal(check.subarray(r*256,(r+1)*256),expected))fail('IOCS/IPLの保持検査に失敗しました。');
        }
let embedded;
if(boot){
    const label=entries(check).find(e=>e.name==='slash'.padEnd(16,' '));
    if(!label||!equal(contents(check,label),list.find(e=>e.path==='SLASHBOOT').bytes))fail('起動用ファイルの照合に失敗しました。');
    embedded=label.raw.slice();embedded[0]=4;embedded[17]=0;
}
if(boot&&(!equal(check.subarray(3*256,3*256+32),embedded)||!equal(check.subarray(3*256+32,3*256+35),Uint8Array.from([8,9,255]))))fail('起動情報の検査に失敗しました。');
        const report={version:bundle.version,sourceSha256:before,diskSha256:await hash(output),route,usedKB:u16(check,15*256+2)/2,preservedAlgoFiles:preserved.length,payloads:list.length,iplEndRecord:end};
        return {bytes:output,report};
    }
    globalThis.slashInstall={size:SIZE,create};
})();
