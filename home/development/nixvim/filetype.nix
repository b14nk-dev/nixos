{ ... }:
{
  programs.nixvim.filetype.pattern = {
    # compose.yaml / compose.yml
    "[Cc]ompose%.ya?ml" = "yaml.docker-compose";
    # docker-compose.yaml / docker-compose.yml
    "[Dd]ocker%-[Cc]ompose%.ya?ml" = "yaml.docker-compose";
    # compose.override.yml, compose.dev.yaml, ...
    "[Cc]ompose%..+%.ya?ml" = "yaml.docker-compose";
    # docker-compose.override.yml, docker-compose.prod.yaml, ...
    "[Dd]ocker%-[Cc]ompose%..+%.ya?ml" = "yaml.docker-compose";
    # app.Containerfile / app.containerfile (core covers Containerfile*)
    ".*%.Containerfile" = "dockerfile";
    ".*%.containerfile" = "dockerfile";
    # Dockerfile-dev, Dockerfile_test, Containerfile-alpine, ...
    "[Dd]ockerfile[%-_].+" = "dockerfile";
    "[Cc]ontainerfile[%-_].+" = "dockerfile";
    # devcontainer.json allows comments
    "devcontainer%.json" = "jsonc";
  };
}
