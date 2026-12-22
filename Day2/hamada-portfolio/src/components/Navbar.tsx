import { useEffect, useState } from 'react'; import { Menu, X, Github, Linkedin } from 'lucide-react'; import { profile } from '../data/profile'
const links = ['home','about','skills','projects','experience','contact']
export default function Navbar() {
 const [open, setOpen] = useState(false); const [active, setActive] = useState('home')
 useEffect(() => { const o = new IntersectionObserver(es => es.forEach(e => e.isIntersecting && setActive(e.target.id)), { rootMargin: '-30% 0px -65% 0px' })
  links.forEach(id => { const el = document.getElementById(id); if (el) o.observe(el) }); return () => o.disconnect() }, [])
 return <header className="sticky top-0 z-10 border-b border-white/10 bg-[#060b18]/90 backdrop-blur">
  <nav aria-label="Main" className="mx-auto flex max-w-5xl flex-wrap items-center gap-4 px-5 py-3">
   <a href="#home" className="mr-auto text-xl font-black text-cyan-300">MH</a>
   <button className="md:hidden" aria-label="Menu" aria-expanded={open} onClick={() => setOpen(!open)}>{open ? <X /> : <Menu />}</button>
   <div className={`${open ? 'flex' : 'hidden'} w-full flex-col gap-4 md:flex md:w-auto md:flex-row md:items-center`}>
    {links.map(l => <a key={l} href={'#'+l} onClick={() => setOpen(false)} className={`capitalize ${active === l ? 'text-cyan-300' : ''}`}>{l}</a>)}
    <a href={profile.github} target="_blank" rel="noreferrer" aria-label="GitHub"><Github size={20} /></a>
    <a href={profile.linkedin} target="_blank" rel="noreferrer" aria-label="LinkedIn"><Linkedin size={20} /></a>
    <a href="#contact" className="btn" onClick={() => setOpen(false)}>Contact Me</a>
   </div></nav></header>
}
