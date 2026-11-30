[default]
list:
    just --list

clean:
    rm --recursive --force emrichen_output/
    rm --recursive --force rendercv_output/
    rm --recursive --force the_output/

[arg('LANG', pattern='en|it')]
[arg('PLATFORM', pattern='generic|android')]
emrichen LANG PLATFORM:
    mkdir --parents "emrichen_output/{{PLATFORM}}"
    emrichen --define lang="{{LANG}}" --define platform="{{PLATFORM}}" --output-file "emrichen_output/{{PLATFORM}}/RenderCV_{{LANG}}.yaml" RenderCV.in.yaml

rendercv LANG PLATFORM: (emrichen LANG PLATFORM)
    rendercv render "emrichen_output/{{PLATFORM}}/RenderCV_{{LANG}}.yaml" --output-folder "../../rendercv_output"

publish LANG PLATFORM: (rendercv LANG PLATFORM) && (verify LANG PLATFORM)
    mkdir --parents "the_output/{{PLATFORM}}"
    mv "rendercv_output/{{PLATFORM}}/{{LANG}}"/*.pdf "the_output/{{PLATFORM}}"

publish-platform PLATFORM: (publish 'en' PLATFORM) (publish 'it' PLATFORM) (verify-platform PLATFORM)

publish-all: (clean) && (publish-platform 'generic') (publish-platform 'android') (verify-all)
    test ! -d the_output/

verify LANG PLATFORM:
    test "$(find the_output/ -type f -path '*/{{PLATFORM}}/*' -name '*_{{LANG}}.pdf' | wc --lines)" -eq 1

verify-platform PLATFORM: (verify 'en' PLATFORM) (verify 'it' PLATFORM)
    test "$(find the_output/ -type f -path '*/{{PLATFORM}}/*' -name '*.pdf' | wc --lines)" -eq 2

verify-all: (verify-platform 'generic') (verify-platform 'android')
    test "$(find the_output/ -type f -name '*.pdf' | wc --lines)" -eq 4
