{{- $data := hugo.Data.cv.experience }}
{{- with .Get "destination" }}{{ if eq . "cv" }}{{ $data = where $data "includeInCV" true }}{{ end }}{{ end }}
{{- range $data }}

```{=typst}
#cv-entry([*{{ partial "cvprint/esc.html" .position }}*], [{{ partial "cvprint/esc.html" .date }}])
```

{{ with .supervisor }}*{{ . }}*\
{{ end }}{{ .university }}{{ with .location }}, {{ . }}{{ end }}

{{ .responsibilities }}
{{- end }}
