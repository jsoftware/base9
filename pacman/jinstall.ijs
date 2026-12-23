NB. jinstall

NB. =========================================================
NB. jinstall v initial J install
NB. called by system installation script
NB.
NB.  ide is none/slim/full  - Qt IDE selection
NB.  addons is none/all
NB.  shortcuts is true/false
NB.
NB. does:
NB.  JE update
NB.  Jqt install selected
NB.  Addons install selected
NB.  desktop shortcuts (if ~/Desktop folder)
NB.  update macOS JHS app

NB. =========================================================
jinstall=: 3 : 0

JINSTALL=: 1

'j ide addons shorts'=. 4 {. ;: y

NB. windows all addons install
if. 'winall' -: ide do. jinstall_winall y return. end.

ifide=. -. ide -: 'none'
ifaddons=. -. addons -: 'none'
ifshorts=. -. shorts -: 'false'

echo 'Installing ', 1 pick revinfo_j_''

'update' jpkg ''
echo 'Updating J engine...'
je_update''

if. ifshorts *. -. 'Darwin'-:UNAME do.
  if. 2~:ftype jpath'~/Desktop' do.
    echo 'No Desktop folder, so shortcuts not installed'
  else.
    echo 'Installing shortcuts...'
    shortcut'jbreak'
    shortcut'jc'
    shortcut'jhs'
    if. ifide do. shortcut'jqt' end.
  end.
end.

if. ifide do.
  echo 'Installing Jqt IDE...'
  'install' jpkg 'base library ide/qt'
  getqtbin ide
end.

if. addons -: 'all' do.
  jinstall_all''
end.

echo 'Installation complete'

exit 0
)

NB. =========================================================
jinstall_all=: 3 : 0
echo 'Installing Addons...'
plat=. gettaros''
valid=. ;: 'darwin linux win'
if. (VERNO >: 908) *. (<plat) e. valid do.
  try.
    install_bundle'' return.
  catch. end.
end.
'install' jpkg 'all'
)

NB. =========================================================
NB. special case all addons called from AIO installer
jinstall_winall=: 3 : 0
if. -. checkaccess_jpacman_ '' do. return. end.
checkaddonsdir''
init_console 'server'
jinstall_all''
)