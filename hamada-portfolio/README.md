# Mohamed Hamada – Portfolio
- Install: `npm install` (Node 20.19+)
- Run locally: `npm run dev`
- Build: `npm run build` (output in `dist/`); check with `npm run preview`
- Deploy: GitHub Pages: publish the *contents of dist/*. Netlify, Vercel, Cloudflare Pages: build command `npm run build`, output `dist`. AWS: upload `dist/` to S3 and serve through CloudFront.
- Personal info and social links: `src/data/profile.ts`; page text is in `src/components/`; phone and email show publicly.
- Add a project or repo URL: `src/data/projects.ts`
- Replace CV: overwrite `public/Mohamed_Hamada_CV.pdf`
- Social preview: update the `og:image` URL in `index.html` to your real domain.
