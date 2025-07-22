#!/bin/sh

NCOLS="83"

manpage()
{
    cat << "xxEOFxx"
```
xxEOFxx

    cat "${1}" | groff -r LL=${NCOLS}n -r LT=${NCOLS}n -Tlatin1 -man $* | sed -r -e 's/.\x08(.)/\1/g' -e 's/[[0-9]+m//g'

    cat << "xxEOFxx"
```
xxEOFxx
}

head -n 1 OTPLock.md > OTPLock.md.NEW
manpage ../mod-authn-otp/otplock.1 >> OTPLock.md.NEW
mv OTPLock.md{.NEW,}

head -n 1 OTPTool.md > OTPTool.md.NEW
manpage ../mod-authn-otp/otptool.1 >> OTPTool.md.NEW
mv OTPTool.md{.NEW,}

