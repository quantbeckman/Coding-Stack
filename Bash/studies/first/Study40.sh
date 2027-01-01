symbol=XYZ
if ! grep -Fxq ABC <<< "$symbol"; then
  echo absent
else
  echo present
fi
