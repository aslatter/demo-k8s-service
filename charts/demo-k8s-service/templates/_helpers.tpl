{{/*
Expand the name of the chart.
*/}}
{{- define "demo-k8s-service.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "demo-k8s-service.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "demo-k8s-service.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "demo-k8s-service.labels" -}}
helm.sh/chart: {{ include "demo-k8s-service.chart" . }}
{{ include "demo-k8s-service.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "demo-k8s-service.selectorLabels" -}}
app.kubernetes.io/name: {{ include "demo-k8s-service.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "demo-k8s-service.certSecretName" -}}
{{- printf "%s-certificate" (include "demo-k8s-service.fullname" .)}}
{{- end }}

{{/* Volumes and volume mounts */}}

{{- define "demo-k8s-service.volumes" -}}
{{- if .Values.certmanager.enabled }}
- name: tls-certs
  secret:
    secretName: {{ include "demo-k8s-service.certSecretName" . }}
{{- end }}
{{- with .Values.volumes }}
{{- toYaml . }}
{{- end }}
{{- end }}

{{- define "demo-k8s-service.volumeMounts" -}}
{{- if .Values.certmanager.enabled }}
- name: tls-certs
  mountPath: /etc/tls
  readOnly: true
{{- end }}
{{- with .Values.volumeMounts }}
{{- toYaml . }}
{{- end }}
{{- end }}

{{- define "demo-k8s-service.protocol" -}}
{{- if .Values.certmanager.enabled -}}
https
{{- else -}}
http
{{- end }}
{{- end }}