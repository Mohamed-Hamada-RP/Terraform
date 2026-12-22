import photo from '../assets/hamada.jpg'; import { profile } from '../data/profile'
export default function Hero() {
 return <section id="home" className="grid items-center gap-10 md:grid-cols-2">
  <div><h1 className="text-4xl font-black text-white md:text-5xl">Hi, I'm Mohamed Hamada.</h1>
   <p className="mt-3 text-lg text-cyan-300">Junior DevOps Engineer | Cloud & DevSecOps Enthusiast</p>
   <p className="mt-4">I build automated, secure, and scalable infrastructure. Passionate about CI/CD, Cloud Computing, Infrastructure as Code, and modern DevOps practices.</p>
   <div className="mt-6 flex flex-wrap items-center gap-3"><a className="btn bg-blue-600" href="#projects">Explore My Projects</a><a className="btn" href="#contact">Contact Me</a><a className="underline" href={profile.cv} download>Download My CV</a></div></div>
  <div className="space-y-5"><img src={photo} alt="Mohamed Hamada" width={640} height={640} className="mx-auto w-52 rounded-full border-4 border-blue-500 shadow-[0_0_50px_#3b82f680]" />
   <pre className="card whitespace-pre-wrap font-mono text-sm text-cyan-200">{`$ whoami\nMohamed Hamada\n\n$ role\nJunior DevOps Engineer\n\n$ focus\nAutomation | Cloud | DevSecOps `}<span className="cursor">▌</span></pre></div>
 </section>
}
