copy SharedContext\* ..\..\src\Shared\SharedContext\ -Recurse -Force
copy Tests\* ..\..\test\Tests\ -Recurse -Force
New-Item -ItemType Directory -Force ../../src/Dataverse/WebResources/typings/XRM | Out-Null
copy WebResourceTypings\* ..\..\src\Dataverse\WebResources\typings\XRM\ -Recurse -Force
