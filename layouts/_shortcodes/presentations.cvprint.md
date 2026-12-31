{{- $data := hugo.Data.cv.presentations }}
{{- with .Get "destination" }}{{ if eq . "cv" }}{{ $data = where $data "includeInCV" true }}{{ end }}{{ end }}
{{- range $data }}

```{=typst}
#cv-entry([*{{ partial "cvprint/esc.html" .title }}*], [{{ partial "cvprint/esc.html" .date }}])
```

{{ .conference }}{{ with .host }}, *{{ . }}*{{ end }}
{{- end }}
