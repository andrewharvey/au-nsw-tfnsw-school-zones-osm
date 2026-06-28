download:
	mkdir -p data
	wget -O data/schoolzones.zip 'https://opendata.transport.nsw.gov.au/data/dataset/4253a054-b377-4b5b-83d1-71385bb6ff33/resource/b6d7d02c-5625-461c-8b44-bba1a6ef3e0f/download/schoolzones.zip'

unzip:
	unzip -j -d data data/schoolzones.zip

geojson:
	cat data/SchoolZones.json | jq -f filter.jq > data/SchoolZones.geojson

fgb:
	ogr2ogr -f FlatGeobuf data/SchoolZones.fgb data/SchoolZones.geojson
