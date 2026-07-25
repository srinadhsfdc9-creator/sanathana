const { initializeApp } = require('firebase/app');
const { getFirestore, collection, getDocs, query, where } = require('firebase/firestore');

const firebaseConfig = {
  apiKey: 'AIzaSyDu5JLqQH89ZScXkcfkmw4x3Cb9Uy4PwQ8',
  appId: '1:998708491195:web:4538fece752571ab09ca9e',
  messagingSenderId: '998708491195',
  projectId: 'sanatana-darshan',
  storageBucket: 'sanatana-darshan.firebasestorage.app',
};

const app = initializeApp(firebaseConfig);
const db = getFirestore(app);

async function inspect() {
  try {
    const q = query(collection(db, 'temples'), where('network', '==', 'char_dham'));
    const snap = await getDocs(q);
    console.log(`\n=== Found ${snap.docs.length} Char Dham docs in Firestore ===`);
    snap.docs.forEach(doc => {
      const data = doc.data();
      console.log(`ID: "${doc.id}" | Name: "${data.name?.en}" | NetworkIndex: ${data.networkIndex}`);
    });
  } catch (e) {
    console.error('Error fetching temples:', e);
  }
}

inspect();
