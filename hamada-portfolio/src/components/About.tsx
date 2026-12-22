export default function About() {
 return <section id="about"><h2>About Me</h2><div className="max-w-3xl space-y-4">
  <p>I'm a Junior DevOps Engineer with a background in Information Technology and practical experience in building and automating software delivery workflows.</p>
  <p>My journey focuses on connecting development and operations through automation, containerization, CI/CD, cloud infrastructure, monitoring, and security.</p>
  <p>I enjoy learning new technologies, solving infrastructure challenges, and turning complex deployment processes into reliable and repeatable workflows.</p>
  <p>Currently, I'm enrolled in the NTI HireReady Professional DevSecOps Engineering Program, where I'm expanding my knowledge of cloud-native technologies, infrastructure automation, and secure software delivery.</p></div>
  <div className="mt-8 grid gap-4 md:grid-cols-3">{[['Education','B.Sc. in Information Technology'],['Training','260+ hours of DevOps training completed, now pursuing further professional training'],['Focus','DevOps, DevSecOps, Cloud Infrastructure, CI/CD']].map(([t,d]) => <div className="card" key={t}><h3>{t}</h3><p>{d}</p></div>)}</div></section>
}
