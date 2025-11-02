@echo off
setlocal enabledelayedexpansion

if "%~1"=="" (
    echo HTTP Status Codes:
    echo ===================
    echo.
    echo 1xx Informational Response:
    echo ---------------------------
    call :showCode 100 "Continue"
    call :showCode 101 "Switching Protocols"
    call :showCode 102 "Processing"
    call :showCode 103 "Early Hints"
    echo.
    echo 2xx Success:
    echo ------------
    call :showCode 200 "OK"
    call :showCode 201 "Created"
    call :showCode 202 "Accepted"
    call :showCode 203 "Non-Authoritative Information"
    call :showCode 204 "No Content"
    call :showCode 205 "Reset Content"
    call :showCode 206 "Partial Content"
    call :showCode 207 "Multi-Status"
    call :showCode 208 "Already Reported"
    call :showCode 226 "IM Used"
    echo.
    echo 3xx Redirection:
    echo ----------------
    call :showCode 300 "Multiple Choices"
    call :showCode 301 "Moved Permanently"
    call :showCode 302 "Found"
    call :showCode 303 "See Other"
    call :showCode 304 "Not Modified"
    call :showCode 305 "Use Proxy"
    call :showCode 306 "Switch Proxy"
    call :showCode 307 "Temporary Redirect"
    call :showCode 308 "Permanent Redirect"
    echo.
    echo 4xx Client Error:
    echo -----------------
    call :showCode 400 "Bad Request"
    call :showCode 401 "Unauthorized"
    call :showCode 402 "Payment Required"
    call :showCode 403 "Forbidden"
    call :showCode 404 "Not Found"
    call :showCode 405 "Method Not Allowed"
    call :showCode 406 "Not Acceptable"
    call :showCode 407 "Proxy Authentication Required"
    call :showCode 408 "Request Timeout"
    call :showCode 409 "Conflict"
    call :showCode 410 "Gone"
    call :showCode 411 "Length Required"
    call :showCode 412 "Precondition Failed"
    call :showCode 413 "Payload Too Large"
    call :showCode 414 "URI Too Long"
    call :showCode 415 "Unsupported Media Type"
    call :showCode 416 "Range Not Satisfiable"
    call :showCode 417 "Expectation Failed"
    call :showCode 418 "I'm a teapot"
    call :showCode 421 "Misdirected Request"
    call :showCode 422 "Unprocessable Entity"
    call :showCode 423 "Locked"
    call :showCode 424 "Failed Dependency"
    call :showCode 425 "Too Early"
    call :showCode 426 "Upgrade Required"
    call :showCode 428 "Precondition Required"
    call :showCode 429 "Too Many Requests"
    call :showCode 431 "Request Header Fields Too Large"
    call :showCode 451 "Unavailable For Legal Reasons"
    echo.
    echo 5xx Server Error:
    echo -----------------
    call :showCode 500 "Internal Server Error"
    call :showCode 501 "Not Implemented"
    call :showCode 502 "Bad Gateway"
    call :showCode 503 "Service Unavailable"
    call :showCode 504 "Gateway Timeout"
    call :showCode 505 "HTTP Version Not Supported"
    call :showCode 506 "Variant Also Negotiates"
    call :showCode 507 "Insufficient Storage"
    call :showCode 508 "Loop Detected"
    call :showCode 510 "Not Extended"
    call :showCode 511 "Network Authentication Required"
    goto :eof
) else (
    call :lookupCode "%~1"
    goto :eof
)

:showCode
echo %~1 - %~2
goto :eof

:lookupCode
setlocal enabledelayedexpansion
set "searchCode=%~1"
set "found=0"

