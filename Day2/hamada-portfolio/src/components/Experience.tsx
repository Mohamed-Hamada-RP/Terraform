import { experience } from '../data/experience'
export default function Experience() {
 return <section id="experience"><h2>Experience & Professional Training</h2><ol className="border-l-2 border-blue-500 pl-6">{experience.map(e =>
  <li key={e.title} className="card mb-5"><h3>{e.title}</h3><p className="text-sm text-cyan-300">{e.meta}</p><ul className="mt-2 list-disc pl-5">{e.points.map(x => <li key={x}>{x}</li>)}</ul></li>)}</ol></section>
}
