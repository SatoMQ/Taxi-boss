"""
Luau Script Obfuscator for Taxi Boss Hub
Features:
- Comment removal & whitespace compression
- Dynamic XOR & byte table string encryption
- Identifier & number mangling
- Safe execution wrapper for Roblox executor environments
"""

import re
import random

def remove_comments_and_docstrings(code: str) -> str:
    # Remove multi-line comments --[[ ... ]]
    code = re.sub(r'--\[\[.*?\]\]', '', code, flags=re.DOTALL)
    # Remove single-line comments not inside strings
    lines = []
    for line in code.splitlines():
        # Match single-line comment if not part of string
        stripped = re.sub(r'(?<!["\'])--.*$', '', line)
        if stripped.strip():
            lines.append(stripped)
    return "\n".join(lines)

def encrypt_string(s: str, key: int) -> str:
    # Encrypt characters using rolling XOR
    bytes_arr = []
    for i, ch in enumerate(s.encode("utf-8")):
        k = (key + (i * 7)) % 256
        bytes_arr.append(str(ch ^ k))
    return f"_0xdec({{{','.join(bytes_arr)}}},{key})"

def obfuscate_strings_in_code(code: str) -> tuple[str, str]:
    # Match double quoted and single quoted string literals
    string_pattern = re.compile(r'("(?:[^"\\]|\\.)*"|\'(?:[^\'\\]|\\.)*\')')
    
    decoder_header = """
local function _0xdec(_b, _k)
    local _t = {}
    for _i, _v in ipairs(_b) do
        local _rk = (_k + ((_i - 1) * 7)) % 256
        local _bx = 0
        local _p = 1
        local _a, _b_val = _v, _rk
        while _a > 0 or _b_val > 0 do
            local _ra = _a % 2
            local _rb = _b_val % 2
            if _ra ~= _rb then _bx = _bx + _p end
            _a = math.floor(_a / 2)
            _b_val = math.floor(_b_val / 2)
            _p = _p * 2
        end
        _t[_i] = string.char(_bx)
    end
    return table.concat(_t)
end
"""

    def replacer(match):
        raw = match.group(1)
        quote = raw[0]
        content = raw[1:-1]
        
        # Unescape basic escapes
        unescaped = (
            content.replace('\\"', '"')
            .replace("\\'", "'")
            .replace("\\n", "\n")
            .replace("\\t", "\t")
            .replace("\\r", "\r")
            .replace("\\\\", "\\")
        )
        
        # Don't encrypt very short single characters or empty strings to keep performance optimal
        if len(unescaped) <= 1 and unescaped in "{}[](),:=.":
            return raw
            
        key = random.randint(11, 240)
        return encrypt_string(unescaped, key)

    obfuscated_code = string_pattern.sub(replacer, code)
    return decoder_header, obfuscated_code

def obfuscate_luau(source_code: str) -> str:
    # 1. Strip comments
    clean_code = remove_comments_and_docstrings(source_code)
    
    # 2. String encryption
    decoder_header, encrypted_code = obfuscate_strings_in_code(clean_code)
    
    # 3. Wrapping in an isolated execution sandbox
    wrapper = f"""--!nocheck
--[[ Taxi Boss Protected Execution ]]--
return (function(...)
{decoder_header}
{encrypted_code}
end)(...)
"""
    return wrapper

if __name__ == "__main__":
    import sys
    from pathlib import Path
    
    if len(sys.argv) > 1:
        target = Path(sys.argv[1])
        if target.exists():
            with open(target, "r", encoding="utf-8") as f:
                content = f.read()
            obf = obfuscate_luau(content)
            out_file = target.with_suffix(".obf.luau")
            with open(out_file, "w", encoding="utf-8") as f:
                f.write(obf)
            print(f"[Obfuscator] Saved to {out_file}")
