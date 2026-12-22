import { useState } from 'react'; import { projects, type Project } from '../data/projects'
function Card({ p }: { p: Project }) {
 const [open, setOpen] = useState(false)
 return <article className="card"><span className="tag">{p.status}</span><h3 className="mt-3 text-xl">{p.title}</h3><p className="my-3">{p.text}</p>
  <ul className="flex flex-wrap gap-2">{p.tech.map(t => <li className="tag" key={t}>{t}</li>)}</ul>
  {p.flow && <ol aria-label="CI/CD workflow" className="mt-5 flex flex-wrap items-center gap-2 text-sm">{p.flow.map((s, i) => <li key={s} className="flex items-center gap-2">{i > 0 && <span aria-hidden>→</span>}<span className="rounded-lg border border-cyan-400/40 px-2 py-1">{s}</span></li>)}</ol>}
  {open && <ul className="mt-4 list-disc pl-5">{p.details.map(d => <li key={d}>{d}</li>)}</ul>}
  <div className="mt-5 flex flex-wrap gap-3"><button className="btn" aria-expanded={open} onClick={() => setOpen(!open)}>{open ? 'Hide Details' : 'View Details'}</button>
   {p.repo ? <a className="btn" href={p.repo} target="_blank" rel="noreferrer">GitHub Repository</a> : <span className="self-center text-sm text-slate-400">Repository link coming soon</span>}</div></article>
}
export default function Projects() { return <section id="projects"><h2>Featured Projects</h2><div className="space-y-5">{projects.map(p => <Card key={p.title} p={p} />)}</div></section> }
