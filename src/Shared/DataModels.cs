// Shared data models for Minimap V2 ecosystem across all platforms
// WGS84 coordinate struct
public struct MapCoordinate { public double Latitude; public double Longitude; }
// UUID identifier struct
public readonly struct MapUuid : IEquatable<MapUuid> { public string Value; public MapUuid(string uuid) { Value = uuid; } public static MapUuid Generate() => new MapUuid(System.Guid.NewGuid().ToString("N")); public override string ToString() => Value; public bool Equals(MapUuid other) => Value == other.Value; } // ... etc