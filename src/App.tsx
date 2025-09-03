import React from 'react';
import Header from './components/Header';
import NotesGrid from './components/NotesGrid';
import ChatSidebar from './components/ChatSidebar';
import FilterBar from './components/FilterBar';
import StatsCard from './components/StatsCard';

function App() {
  return (
    <div className="min-h-screen bg-background text-foreground">
      <Header />
      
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