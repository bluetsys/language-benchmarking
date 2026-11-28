clear
wslc build -t language-benchmarking .
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
wslc run -it --rm -v $pwd/result:/result --name language-benchmarking language-benchmarking bash
node .\report\meage.js
exit $LASTEXITCODE