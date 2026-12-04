{ runCommand }:

runCommand "megumin-cursor" { } ''
  mkdir -p $out/share/icons
  cp -r ${./MeguminCursor} $out/share/icons/MeguminCursor
  chmod -R u+w $out/share/icons/MeguminCursor
  # Inherits=default would loop back here through ~/.icons/default
  sed -i '/^Inherits=/d' $out/share/icons/MeguminCursor/index.theme
''
