> ## Documentation Index
> Fetch the complete documentation index at: https://www.recraft.ai/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Getting started

Welcome to Recraft image generation and editing API.

Learn the basics of the Recraft API, including raster and vector image generation, style creation, image generation in your brand style and colors, image vectorization, and background removal.

**Authenticate and interact with our API in a matter of minutes.**

### Models

Recraft has developed four generations of proprietary models — V2, V3, V4, and V4.1 — plus two dedicated model families: V4.1 Flash for fast, low-cost generation and V4 Styles for style-consistent generation:

| Family | Models |
| - | - |
| [V4.1 Flash](/docs/api-reference/models/recraft-v4-1-flash) | Recraft V4.1 Flash |
| [V4 Styles](/docs/api-reference/models/recraft-v4-styles) | Recraft V4 Styles<br />Recraft V4 Styles Vector<br />Recraft V4 Styles Pro<br />Recraft V4 Styles Pro Vector |
| [V4.1](/docs/api-reference/models/recraft-v4-1) | Recraft V4.1<br />Recraft V4.1 Vector<br />Recraft V4.1 Pro<br />Recraft V4.1 Pro Vector<br />Recraft V4.1 Utility<br />Recraft V4.1 Utility Vector<br />Recraft V4.1 Utility Pro<br />Recraft V4.1 Utility Pro Vector |
| [V4](/docs/api-reference/models/recraft-v4) | Recraft V4<br />Recraft V4 Vector<br />Recraft V4 Pro<br />Recraft V4 Pro Vector |
| [V3](/docs/api-reference/models/recraft-v3) | Recraft V3 (aka Red Panda)<br />Recraft V3 Vector |
| [V2](/docs/api-reference/models/recraft-v2) | Recraft V2 (aka Recraft 20B)<br />Recraft V2 Vector |

[Recraft V4.1 Flash](/docs/api-reference/models/recraft-v4-1-flash), released in September 2026, is a fast, low-cost model with quality close to V4.1. Flash is built for high-volume generation and rapid iteration: an image takes about 1.3 seconds end-to-end and costs \$0.007 — the lowest price in the API. Unlike most fast models it doesn't drift into a generic AI look, and it follows prompts more closely than others in its class. Strong use cases include photography, portraits, atmosphere, complex scenes, mixed media, and logo concepts. Flash is raster-only, does not support styles, and is available for image generation only.

[Recraft V4 Styles](/docs/api-reference/models/recraft-v4-styles) models, released in August 2026, are a dedicated family built for style-consistent generation and the state of the art in style matching. You define a style once — from a single reference image or up to ten, with similar references sharpening the match and diverse ones widening the range — and every generation holds to it, preserving rendering technique, color, texture, and composition rather than just the overall look. References can come from anywhere — other generators, branding materials, or existing assets — and no training or fine-tuning is required. Two style match modes are available: Flexible, the default, matches the general vibe, closer to the styles experience known from V3 and refined for V4, while Precise follows the style meticulously. V4 Styles models always require a style, come in standard and Pro versions, both raster and vector, and offer the most attractive pricing for style-consistent generation.

[Recraft V4.1](/docs/api-reference/models/recraft-v4-1) models, released in mid-May 2026, are the next step beyond V4, with sharper, more polished, and more consistent results across the board. Photorealism takes a serious step forward — cleaner outputs, better object understanding, and noticeably sharper mockups. Prompt following has improved too: V4.1 reads intent more naturally, so shorter prompts produce stronger results. New illustration styles are now possible, and icons and vectors come out cleaner by default. V4.1 ships in two lines — V4.1, tuned for peak artistic and design quality, and V4.1 Utility, optimized for broader, general-purpose appeal. Each line is available in standard (1MP) versions for everyday work and fast iteration, and Pro (4MP) versions for print-ready assets and large-scale use.

[Recraft V4](/docs/api-reference/models/recraft-v4) models, released in February 2026, represent a ground-up rebuild and our most advanced generation to date. Focused on what matters for real work — design taste, prompt accuracy, and output quality at any size — V4 models deliver true design vision in composition, lighting, textures, and overall feel, along with the world's only production-grade vector generation. Available in two versions: V4 (1MP) for everyday work and fast iteration, and V4 Pro (4MP) for print-ready assets and large-scale use. Both share the same creative capabilities, design taste, and art-directed professional results.

