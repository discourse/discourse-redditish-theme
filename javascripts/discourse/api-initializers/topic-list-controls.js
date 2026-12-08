import { apiInitializer } from "discourse/lib/api";

export default apiInitializer((api) => {
  api.registerValueTransformer("bulk-select-in-nav-controls", () => true);
  api.registerValueTransformer(
    "create-topic-label",
    ({ value, context }) => value || context.defaultKey
  );
});
