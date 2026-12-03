#!/usr/bin/env bash

cd -- "$(dirname -- "${BASH_SOURCE[0]}")" || exit 1
adb get-state >/dev/null || exit 1

failed=0
for list in apps-to-remove.txt apps-to-disable.txt system-apps-to-disable.txt; do
  action=disable-user
  [[ "$list" == apps-to-remove.txt ]] && action=uninstall

  while IFS= read -r package || [[ -n "$package" ]]; do
    package=${package%$'\r'}
    [[ -z "$package" || "$package" == \#* ]] && continue
    printf '%s: ' "$package"
    adb shell pm "$action" --user 0 "$package" </dev/null || failed=1
  done < "$list" || failed=1
done
exit "$failed"
