import { skills } from '../data/skills'
export default function Skills() {
 return <section id="skills"><h2>Technical Skills</h2><div className="grid gap-4 md:grid-cols-2">{skills.map(({ title, icon: Icon, items }) =>
  <div className="card" key={title}><h3 className="mb-3 flex gap-2"><Icon className="text-cyan-300" />{title}</h3><ul className="flex flex-wrap gap-2">{items.map(i => <li className="tag" key={i}>{i}</li>)}</ul></div>)}</div></section>
}
