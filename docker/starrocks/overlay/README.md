Place optional local StarRocks BE overrides here before running
`bash docker/starrocks/build.sh`.

Supported layouts:

- `starrocks_be`
  Replaces `be/lib/starrocks_be` inside the final Griffin image.
- `be/...`
  Overlays arbitrary files into the extracted official `be/` tree.

Keep this directory in the build context even when empty so the Dockerfile can
always `COPY` it.
