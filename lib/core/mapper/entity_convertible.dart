mixin EntityConvertible<I, O> {
  O toEntity()=> throw UnimplementedError();
  I fromEntity(O entity) => throw UnimplementedError();
}