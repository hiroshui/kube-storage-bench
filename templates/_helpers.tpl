{{- define "sb.name" -}}sb{{- end -}}

{{- define "sb.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "sb.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "sb.ns" -}}
{{- if .Values.namespace.create -}}
{{ .Values.namespace.name }}
{{- else -}}
{{ .Release.Namespace }}
{{- end -}}
{{- end -}}
