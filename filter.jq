{
  type: "FeatureCollection",
  features: [
    .[] | select(.OBJECTID != null) | {
      type: "Feature",
      geometry: .json_geometry,
      properties: (. | del(.json_geometry, .json_ogc_wkt_crs, .json_featuretype))
    }
  ]
}
