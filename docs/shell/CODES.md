# エラーコード早見表

開発用のメッセージ表から分野と番号の順に収録しました。別配布の機能も含みます。番号は16進4桁で、分野と組にして引いてください。表にないコードは意味を推定していません。[切分けの手順](ERRORS.md)も参照してください。

## application

|番号|表示文|
|---|---|
|0001|No matching files|
|0002|No safe RAM buffer|
|0003|Invalid IOCS stack|
|0004|Path too long|
|0007|Unsupported or damaged media geometry|
|000D|Stop playback first|
|000E|Required sound API unavailable|
|000F|Graphics setup unavailable|
|0010|Sound data upload incomplete|
|0011|Editor storage initialization failed|

## cp

|番号|表示文|
|---|---|
|0001|No matching files|

## device

|番号|表示文|
|---|---|
|9001|Invalid device request|
|9002|Device unavailable|
|9003|Device busy|
|9004|Protocol error|
|9005|Device timeout|

## driver

|番号|表示文|
|---|---|
|9201|Driver slots full|
|9202|Not enough RAM|
|9203|Driver busy|
|9204|Driver not loaded|

## file

|番号|表示文|
|---|---|
|00A8|File not found|
|0100|Input file slot busy|
|0101|Unexpected file type|
|0102|Reader is not open|
|0106|Destination already exists|
|9611|Path too long|
|9705|File not found|
|970B|Host I/O error|
|970C|Destination already exists|
|9712|Share read-only. Run drvfile -r then drvfile -w to write.|
|9715|Directory not empty|
|9A02|Invalid file service request|
|9A04|File service operation unavailable|
|9A05|Invalid file service state|

## file-config

|番号|表示文|
|---|---|
|9A04|Share busy. Check other emulators for drvfile -w or open files.|
|9A0F|Shared folder not found|
|9A10|Shared folder access denied|
|9A11|Invalid shared folder path|
|9A12|Unsupported shared folder filesystem|
|9A13|Path cannot be converted to CP932|

## float

|番号|表示文|
|---|---|
|8203|Capability query unsupported; update device|
|8208|Math domain error|

## format

|番号|表示文|
|---|---|
|FF01|Media verification mismatch|

## grload

|番号|表示文|
|---|---|
|9401|Invalid image format or mode|
|9402|Unexpected image length|
|9403|Image checksum mismatch|
|9404|Invalid IOCS stack area|
|9405|Image load interrupted|
|9406|Invalid image loading stage|

## iocs

|番号|表示文|
|---|---|
|00A8|File not found|

## midi

|番号|表示文|
|---|---|
|9101|MIDI not connected|
|9102|MIDI queue full|
|9104|MIDI session changed|
|9A02|Device control unsupported|
|9A03|Invalid setting|
|9A04|MIDI busy; stop playback before changing settings|
|9A08|MIDI port unavailable|
|9A09|MIDI backend unavailable|
|9A0B|Result unknown; check device|
|9A0C|Port list changed; retry -l|
|9A0D|Log unavailable|
|9A0E|Control IDs exhausted|

## mmlc_compile

|番号|表示文|
|---|---|
|0001|Invalid syntax or unsupported command|
|0002|Value out of range or tempo conflict|
|0003|Input or event limit exceeded|
|0004|Unsupported or inconsistent loop|
|0005|Undefined voice or unsupported voice change|
|0006|Invalid track settings or unsupported feature|
|0007|Time overflow or note too short|
|0008|Too many simultaneous events|
|000B|Compile output buffer full|

## mmlc_io

|番号|表示文|
|---|---|
|0104|Unexpected file information or read length|
|0105|Unsupported input type or size|
|0106|Destination already exists|
|0107|Cannot allocate input or output buffer|

## modem

|番号|表示文|
|---|---|
|0100|Protocol error|
|0101|Local cancel|
|0102|Peer cancelled|
|0103|Serial receive error|
|0104|Timeout/retry limit|
|0105|Packet/CRC error|
|0106|Unexpected block number|
|0107|File size mismatch|
|0108|Invalid name/size|
|0109|File read/write error|
|010A|File commit/abort error|
|010B|Cannot create file (possibly exists)|
|010C|Input did not become quiet|
|010D|Serial transmit timeout|
|010E|Unsupported transfer mode|
|010F|Source/destination open failed|
|0110|Serial setup/close error|

## rm

|番号|表示文|
|---|---|
|0001|No matching files|
|0002|Directories not removed|

## serial

|番号|表示文|
|---|---|
|0001|Serial operation failed|

## smi

|番号|表示文|
|---|---|
|9401|Invalid SMI format|
|9402|Cannot read SMI source|
|9403|SMI CRC mismatch|
|9404|Invalid SMI reader API state|
|9406|Invalid SMI data|
|9407|Driver or EMM error|

## sound

|番号|表示文|
|---|---|
|9301|Invalid sequence|
|9302|Playback clock error|
|9305|MIDI timeout|

---

[総合目次](../README.md) ・ [コマンド一覧](../commands/README.md) ・ [トラブル対処](../getting-started/TROUBLESHOOTING.md)
