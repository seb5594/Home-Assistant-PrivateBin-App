<!-- hass-workflows:web-ui-footer:start -->

## Shared Home Assistant web UI footer requirement

This is a mandatory requirement for every app, add-on, or integration in this repository that owns a web UI. Implement or align the footer in the project-owned UI; documenting the requirement alone does not satisfy it. Follow the shared [web UI footer standard](https://github.com/seb5594/hass-workflows/blob/main/docs/WEB_UI_PRESENTATION.md).

Before changing a project-owned web UI, keep this exact visible footer content and order:

1. **Take a look at my other Home Assistant Projects!** → <https://github.com/seb5594/Home-Assistant-Hub>
2. **☕ Support my work 🍺** → <https://PayPal.me/seb5594>
3. **Application developed by seb5594 (Sebastian Schmidt)** → the current project's GitHub repository.
4. **Made with ❤️‍🔥 in Germany 🇩🇪** → <https://github.com/seb5594>

The two buttons go first. The two linked attribution lines go after them and must be the last visible footer content. Keep English as the default. German text is optional and must use the same destinations and order. Keep the buttons compact, centered, accessible, side by side on desktop, and stacked on narrow screens.

Use the **Enforce web UI footer standard** workflow to audit the UI source. Run it after implementation and fix every reported mismatch. If the project does not own a web UI or cannot safely change it, do not add a footer to an unrelated page; retain the links in the README where appropriate.

## Home Assistant app container build standard

When creating or fundamentally rebuilding a Home Assistant app or add-on image in a seb5594 repository, use the matching image from the [seb5594 Home Assistant base image family](https://github.com/seb5594/home-assistant-base-multi-arch) as the final runtime base. Set an explicit stable tag, such as `ghcr.io/seb5594/home-assistant-base:3.25`, and pin every Alpine runtime package in the Dockerfile.

For an upstream application, download its official source release archive at a pinned release tag or commit, then assemble and supervise the required runtime services on the Home Assistant base image. Define the web server and language runtime directly with pinned packages. Do not start from a third-party application runtime image and remove a bundled daemon to replace it with another service. Document a technical exception if a project has a demonstrated requirement for a different base image.

<!-- hass-workflows:web-ui-footer:end -->
