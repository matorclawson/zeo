- date: 2026-08-08
  stream: profrod-site
  sow-ref: MASTER-SOW-9
  kind: craft
  genre: learnings
  lesson: >
    Discriminate between asset URLs and enum pose keys prior to component invocation, and always route to the singular endpoint defined in React Router.
  ground: >
    CourseHero failed to render course.image WebP paths when passed into ProfRod variant props, and AuthModal generated 404s by linking to plural /lessons/ instead of singular /lesson/.
