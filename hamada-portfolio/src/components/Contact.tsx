import type { FormEvent } from 'react'; import { profile } from '../data/profile'
export default function Contact() {
 const send = (e: FormEvent<HTMLFormElement>) => { e.preventDefault(); const f = new FormData(e.currentTarget)
  location.href = `mailto:${profile.email}?subject=${encodeURIComponent(String(f.get('subject')))}&body=${encodeURIComponent(`${f.get('message')}\n\n${f.get('name')} (${f.get('email')})`)}` }
 return <section id="contact" className="grid gap-8 md:grid-cols-2"><div><h2>Let's Build Something Together.</h2>
  <p>I'm always interested in connecting with professionals, discussing DevOps technologies, collaborating on projects, and exploring new opportunities.</p>
  <ul className="my-5 space-y-2"><li><a href={`mailto:${profile.email}`}>{profile.email}</a></li><li><a href={`tel:${profile.phone.replaceAll(' ','')}`}>{profile.phone}</a></li><li><a className="underline" href={profile.linkedin} target="_blank" rel="noreferrer">LinkedIn</a></li><li><a className="underline" href={profile.github} target="_blank" rel="noreferrer">GitHub</a></li><li>Cairo, Egypt</li></ul>
  <a className="btn bg-blue-600" href={`mailto:${profile.email}`}>Let's Connect</a></div>
  <form onSubmit={send} className="space-y-3">{['name','email','subject'].map(n => <input key={n} name={n} type={n === 'email' ? 'email' : 'text'} placeholder={n[0].toUpperCase()+n.slice(1)} aria-label={n} required />)}
   <textarea name="message" rows={4} placeholder="Message" aria-label="message" required /><button className="btn">Open in email app</button><p className="text-sm text-slate-400">This opens your email app; press send there.</p></form></section>
}
