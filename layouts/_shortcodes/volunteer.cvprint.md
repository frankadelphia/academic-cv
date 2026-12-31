{{- range hugo.Data.cv.volunteer }}
{{- $dates := printf "%s – %s" .startDate .endDate }}

```{=typst}
#cv-entry([*{{ partial "cvprint/esc.html" .title }}*], [{{ partial "cvprint/esc.html" $dates }}])
```

{{ .institution }}
{{- with .content }}

{{ . }}{{ end }}
{{- end }}
