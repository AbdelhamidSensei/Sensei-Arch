/// One value representing the state of an async operation.
sealed class Resource<T> {
  const Resource();
}

class ResourceLoading<T> extends Resource<T> {
  const ResourceLoading();
}

class ResourceData<T> extends Resource<T> {
  const ResourceData(this.data);
  final T data;
}

class ResourceError<T> extends Resource<T> {
  const ResourceError(this.message);
  final String message;
}