if "%searchCode%"=="100" (echo 100 - Continue & set found=1)
if "%searchCode%"=="101" (echo 101 - Switching Protocols & set found=1)
if "%searchCode%"=="102" (echo 102 - Processing & set found=1)
if "%searchCode%"=="103" (echo 103 - Early Hints & set found=1)
if "%searchCode%"=="200" (echo 200 - OK & set found=1)
if "%searchCode%"=="201" (echo 201 - Created & set found=1)
if "%searchCode%"=="202" (echo 202 - Accepted & set found=1)
if "%searchCode%"=="203" (echo 203 - Non-Authoritative Information & set found=1)
if "%searchCode%"=="204" (echo 204 - No Content & set found=1)
if "%searchCode%"=="205" (echo 205 - Reset Content & set found=1)
if "%searchCode%"=="206" (echo 206 - Partial Content & set found=1)
if "%searchCode%"=="207" (echo 207 - Multi-Status & set found=1)
if "%searchCode%"=="208" (echo 208 - Already Reported & set found=1)
if "%searchCode%"=="226" (echo 226 - IM Used & set found=1)
if "%searchCode%"=="300" (echo 300 - Multiple Choices & set found=1)
if "%searchCode%"=="301" (echo 301 - Moved Permanently & set found=1)
if "%searchCode%"=="302" (echo 302 - Found & set found=1)
if "%searchCode%"=="303" (echo 303 - See Other & set found=1)
if "%searchCode%"=="304" (echo 304 - Not Modified & set found=1)
if "%searchCode%"=="305" (echo 305 - Use Proxy & set found=1)
if "%searchCode%"=="306" (echo 306 - Switch Proxy & set found=1)
if "%searchCode%"=="307" (echo 307 - Temporary Redirect & set found=1)
if "%searchCode%"=="308" (echo 308 - Permanent Redirect & set found=1)
if "%searchCode%"=="400" (echo 400 - Bad Request & set found=1)
if "%searchCode%"=="401" (echo 401 - Unauthorized & set found=1)
if "%searchCode%"=="402" (echo 402 - Payment Required & set found=1)
if "%searchCode%"=="403" (echo 403 - Forbidden & set found=1)
if "%searchCode%"=="404" (echo 404 - Not Found & set found=1)
if "%searchCode%"=="405" (echo 405 - Method Not Allowed & set found=1)
if "%searchCode%"=="406" (echo 406 - Not Acceptable & set found=1)
if "%searchCode%"=="407" (echo 407 - Proxy Authentication Required & set found=1)
if "%searchCode%"=="408" (echo 408 - Request Timeout & set found=1)
if "%searchCode%"=="409" (echo 409 - Conflict & set found=1)
if "%searchCode%"=="410" (echo 410 - Gone & set found=1)
if "%searchCode%"=="411" (echo 411 - Length Required & set found=1)
if "%searchCode%"=="412" (echo 412 - Precondition Failed & set found=1)
if "%searchCode%"=="413" (echo 413 - Payload Too Large & set found=1)
if "%searchCode%"=="414" (echo 414 - URI Too Long & set found=1)
if "%searchCode%"=="415" (echo 415 - Unsupported Media Type & set found=1)
if "%searchCode%"=="416" (echo 416 - Range Not Satisfiable & set found=1)
if "%searchCode%"=="417" (echo 417 - Expectation Failed & set found=1)
if "%searchCode%"=="418" (echo 418 - I'm a teapot & set found=1)
if "%searchCode%"=="421" (echo 421 - Misdirected Request & set found=1)
if "%searchCode%"=="422" (echo 422 - Unprocessable Entity & set found=1)
if "%searchCode%"=="423" (echo 423 - Locked & set found=1)
if "%searchCode%"=="424" (echo 424 - Failed Dependency & set found=1)
if "%searchCode%"=="425" (echo 425 - Too Early & set found=1)
if "%searchCode%"=="426" (echo 426 - Upgrade Required & set found=1)
if "%searchCode%"=="428" (echo 428 - Precondition Required & set found=1)
if "%searchCode%"=="429" (echo 429 - Too Many Requests & set found=1)
if "%searchCode%"=="431" (echo 431 - Request Header Fields Too Large & set found=1)
if "%searchCode%"=="451" (echo 451 - Unavailable For Legal Reasons & set found=1)
if "%searchCode%"=="500" (echo 500 - Internal Server Error & set found=1)
if "%searchCode%"=="501" (echo 501 - Not Implemented & set found=1)
if "%searchCode%"=="502" (echo 502 - Bad Gateway & set found=1)
if "%searchCode%"=="503" (echo 503 - Service Unavailable & set found=1)
if "%searchCode%"=="504" (echo 504 - Gateway Timeout & set found=1)
if "%searchCode%"=="505" (echo 505 - HTTP Version Not Supported & set found=1)
if "%searchCode%"=="506" (echo 506 - Variant Also Negotiates & set found=1)
if "%searchCode%"=="507" (echo 507 - Insufficient Storage & set found=1)
if "%searchCode%"=="508" (echo 508 - Loop Detected & set found=1)
if "%searchCode%"=="510" (echo 510 - Not Extended & set found=1)
if "%searchCode%"=="511" (echo 511 - Network Authentication Required & set found=1)

if "!found!"=="0" (
    echo HTTP Status Code "%searchCode%" not found.
    echo Run without parameters to see all available codes.
)
endlocal
goto :eof

