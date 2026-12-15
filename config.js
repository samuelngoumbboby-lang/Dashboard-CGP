// Connexion à Supabase pour la synchro entre appareils.
// L'URL du projet et la clé "publishable" (ou "anon") sont publiques par
// conception : la sécurité vient des règles RLS de supabase/schema.sql.
// Ne mets JAMAIS ici la clé "secret" ou "service_role".
window.PW_CONFIG = {
  supabaseUrl: '',   // ex. https://abcdefgh.supabase.co
  supabaseKey: ''    // ex. sb_publishable_... ou eyJ... (clé anon)
};
