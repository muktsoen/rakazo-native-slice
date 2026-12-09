# Rakazo native slice

Three screens of a native SwiftUI take on the Rakazo mobile UI: inbox, thread, settings.
Tokens match `packages/ui-tokens` from the Rakazo repo; everything else is written from scratch.

- Inbox: `List` with swipe actions, unread and working dots.
- Thread: `ScrollView` + `LazyVStack`, native text selection, `AttributedString` markdown,
  uneven bubble corners, spring insertion, `sensoryFeedback` haptics, interactive keyboard dismissal.
- Settings: `Form`.

Build: `xcodegen generate`, open `RakazoSlice.xcodeproj`, or run the `build-ipa` workflow for an
unsigned IPA to sign yourself.

MIT-0 for this slice; the design tokens come from Rakazo (Apache-2.0).
