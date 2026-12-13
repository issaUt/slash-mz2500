// Original SLANG / slash 0.1. Built-in runtime supplies IOCS stack switching.
// Scalar values/addresses are WORD. BYTE S[] is a typed indirect argument.
IOCS_CRT1C(C) { PRINT(STR$(C,1)); }
IOCS_CRTMS(BYTE S[]) { PRINT(MSX$(S)); }
IOCS_LOCATE(X,Y) { LOCATE(X,Y); }
IOCS_WIDTH(W) { WIDTH(W); }
// Convenience API: original SLANG INKEY modes, not raw IOCS register results.
// 0=wait, 1=wait (native runtime), 2=poll (0=no key).
IOCS_INKEY(M) { RETURN(INKEY(M)); }
// S must point to at least 128 bytes. CR=accept; ESC=cancel; backspace supported.
IOCS_GETL(BYTE S[]) { RETURN(GETL(S)); }
IOCS_BELL() { BEEP(); }
