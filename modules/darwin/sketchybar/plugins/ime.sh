#!/usr/bin/env bash

set_label() {
  local id="$1"
  local name="$2"
  local languages="$3"
  local text="${id} ${name} ${languages}"

  case "$text" in
    *net.mtgto.inputmethod.macSKK.ascii*|*net.mtgto.inputmethod.macSKK.eisu*)
      sketchybar --set "$NAME" icon="A" label="EN"
      ;;
    *net.mtgto.inputmethod.macSKK.hiragana*)
      sketchybar --set "$NAME" icon="あ" label="JA"
      ;;
    *net.mtgto.inputmethod.macSKK.katakana*)
      sketchybar --set "$NAME" icon="ア" label="JA"
      ;;
    *net.mtgto.inputmethod.macSKK.hankaku*)
      sketchybar --set "$NAME" icon="ｶ" label="JA"
      ;;
    *ko*|*Korean*|*Hangul*|*韓国語*)
      sketchybar --set "$NAME" icon="한" label="KO"
      ;;
    *zh*|*Chinese*|*Pinyin*|*中国語*|*簡体*|*繁体*)
      sketchybar --set "$NAME" icon="中" label="ZH"
      ;;
    *ja*|*Japanese*|*Japan*|*Kotoeri*|*AquaSKK*|*macSKK*|*Hiragana*|*Katakana*|*ひらがな*|*カタカナ*|*日本語*)
      sketchybar --set "$NAME" icon="あ" label="JA"
      ;;
    *ABC*|*US*|*U.S.*|*en*|*English*)
      sketchybar --set "$NAME" icon="A" label="EN"
      ;;
    *)
      local fallback="${name:-${id##*.}}"
      fallback="${fallback%% *}"
      fallback="$(echo "$fallback" | tr '[:lower:]' '[:upper:]' | cut -c 1-3)"
      sketchybar --set "$NAME" icon="⌨" label="${fallback:-IME}"
      ;;
  esac
}

if source_info="$("${0%/*}/input-source" 2>/dev/null)" && [ -n "$source_info" ]; then
  {
    IFS= read -r source_id
    IFS= read -r source_name
    IFS= read -r source_languages
  } <<< "$source_info"
  set_label "$source_id" "$source_name" "$source_languages"
else
  selected_source="$(defaults read com.apple.HIToolbox AppleSelectedInputSources 2>/dev/null)"
  set_label "$selected_source" "$selected_source" ""
fi
