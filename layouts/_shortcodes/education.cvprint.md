{{- range hugo.Data.cv.education }}
{{- $title := .degree | default .institution }}
{{- $dates := printf "%s – %s" .startDate .endDate }}
{{- $honors := or .honors (index . "honors and responsibilities") }}

```{=typst}
#cv-entry([*{{ partial "cvprint/esc.html" $title }}*], [{{ partial "cvprint/esc.html" $dates }}])
```

{{ if .degree }}{{ .institution }}{{ with .location }}, {{ . }}{{ end }}{{ else }}{{ with .location }}{{ . }}{{ end }}{{ end }}
{{- with .Thesis }}\
*Thesis:* {{ . }}{{ end }}
{{ with $honors }}
{{ range . }}- {{ . }}
{{ end }}{{ end }}
{{- end }}
