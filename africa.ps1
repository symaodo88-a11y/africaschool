import React, { useState, useEffect, useRef } from 'react';

export default function DevSchoolAfrique() {
  // --- BASE DE DONNÉES COMPLÈTE DES COURS ---
  const courses = [
    {
      id: 'html-css',
      title: 'HTML5 & CSS3 Moderne',
      desc: 'Apprends à créer et déployer tes premiers sites web responsives avec Flexbox, Grid et Tailwind CSS.',
      level: 'Débutant',
      duration: '4 semaines',
      lessonsCount: 12,
      chapters: [
        { title: 'Introduction au Web & Protocole HTTP', duration: '15 min', videoId: '1' },
        { title: 'Structure HTML5 & Sémantique', duration: '45 min', videoId: '2' },
        { title: 'Le Modèle de Boîte CSS & Flexbox', duration: '1h 20min', videoId: '3' },
        { title: 'Mise en ligne avec GitHub Pages', duration: '30 min', videoId: '4' }
      ],
      quiz: {
        question: "Que signifie l'attribut 'alt' dans une balise <img> ?",
        options: ["Permet d'aligner l'image", "Fournit un texte alternatif si l'image ne charge pas", "Modifie la hauteur"],
        correct: 1
      }
    },
    {
      id: 'javascript',
      title: 'JavaScript Révolution',
      desc: 'Maîtrise le langage le plus populaire du web : manipulation du DOM, requêtes API (Fetch), et programmation asynchrone.',
      level: 'Intermédiaire',
      duration: '6 semaines',
      lessonsCount: 18,
      chapters: [
        { title: 'Variables, Fonctions et Tableaux', duration: '50 min', videoId: '5' },
        { title: 'Sélection et Manipulation du DOM', duration: '1h 10min', videoId: '6' },
        { title: 'Promesses et API (Async/Await)', duration: '1h 45min', videoId: '7' },
        { title: 'Projet : Création d’une application météo africaine', duration: '2h 30min', videoId: '8' }
      ],
      quiz: {
        question: "Quelle méthode convertit un objet JSON en chaîne de caractères ?",
        options: ["JSON.parse()", "JSON.stringify()", "JSON.object()"],
        correct: 1
      }
    },
    {
      id: 'design',
      title: 'UI/UX Design & Photoshop',
      desc: 'Conçois des interfaces d’applications mobiles et crée des visuels professionnels pour les réseaux sociaux.',
      level: 'Créatif',
      duration: '5 semaines',
      lessonsCount: 10,
      chapters: [
        { title: 'Les fondamentaux du Design de Grille', duration: '40 min', videoId: '9' },
        { title: 'Maîtrise de l’outil Plume sur Photoshop', duration: '1h 15min', videoId: '10' },
        { title: 'Création d’une charte graphique de marque', duration: '55 min', videoId: '11' }
      ],
      quiz: {
        question: "En UI Design, que signifie l'acronyme CTA ?",
        options: ["Color Title Accent", "Call To Action (Bouton d'action)", "Control Text Area"],
        correct: 1
      }
    },
    {
      id: 'business',
      title: 'Freelancing & Business Digital',
      desc: 'Apprends à vendre tes compétences sur Upwork, à trouver des clients locaux en Afrique et à gérer tes finances.',
      level: 'Business',
      duration: '4 semaines',
      lessonsCount: 8,
      chapters: [
        { title: 'Créer un profil Upwork et ComeUp qui convertit', duration: '1h 05min', videoId: '12' },
        { title: 'Techniques de prospection par Email & LinkedIn', duration: '1h 30min', videoId: '13' },
        { title: 'Facturation, contrats et réception d’argent en Afrique', duration: '1h 15min', videoId: '14' }
      ],
      quiz: {
        question: "Quel est le meilleur moyen de sécuriser un contrat avec un client international ?",
        options: ["Travailler sans acompte", "Utiliser un contrat écrit ou une plateforme de séquestre (Escrow)", "Envoyer tout le code avant paiement"],
        correct: 1
      }
    }
  ];

  // --- ÉTATS (STATES) ---
  const [selectedLevel, setSelectedLevel] = useState('Tous');
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [formData, setFormData] = useState({ name: '', email: '', course: 'HTML5 & CSS3 Moderne' });
  const [userProfile, setUserProfile] = useState(null);
  
  // États pour l'Espace d'Apprentissage Actif
  const [activeCourse, setActiveCourse] = useState(null);
  const [selectedLesson, setSelectedLesson] = useState(0);
  const [quizAnswer, setQuizAnswer] = useState(null);
  const [quizSuccess, setQuizSuccess] = useState(null);
  const [completedLessons, setCompletedLessons] = useState({});

  const coursesSectionRef = useRef(null);
  const classroomSectionRef = useRef(null);

  // Charger le profil utilisateur s'il existe déjà dans le navigateur
  useEffect(() => {
    const savedProfile = localStorage.getItem('devschool_user');
    const savedProgress = localStorage.getItem('devschool_progress');
    if (savedProfile) setUserProfile(JSON.parse(savedProfile));
    if (savedProgress) setCompletedLessons(JSON.parse(savedProgress));
  }, []);

  // Filtrage des cours
  const filteredCourses = selectedLevel === 'Tous' 
    ? courses 
    : courses.filter(course => course.level === selectedLevel);

  const scrollToSection = (elementRef) => {
    elementRef.current?.scrollIntoView({ behavior: 'smooth' });
  };

  // Soumission de l'inscription
  const handleRegister = (e) => {
    e.preventDefault();
    const profile = { name: formData.name, email: formData.email, primaryCourse: formData.course };
    localStorage.setItem('devschool_user', JSON.stringify(profile));
    setUserProfile(profile);
    setIsModalOpen(false);
    
    // Ouvre automatiquement le cours choisi
    const courseToOpen = courses.find(c => c.title === formData.course);
    if (courseToOpen) {
      setActiveCourse(courseToOpen);
      setTimeout(() => scrollToSection(classroomSectionRef), 100);
    }
  };

  // Cocher une leçon comme terminée
  const toggleLessonComplete = (courseId, lessonIndex) => {
    const key = `${courseId}-${lessonIndex}`;
    const updated = { ...completedLessons, [key]: !completedLessons[key] };
    setCompletedLessons(updated);
    localStorage.setItem('devschool_progress', JSON.stringify(updated));
  };

  // Soumission du Quiz
  const handleQuizSubmit = (correctIndex) => {
    if (parseInt(quizAnswer) === correctIndex) {
      setQuizSuccess(true);
    } else {
      setQuizSuccess(false);
    }
  };

  // Se déconnecter / Réinitialiser
  const handleLogout = () => {
    localStorage.clear();
    setUserProfile(null);
    setActiveCourse(null);
    setCompletedLessons({});
  };

  return (
    <div className="min-h-screen bg-black text-white font-sans selection:bg-blue-500 selection:text-white">
      
      {/* BARRE DE NAVIGATION RAPIDE */}
      <nav className="border-b border-white/10 bg-black/50 backdrop-blur-md sticky top-0 z-40 px-6 py-4">
        <div className="max-w-7xl mx-auto flex justify-between items-center">
          <div className="text-xl font-black tracking-wider cursor-pointer" onClick={() => window.scrollTo({top:0, behavior:'smooth'})}>
            DEV<span className="text-blue-400">SCHOOL</span>
          </div>
          <div className="flex items-center gap-6">
            <button onClick={() => scrollToSection(coursesSectionRef)} className="text-sm text-gray-400 hover:text-white transition">Nos cours</button>
            {userProfile ? (
              <div className="flex items-center gap-4">
                <span className="text-xs bg-blue-500/10 text-blue-300 border border-blue-500/30 px-3 py-1.5 rounded-xl font-medium">
                  👋 {userProfile.name}
                </span>
                <button onClick={handleLogout} className="text-xs text-red-400 hover:underline">Quitter</button>
              </div>
            ) : (
              <button onClick={() => setIsModalOpen(true)} className="bg-blue-500 hover:bg-blue-600 px-4 py-2 rounded-xl text-sm font-semibold transition">
                S'inscrire
              </button>
            )}
          </div>
        </div>
      </nav>

      {/* HERO */}
      <section className="relative overflow-hidden border-b border-white/10">
        <div className="absolute inset-0 bg-gradient-to-br from-blue-600/20 via-purple-600/10 to-cyan-500/20 blur-3xl"></div>
        <div className="relative max-w-7xl mx-auto px-6 py-20 grid lg:grid-cols-2 gap-16 items-center">
          <div>
            <div className="inline-flex items-center rounded-full border border-blue-500/40 bg-blue-500/10 px-4 py-2 text-sm text-blue-300 mb-6">
              🌍 DevSchool Afrique v2.0 — Formations immersives
            </div>
            <h1 className="text-5xl md:text-7xl font-black leading-tight mb-6">
              DevSchool <span className="text-blue-400">Afrique</span>
            </h1>
            <p className="text-lg text-gray-300 max-w-xl leading-8 mb-8">
              Passe du statut de grand débutant à celui de professionnel du numérique prêt à encaisser ses premiers revenus depuis l'Afrique.
            </p>
            <div className="flex flex-wrap gap-4">
              <button onClick={() => setIsModalOpen(true)} className="bg-blue-500 hover:bg-blue-600 transition px-8 py-4 rounded-2xl font-semibold text-lg shadow-lg shadow-blue-500/20">
                Accéder à l'Espace Gratuit
              </button>
              <button onClick={() => scrollToSection(coursesSectionRef)} className="border border-white/20 hover:border-white/40 transition px-8 py-4 rounded-2xl font-semibold text-lg bg-white/5">
                Explorer le Catalogue
              </button>
            </div>
          </div>

          {/* TABLEAU DES STATISTIQUES */}
          <div className="bg-white/5 border border-white/10 rounded-3xl p-8 backdrop-blur-xl">
            <h3 className="text-xl font-bold mb-6 text-blue-400">✨ Pourquoi nous rejoindre ?</h3>
            <div className="space-y-4">
              <div className="flex justify-between border-b border-white/5 pb-3">
                <span className="text-gray-400">Contenu mis à jour</span>
                <span className="font-semibold text-green-400">Mai 2026 (À jour)</span>
              </div>
              <div className="flex justify-between border-b border-white/5 pb-3">
                <span className="text-gray-400">Format d'étude</span>
                <span className="font-semibold">Vidéo HD + Projets pratiques</span>
              </div>
              <div className="flex justify-between border-b border-white/5 pb-3">
                <span className="text-gray-400">Accompagnement</span>
                <span className="font-semibold text-purple-400">Salon d'entraide Discord</span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-400">Certificat de fin de cours</span>
                <span className="font-semibold">Inclus et vérifiable</span>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* ESPACE DE SALLE DE CLASSE VIRTUELLE (S'affiche si un cours est cliqué) */}
      {activeCourse && (
        <section ref={classroomSectionRef} className="border-b border-white/10 bg-neutral-950 scroll-mt-20">
          <div className="max-w-7xl mx-auto px-6 py-16">
            <div className="flex flex-wrap justify-between items-center mb-8 gap-4">
              <div>
                <span className="text-xs font-bold text-blue-400 uppercase tracking-widest">Salle de classe active</span>
                <h2 className="text-3xl font-black mt-1">{activeCourse.title}</h2>
              </div>
              <button onClick={() => setActiveCourse(null)} className="text-sm text-gray-400 hover:text-white border border-white/10 px-4 py-2 rounded-xl bg-white/5">
                Fermer la salle de classe
              </button>
            </div>

            <div className="grid lg:grid-cols-3 gap-8">
              {/* Colonne de gauche : Menu des leçons */}
              <div className="bg-white/5 border border-white/10 rounded-2xl p-6 h-fit space-y-3">
                <h4 className="font-bold text-lg mb-4 text-gray-300">Sommaire du cours</h4>
                {activeCourse.chapters.map((chapter, index) => {
                  const isDone = completedLessons[`${activeCourse.id}-${index}`];
                  return (
                    <div 
                      key={index}
                      onClick={() => { setSelectedLesson(index); setQuizAnswer(null); setQuizSuccess(null); }}
                      className={`p-4 rounded-xl cursor-pointer transition flex items-center justify-between border ${
                        selectedLesson === index 
                          ? 'bg-blue-600 border-blue-500 text-white' 
                          : 'bg-black/40 border-white/5 text-gray-300 hover:bg-white/5'
                      }`}
                    >
                      <div className="flex items-center gap-3">
                        <span className="text-xs text-white/50">0{index + 1}</span>
                        <p className="text-sm font-medium line-clamp-1">{chapter.title}</p>
                      </div>
                      <input 
                        type="checkbox" 
                        checked={!!isDone} 
                        onChange={(e) => { e.stopPropagation(); toggleLessonComplete(activeCourse.id, index); }}
                        className="rounded accent-green-400 h-4 w-4 cursor-pointer"
                      />
                    </div>
                  );
                })}
              </div>

              {/* Colonne du milieu/droite : Lecteur vidéo simulé & Quiz */}
              <div className="lg:col-span-2 space-y-6">
                {/* Lecteur vidéo simulé */}
                <div className="aspect-video w-full bg-neutral-900 border border-white/10 rounded-2xl flex flex-col items-center justify-center relative group p-6 overflow-hidden">
                  <div className="absolute inset-0 bg-gradient-to-t from-black/80 via-transparent to-black/20 z-10"></div>
                  <div className="w-20 h-20 rounded-full bg-blue-500 text-white flex items-center justify-center font-bold text-2xl shadow-xl shadow-blue-500/20 z-20 cursor-pointer hover:scale-105 transition">
                    ▶
                  </div>
                  <div className="absolute bottom-6 left-6 right-6 z-20 flex justify-between items-end">
                    <div>
                      <p className="text-xs text-blue-400 font-semibold">Leçon active</p>
                      <h3 className="text-xl font-bold">{activeCourse.chapters[selectedLesson]?.title}</h3>
                    </div>
                    <span className="text-xs bg-black/60 px-3 py-1.5 rounded-lg border border-white/10 backdrop-blur-md">
                      ⏱️ {activeCourse.chapters[selectedLesson]?.duration}
                    </span>
                  </div>
                </div>

                {/* Zone de Validation / Quiz de chapitre */}
                <div className="bg-white/5 border border-white/10 rounded-2xl p-6">
                  <h4 className="font-bold text-lg mb-2 text-yellow-400">💡 Mini-Quiz de validation</h4>
                  <p className="text-sm text-gray-300 mb-4">{activeCourse.quiz.question}</p>
                  
                  <div className="space-y-2">
                    {activeCourse.quiz.options.map((option, idx) => (
                      <label key={idx} className="flex items-center gap-3 p-3 bg-black/40 rounded-xl border border-white/5 cursor-pointer hover:border-white/20 transition">
                        <input 
                          type="radio" 
                          name="quiz-opt" 
                          value={idx}
                          checked={quizAnswer === String(idx)}
                          onChange={(e) => setQuizAnswer(e.target.value)}
                          className="accent-blue-500"
                        />
                        <span className="text-sm text-gray-300">{option}</span>
                      </label>
                    ))}
                  </div>

                  <div className="mt-4 flex items-center gap-4">
                    <button 
                      onClick={() => handleQuizSubmit(activeCourse.quiz.correct)}
                      disabled={quizAnswer === null}
                      className="bg-blue-500 hover:bg-blue-600 disabled:opacity-50 px-5 py-2.5 rounded-xl text-sm font-semibold transition"
                    >
                      Vérifier ma réponse
                    </button>
                    {quizSuccess === true && <p className="text-sm font-semibold text-green-400">✨ Excellent ! Bonne réponse.</p>}
                    {quizSuccess === false && <p className="text-sm font-semibold text-red-400">❌ Ce n'est pas tout à fait ça, réessaie !</p>}
                  </div>
                </div>
              </div>
            </div>
          </div>
        </section>
      )}

      {/* CATALOGUE DE COURS INTERACTIF */}
      <section ref={coursesSectionRef} className="max-w-7xl mx-auto px-6 py-24 scroll-mt-20">
        <div className="text-center mb-12">
          <p className="text-blue-400 uppercase tracking-widest text-sm font-bold mb-4">Nos Formations</p>
          <h2 className="text-4xl md:text-5xl font-black mb-6">Développe des compétences rentables</h2>
          <p className="text-gray-400 max-w-2xl mx-auto text-lg">
            Clique sur un cours pour ouvrir instantanément son syllabus interactif et démarrer ton étude.
          </p>
        </div>

        {/* Boutons de filtrage */}
        <div className="flex flex-wrap justify-center gap-3 mb-12">
          {['Tous', 'Débutant', 'Intermédiaire', 'Créatif', 'Business'].map((level) => (
            <button
              key={level}
              onClick={() => setSelectedLevel(level)}
              className={`px-5 py-2 rounded-xl text-sm font-medium transition ${
                selectedLevel === level 
                  ? 'bg-blue-500 text-white shadow-md' 
                  : 'bg-white/5 text-gray-400 hover:bg-white/10 hover:text-white'
              }`}
            >
              {level}
            </button>
          ))}
        </div>

        {/* Grille des cours */}
        <div className="grid md:grid-cols-2 xl:grid-cols-4 gap-8">
          {filteredCourses.map((course, index) => (
            <div
              key={course.id}
              onClick={() => {
                if (!userProfile) {
                  setIsModalOpen(true);
                } else {
                  setActiveCourse(course);
                  setSelectedLesson(0);
                  setQuizAnswer(null);
                  setQuizSuccess(null);
                  setTimeout(() => scrollToSection(classroomSectionRef), 100);
                }
              }}
              className="group bg-white/5 border border-white/10 rounded-3xl p-8 hover:bg-white/10 hover:border-blue-500/50 transition duration-300 flex flex-col justify-between cursor-pointer"
            >
              <div>
                <div className="w-12 h-12 rounded-2xl bg-blue-500/20 flex items-center justify-center text-blue-400 font-bold text-lg mb-6 group-hover:scale-110 transition duration-300">
                  {index + 1}
                </div>
                <h3 className="text-2xl font-bold mb-4 group-hover:text-blue-400 transition">{course.title}</h3>
                <p className="text-gray-400 leading-7 mb-6 text-sm">{course.desc}</p>
              </div>

              <div className="flex items-center justify-between pt-4 border-t border-white/5 mt-4">
                <span className="text-xs text-gray-500">📖 {course.lessonsCount} chapitres</span>
                <span className="inline-flex px-3 py-1 rounded-lg bg-black/40 border border-white/10 text-xs font-medium text-blue-300">
                  {course.level}
                </span>
              </div>
            </div>
          ))}
        </div>
      </section>

      {/* BLOC DES FONCTIONNALITÉS */}
      <section className="border-y border-white/10 bg-white/[0.01]">
        <div className="max-w-7xl mx-auto px-6 py-24 grid lg:grid-cols-3 gap-8">
          <div className="bg-black/40 border border-white/10 rounded-3xl p-8">
            <div className="text-3xl mb-4">🎥</div>
            <h3 className="text-2xl font-bold mb-4">Étudie à ton rythme</h3>
            <p className="text-gray-400 leading-7">Pas d'horaires fixes obligatoires. Tes vidéos et progressions restent stockées et accessibles 24h/24.</p>
          </div>
          <div className="bg-black/40 border border-white/10 rounded-3xl p-8">
            <div className="text-3xl mb-4">🛠️</div>
            <h3 className="text-2xl font-bold mb-4">Projets Pratiques Africains</h3>
            <p className="text-gray-400 leading-7">Des cas d'études inspirés d'entreprises locales pour te préparer idéalement aux réalités du marché continental.</p>
          </div>
          <div className="bg-black/40 border border-white/10 rounded-3xl p-8">
            <div className="text-3xl mb-4">🤝</div>
            <h3 className="text-2xl font-bold mb-4">Zéro frustration</h3>
            <p className="text-gray-400 leading-7">Une question sur un bug de code ou un blocage design ? Demande de l'aide immédiate à la communauté africaine.</p>
          </div>
        </div>
      </section>

      {/* ACCORDÉON / SECTION APPEL À L'ACTION */}
      <section className="max-w-5xl mx-auto px-6 py-24 text-center">
        <div className="bg-gradient-to-r from-blue-600/20 to-purple-600/20 border border-white/10 rounded-[40px] p-12 backdrop-blur-xl">
          <h2 className="text-4xl md:text-5xl font-black mb-6">Commence ton parcours dans la tech aujourd’hui</h2>
          <p className="text-gray-300 text-lg max-w-2xl mx-auto leading-8 mb-10">
            Rejoins nos milliers de membres actifs et développe l'indépendance financière grâce aux métiers du numérique.
          </p>
          <button onClick={() => setIsModalOpen(true)} className="bg-blue-500 hover:bg-blue-600 transition px-10 py-5 rounded-2xl font-bold text-lg shadow-xl shadow-blue-500/30">
            Créer mon espace gratuit maintenant
          </button>
        </div>
      </section>

      {/* FOOTER */}
      <footer className="border-t border-white/10 py-10 text-center text-gray-500 text-sm">
        © 2026 DevSchool Afrique — Tous droits réservés.
      </footer>

      {/* FORMULAIRE D'INSCRIPTION POPUP (MODAL) */}
      {isModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/80 backdrop-blur-md">
          <div className="bg-neutral-900 border border-white/10 rounded-3xl w-full max-w-md p-8 relative shadow-2xl">
            <button onClick={() => setIsModalOpen(false)} className="absolute top-4 right-4 text-gray-400 hover:text-white text-xl p-2">✕</button>
            <h3 className="text-2xl font-bold mb-2">Accès Immédiat 🚀</h3>
            <p className="text-gray-400 text-sm mb-6">Entre tes détails pour ouvrir ta session d'apprentissage personnelle.</p>
            
            <form onSubmit={handleRegister} className="space-y-4">
              <div>
                <label className="block text-sm font-medium text-gray-300 mb-2">Prénom ou Pseudo</label>
                <input 
                  type="text" required value={formData.name}
                  onChange={(e) => setFormData({...formData, name: e.target.value})}
                  placeholder="Ex: Kwamé" 
                  className="w-full bg-black border border-white/10 rounded-xl px-4 py-3 text-white focus:outline-none focus:border-blue-500 transition"
                />
              </div>
              <div>
                <label className="block text-sm font-medium text-gray-300 mb-2">Adresse Email</label>
                <input 
                  type="email" required value={formData.email}
                  onChange={(e) => setFormData({...formData, email: e.target.value})}
                  placeholder="kwame@dev.site" 
                  className="w-full bg-black border border-white/10 rounded-xl px-4 py-3 text-white focus:outline-none focus:border-blue-500 transition"
                />
              </div>
              <div>
                <label className="block text-sm font-medium text-gray-300 mb-2">Ton premier cours ciblé</label>
                <select 
                  value={formData.course}
                  onChange={(e) => setFormData({...formData, course: e.target.value})}
                  className="w-full bg-black border border-white/10 rounded-xl px-4 py-3 text-white focus:outline-none focus:border-blue-500 transition"
                >
                  {courses.map(c => <option key={c.id} value={c.title}>{c.title}</option>)}
                </select>
              </div>
              <button type="submit" className="w-full bg-blue-500 hover:bg-blue-600 text-white font-semibold py-4 rounded-xl mt-4 transition">
                Générer mon espace de cours
              </button>
            </form>
          </div>
        </div>
      )}

    </div>
  );
}