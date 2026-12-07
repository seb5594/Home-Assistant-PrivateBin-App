<!-- hass-workflows:web-ui-footer:start -->

## Shared Home Assistant web UI footer requirement

For every app, add-on, or integration in this repository that owns a web UI, follow the shared [web UI footer standard](https://github.com/seb5594/hass-workflows/blob/main/docs/WEB_UI_PRESENTATION.md).

Before changing a project-owned web UI, keep this exact visible footer content and order:

1. **Take a look at my other Home Assistant Projects!** → <https://github.com/seb5594/Home-Assistant-Hub>
2. **☕ Support my work 🍺** → <https://PayPal.me/seb5594>
3. **Application developed by seb5594 (Sebastian Schmidt)** → the current project's GitHub repository.
4. **Made with ❤️‍🔥 in Germany 🇩🇪** → <https://github.com/seb5594>

The two buttons go first. The two linked attribution lines go after them and must be the last visible footer content. Keep English as the default. German text is optional and must use the same destinations and order. Keep the buttons compact, centered, accessible, side by side on desktop, and stacked on narrow screens.

Use the **Enforce web UI footer standard** workflow to audit the UI source. Run it after implementation and fix every reported mismatch. If the project does not own a web UI or cannot safely change it, do not add a footer to an unrelated page; retain the links in the README where appropriate.

<!-- hass-workflows:web-ui-footer:end -->