[Recraft V3](/docs/api-reference/models/recraft-v3) models, released in October 2024, were new state-of-the-art models trained from scratch that introduced major advances in photorealism and text rendering. V3 ranked first on the Hugging Face Text-to-Image leaderboard for five consecutive months.

[Recraft V2](/docs/api-reference/models/recraft-v2) models, released in February 2024, were the first AI models built specifically for designers. V2 enabled the creation of both raster and vector images with anatomical accuracy, consistent brand styling, and precise iteration control.

All 21 models across these families are available in the Recraft API and within the Recraft web and mobile applications.

## Supported features

The Recraft API exposes the following capabilities. See [Endpoints](/docs/api-reference/endpoints) for full request and response schemas.

* [Generate image](/docs/api-reference/endpoints#generate-image) — create raster or vector images from a text prompt.
* [Create style](/docs/api-reference/endpoints#create-style) — upload reference images to define a reusable custom style.
* [Image to image](/docs/api-reference/endpoints#image-to-image) — generate variations of an existing image guided by a prompt.
* [Image inpainting](/docs/api-reference/endpoints#image-inpainting) — regenerate masked regions of an image while keeping the rest intact.
* [Image outpainting](/docs/api-reference/endpoints#image-outpainting) — extend an image beyond its original borders.
* [Replace background](/docs/api-reference/endpoints#replace-background) — swap the background of an image with a new one described by a prompt.
* [Generate background](/docs/api-reference/endpoints#generate-background) — generate a fresh background around a subject.
* [Vectorize image](/docs/api-reference/endpoints#vectorize-image) — convert a raster image into a scalable vector graphic.
* [Remove background](/docs/api-reference/endpoints#remove-background) — produce a transparent-background cutout of the subject.
* [Crisp upscale](/docs/api-reference/endpoints#crisp-upscale) — increase resolution without altering image content.
* [Creative upscale](/docs/api-reference/endpoints#creative-upscale) — increase resolution while regenerating finer details.
* [Refine details](/docs/api-reference/endpoints#refine-details) — re-render an image with Recraft V4.1 Pro, sharpening textures and fine details.
* [Erase region](/docs/api-reference/endpoints#erase-region) — remove selected objects or regions from an image.
* [Remix image](/docs/api-reference/endpoints#remix-image) — generate new versions of an image, keeping the overall concept intact.
* [Enhance prompt](/docs/api-reference/endpoints#enhance-prompt) — rewrite a short prompt into a richer, more detailed one.
* [Get user information](/docs/api-reference/endpoints#get-user-information) — fetch account details and remaining balance.

## Authentication

We use [Bearer](https://swagger.io/docs/specification/authentication/bearer-authentication/) API tokens for authentication. To access your API key, log in to Recraft, [enter your profile](https://app.recraft.ai/profile/api) and hit 'Generate' (available only if your API units balance is above zero). All requests should include your API key in an Authorization HTTP header as follows:\
\
`Authorization: Bearer RECRAFT_API_TOKEN`

A user may create multiple API tokens; however, all tokens share the same API units balance.

## Swagger

Interactive API documentation is available via [Swagger](https://external.api.recraft.ai/doc/#/). You can explore all available endpoints, test API calls, and view request/response schemas directly in your browser.

### REST / Python Library

The Recraft API adheres to REST principles, allowing you to interact using any utilities (e.g., curl), programming languages, or libraries of your choice.

One of the easiest of available alternatives is [OpenAI Python library](https://github.com/openai/openai-python) which is also compatible with Recraft API, but it’s important to remember that not all parameters/options are supported or implemented. Additionally, some parameters may have different meanings, or they may be quietly ignored if they are not applicable to the Recraft API.

Future examples will be shown using that library, for example, once installed, you can use the following code to be authenticated:

```python theme={null}
from openai import OpenAI

client = OpenAI(
    base_url='https://external.api.recraft.ai/v1',
    api_key=<RECRAFT_API_TOKEN>,
)
```
