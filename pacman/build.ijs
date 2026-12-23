NB. build

mkdir_j_ jpath '~Main/release/install/system/util'
writesourcex_jp_ '~Main/pacman';'~Main/release/install/system/util/pacman.ijs'
dat=. fread '~Main/release/install/system/util/pacman.ijs'
dat fwritenew '~system/util/pacman.ijs'
