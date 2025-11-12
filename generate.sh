docker run --rm \
     -v "${PWD}:/local" \
    openapitools/openapi-generator-cli:v7.15.0 \
    generate \
    -g python \
    --git-user-id eliona-smart-building-assistant \
    --git-repo-id python-eliona-api-client2 \
    -i https://raw.githubusercontent.com/eliona-smart-building-assistant/eliona-api/develop/openapi.yaml \
    -o /local \
    --additional-properties="packageName=eliona.api_client3,packageVersion=3.0.0,projectName=Python Eliona API client 3"
