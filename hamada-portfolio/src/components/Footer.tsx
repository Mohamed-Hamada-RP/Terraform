import { profile } from '../data/profile'
export default function Footer() { return <footer className="border-t border-white/10 p-8 text-center"><p className="font-semibold text-white">Mohamed Hamada · Junior DevOps Engineer</p>
 <p className="my-2 flex justify-center gap-5"><a href={profile.github}>GitHub</a><a href={profile.linkedin}>LinkedIn</a><a href={`mailto:${profile.email}`}>Email</a></p><p className="text-sm">© {new Date().getFullYear()} Built with passion for DevOps and Cloud Engineering.</p></footer> }
