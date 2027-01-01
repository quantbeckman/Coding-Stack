unset DEMO_DESK
export DEMO_DESK=ABC
bash -c 'echo "${DEMO_DESK:-missing}"'
echo "$DEMO_DESK"
