NB. install tar bundle of all packages

NB. =========================================================
install_bundle=: 3 : 0
unm=. gettaros''
tar=. unm,'.tar'
'rc p'=. httpget WWW,'bundle/',tar
if. rc do. return. end.
tmp=. jpath '~temp/'
bnd=. tmp,'addon_bundle'
arc=. tmp,tar
nms=. <;._2 CR -.~ shellcmd 'tar -tf ',arc
nid=. nms {.&.>~ (1 { [: I. '_'&= ) &> nms
nid=. '/' ('_' i.~ ])} each nid
mkdir_j_ bnd
shellcmd 'tar -xf "',arc,'" -C "',bnd,'"'
for_n. i.#nms do.
  tnm=. n pick nms
  tid=. n pick nid
  p=. bnd,'/',tnm
  msg=. unzip p;jpath'~addons'
  if. 0>:fsize jpath'~addons/',tid,'/manifest.ijs' do.
    log 'Extraction failed: ',msg
    info 'Extraction failed:',LF2,msg
    continue.
  end.
  install_addins tid
  install_config tid
end.
rmdir_j_ bnd
ferase arc
)
