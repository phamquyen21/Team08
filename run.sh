#!/usr/bin/env sh
# Biên dịch và chạy Chess_Team8 (cần JDK 17+)
cd "$(dirname "$0")" || exit 1
rm -rf out && mkdir out
find src -name '*.java' > sources.txt
javac --release 17 -encoding UTF-8 -d out @sources.txt
STATUS=$?
rm -f sources.txt
[ $STATUS -eq 0 ] || exit 1
[ -d resources ] && cp -R resources/. out/
java -cp out main.Main
