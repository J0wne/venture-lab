#!/usr/bin/fish

rm -r build

mkdir build

cp -r src/public/* build/

set pages (ls build/**.html)

set snippets (cd src/snippets && ls **)
cd ../..
for snippet in $snippets
	for page in $pages
		echo $snippet $page
		sed -i -e "/<%$snippet>/{\n s/<%$snippet>//g \n r src/snippets/$snippet }" $page
	end
end
