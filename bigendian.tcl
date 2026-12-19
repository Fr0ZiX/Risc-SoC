yosys -import

set files [exec find RTL -type f \( -name "*.sv" -o -name "*.v" \)]
# Явно указываем --top top для slang
read_slang --top top {*}$files

# Явно указываем -top top для hierarchy
hierarchy -check -top top

# Выводим список всех многобитных шин без атрибута upto
select -list */w:* r:WIDTH>1 %i */a:upto %d
