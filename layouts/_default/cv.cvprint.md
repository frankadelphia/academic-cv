{{- $p := hugo.Data.profile -}}
{{- $host := (urls.Parse site.BaseURL).Host -}}
```{=typst}
{{ readFile "scripts/cv-style.typ" }}

#set page(footer: context {
  set text(size: 8.5pt, fill: luma(110))
  grid(columns: (1fr, auto),
    [{{ partial "cvprint/esc.html" $p.name }} · Curriculum Vitae · Last updated {{ now.Format "January 2, 2006" }}],
    [Page #here().page() of #counter(page).final().first()])
})

#align(center)[
  #text(size: 24pt, weight: "bold")[{{ partial "cvprint/esc.html" $p.name }}] \
  #v(0.15em)
  #text(size: 10.5pt)[{{ with $p.affiliation }}{{ partial "cvprint/esc.html" . }}{{ end }}{{ with site.Params.location }} · {{ partial "cvprint/esc.html" . }}{{ end }}] \
  #text(size: 10.5pt)[{{ with site.Params.email }}#link("mailto:{{ . }}")[{{ partial "cvprint/esc.html" . }}] · {{ end }}#link("{{ site.BaseURL }}")[{{ $host }}]]
]
```

{{ .RenderShortcodes }}
