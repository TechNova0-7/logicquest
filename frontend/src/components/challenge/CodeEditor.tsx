"use client";

import Editor, { type BeforeMount } from "@monaco-editor/react";

interface CodeEditorProps {
  value: string;
  onChange: (value: string) => void;
  height?: string;
}

// A custom dark theme that matches your design's #121212 editor background
const defineTheme: BeforeMount = (monaco) => {
  monaco.editor.defineTheme("logicquest", {
    base: "vs-dark",
    inherit: true,
    rules: [],
    colors: {
      "editor.background": "#121212",
      "editor.lineHighlightBackground": "#2a2a2a",
    },
  });
};

export function CodeEditor({ value, onChange, height = "320px" }: CodeEditorProps) {
  return (
    <Editor
      height={height}
      language="python"
      theme="logicquest"
      value={value}
      onChange={(newValue) => onChange(newValue ?? "")}
      beforeMount={defineTheme}
      loading={
        <div className="flex h-full items-center justify-center font-mono text-sm text-paper">
          Loading editor…
        </div>
      }
      options={{
        fontSize: 15,
        fontFamily: "Consolas, 'Courier New', monospace",
        minimap: { enabled: false },
        scrollBeyondLastLine: false,
        tabSize: 4,
        insertSpaces: true,
        automaticLayout: true,
        padding: { top: 12 },
      }}
    />
  );
}