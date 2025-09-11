part of 'tags.dart';

mixin TagsMixin on ConsumerState<Tags> {
  void listenTagStream() {
    ref.listen(tagsRepoProvider, (previous, next) {
      next.whenOrNull(
        get: (isLoading, isError, isSuccess) {
          if (isLoading) {
            ref.read(TagsProvider.loading.notifier).state = true;
          } else if (!isLoading) {
            ref.read(TagsProvider.loading.notifier).state = false;
          }
        },
        delete: (isLoading, isError, isSuccess) {
          if (isLoading) {
            ref.read(TagsProvider.loading.notifier).state = true;
          } else if (!isLoading) {
            ref.read(TagsProvider.loading.notifier).state = false;
          }
        },
      );
    });
  }
}
