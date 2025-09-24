import React, { useState, useEffect } from 'react';
import Header from './components/Header';
import NotesGrid from './components/NotesGrid';
import ChatSidebar from './components/ChatSidebar';
import FilterBar from './components/FilterBar';
import StatsCard from './components/StatsCard';
import LoginForm from './components/LoginForm';
import RegisterForm from './components/RegisterForm';

function App() {
  const [token, setToken] = useState<string | null>(localStorage.getItem('token'));
  const [userData, setUserData] = useState<any>(null);
  const [showRegister, setShowRegister] = useState(false);

  useEffect(() => {
    if (token) {
      // Obtener datos del usuario
      fetch('http://localhost:3000/api/users/me', {
        headers: {
          'Authorization': `Bearer ${token}`
        }
      })
      .then(res => {
        if (!res.ok) {
          throw new Error('Token inválido');
        }
        return res.json();
      })
      .then(data => {
        setUserData(data);
      })
      .catch(() => {
        // Si hay error, limpiar el token
        localStorage.removeItem('token');
        setToken(null);
      });
    }
  }, [token]);

  const handleLogin = (newToken: string) => {
    localStorage.setItem('token', newToken);
    setToken(newToken);
  };

  if (!token) {
    if (showRegister) {
      return (
        <RegisterForm 
          onRegisterSuccess={handleLogin}
          onBack={() => setShowRegister(false)}
        />
      );
    }
    return (
      <LoginForm 
        onLogin={handleLogin}
        onRegister={() => setShowRegister(true)}
      />
    );
  }

  return (
    <div className="min-h-screen bg-background text-foreground">
      <Header userName={userData?.name} onLogout={() => {
        localStorage.removeItem('token');
        setToken(null);
        setUserData(null);
      }} />
      
      <div className="flex">
        {/* Contenido principal */}
        <main className="flex-1 min-h-screen">
          <div className="max-w-7xl mx-auto p-6">
            <StatsCard />
            <FilterBar />
            <NotesGrid />
          </div>
        </main>
        
        {/* Sidebar del chat */}
        <ChatSidebar />
      </div>
    </div>
  );
}

export default App;