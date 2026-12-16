if(NOT DEFINED INPUT_FILE OR NOT DEFINED OUTPUT_FILE)
    message(FATAL_ERROR "INPUT_FILE and OUTPUT_FILE must be defined")
endif()

file(SHA256 "${INPUT_FILE}" FULL_HASH)
string(SUBSTRING "${FULL_HASH}" 0 16 SHORT_HASH)

file(READ "${INPUT_FILE}" HEX_DATA HEX)
string(REGEX REPLACE "([0-9a-f][0-9a-f])" "0x\\1," HEX_BYTES "${HEX_DATA}")
string(REGEX REPLACE "(................................................................................)" "\\1\n    " HEX_BYTES "${HEX_BYTES}")

file(WRITE "${OUTPUT_FILE}"
"#include <stddef.h>
#include <stdint.h>

const char* const ffFatfetchLogoHash = \"${SHORT_HASH}\";
const uint8_t ffFatfetchLogoData[] = {
    ${HEX_BYTES}
};
const size_t ffFatfetchLogoSize = sizeof(ffFatfetchLogoData);
")
