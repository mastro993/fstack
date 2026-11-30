# Outside-in features and UI

How TDD scales from functions to features: the **double loop**.

1. **Outer loop.** Write a failing acceptance test that describes the feature from the user's side: a screen-level component test or an end-to-end flow. It stays red across many inner loops, so run it on its own command, apart from the fast suite, until the last inner loop. Put it on the test list as the first item and the last to go green.
2. **Inner loops.** Drive each piece the feature needs (domain function, hook, store, adapter) with fast unit tests, one red → green → refactor cycle at a time, until the acceptance test goes green.
3. **Refactor** across the feature. Done when the acceptance test passes and the code has been refactored.

On a project with no automated tests at all, start with a **walking skeleton**: the thinnest end-to-end slice the test runner can drive (the app boots, reaches one screen, and one test passes). Adding a test framework or CI is the user's call: ask first.

## Where tests go

Static analysis (types, lints) is the base. For pure domain logic, lean on many fast unit tests (the test pyramid). For UI behavior, put most tests at the integration level, a component with its hooks (the testing trophy): they give more confidence per test.

| Layer | How to test it |
| --- | --- |
| Domain logic | Unit tests, table-driven; property-based tests for invariants |
| State (reducers, selectors, stores, sagas) | Through the store: dispatch actions, assert on state and selectors, never on the internal steps |
| Hooks | Through a component that uses them, or a hook renderer for reusable hooks |
| Components and screens | User-centric queries and events; double only the boundary (navigation, network) |
| Adapters (HTTP, storage, native modules) | Thin wrappers with a few integration tests; doubles everywhere else |
| Critical user journeys | A handful of end-to-end flows on a device or browser, outside the inner loop |

## UI tests

The more a test resembles how the software is used, the more confidence it gives.

- **Query what the user perceives**: by role and accessible name first, then label, then text. Role queries also push the component to carry accessibility roles and labels.
- **Act as the user does**: drive the UI with the testing library's user-event API, which emits the full event sequence of a real interaction, and await it.
- **Assert what the user sees**: on screen, enabled, disabled, the text shown.
- **Keep assertions targeted**; a snapshot only for a small, stable output.

A React Native example with React Native Testing Library:

```tsx
const setup = () => {
  const onShare = jest.fn();
  const user = userEvent.setup();
  render(<ConsentScreen requestedClaims={['given_name', 'birth_date']} onShare={onShare} />);
  return { onShare, user };
};

it('keeps Share disabled until the user gives consent', async () => {
  const { user } = setup();
  expect(screen.getByRole('button', { name: 'Share' })).toBeDisabled();

  await user.press(screen.getByRole('checkbox', { name: 'I agree to share these data' }));

  expect(screen.getByRole('button', { name: 'Share' })).toBeEnabled();
});

it('shares once after consent', async () => {
  const { user, onShare } = setup();
  await user.press(screen.getByRole('checkbox', { name: 'I agree to share these data' }));
  await user.press(screen.getByRole('button', { name: 'Share' }));
  expect(onShare).toHaveBeenCalledTimes(1);
});
```
