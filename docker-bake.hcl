variable "REGISTRY" { default = "ghcr.io" }
variable "NAMESPACE"  { default = "binarycodes" }
variable "IMAGE_NAME" { default = "creative-portfolio" }

# the workflow passes the commit sha; an unset value fails the build on an invalid tag
variable "GIT_SHA" { default = "" }

variable "LOCAL" { default = false }

group "default" {
  targets = ["image"]
}

target "image" {
  context    = "."
  dockerfile = "Dockerfile"

  labels = {
    "org.opencontainers.image.title" = "creative-portfolio"
    "org.opencontainers.image.description" = "Sujoy Das portfolio — static Astro site served by Caddy"
    "org.opencontainers.image.version" = "${substr(GIT_SHA, 0, 7)}"
    "org.opencontainers.image.revision" = "${GIT_SHA}"
    "org.opencontainers.image.source" = "https://github.com/binarycodes/creative-portfolio"
  }

  tags = [
    "${REGISTRY}/${NAMESPACE}/${IMAGE_NAME}:${substr(GIT_SHA, 0, 7)}",
    "${REGISTRY}/${NAMESPACE}/${IMAGE_NAME}:latest",
  ]

  # the serve stage has no RUN steps, so arm64 needs no emulation;
  # the node build stage runs under QEMU when cross-building
  platforms = LOCAL ? [] : ["linux/amd64", "linux/arm64"]
}