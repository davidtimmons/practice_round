// Re-exports CodeMirror 6 core and language modules so esbuild bundles them
// without mounting an editor or mutating the DOM.
import {EditorState} from "@codemirror/state"
import {EditorView, keymap} from "@codemirror/view"
import {defaultKeymap} from "@codemirror/commands"
import {defaultHighlightStyle, syntaxHighlighting} from "@codemirror/language"
import {javascript} from "@codemirror/lang-javascript"
import {elixir} from "@exercism/codemirror-lang-elixir"

export const codeMirror = Object.freeze({
  EditorState,
  EditorView,
  keymap,
  defaultKeymap,
  defaultHighlightStyle,
  syntaxHighlighting,
  languages: Object.freeze({
    elixir,
    javascript,
  }),
})
