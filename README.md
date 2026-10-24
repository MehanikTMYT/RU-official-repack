# Regions Unexplored for the fleet pack (Minecraft 26.1.2 / NeoForge)

Official Regions Unexplored `0.7.0+beta4-neoforge-26.1` (Apollounknowndev, MIT, Modrinth) with Lithostitched
`1.8.1-neoforge-26.1` (Apollo, MIT) embedded through NeoForge jar-in-jar, so the pack needs one file instead of two.
Apollib was already embedded by upstream. RU's own classes and resources are not modified.

`./repack.sh` downloads nothing: put the two official jars (Modrinth, sha512 prefixes 711148c2968b94ca /
2d4bec8cda3c9f18) next to it and run it; it writes `regions-unexplored-0.7.0+beta4-neoforge-26.1+fleet.1.jar`.
Licences: RU and Lithostitched MIT (Lithostitched text in META-INF/licenses/).
QA 2026-10-24: dedicated NeoForge 26.1.2.122 server with only this jar starts, Lithostitched is loaded from jar-in-jar,
`/locate biome regions_unexplored:maple_forest|redwoods` finds the biomes.
This replaces the fleet's own RU migration (MehanikTMYT/RegionsUnexplored, work/26.1.2-neoforge-only), now obsolete.
