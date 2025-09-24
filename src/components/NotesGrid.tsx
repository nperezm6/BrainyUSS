import React, { useState } from 'react';
import { mockNotes } from '../data/mockNotes';
import NoteCard from './NoteCard';
import { Note } from '../types/Note';

const NotesGrid = () => {
  const [notes, setNotes] = useState<Note[]>(mockNotes);
  const [filter, setFilter] = useState('');

  const handleRatingChange = (noteId: string, newRating: number) => {
    setNotes(prevNotes =>
      prevNotes.map(note =>
        note.id === noteId ? { ...note, rating: newRating } : note
      )
    );
  };

  const handleDownload = (noteId: string) => {
    setNotes(prevNotes => prevNotes.map(n => n.id === noteId ? { ...n, downloadCount: (n.downloadCount || 0) + 1 } : n));
  };

  const handleView = (note: Note) => {
    // increment visits locally (visual feedback)
    setNotes(prevNotes => prevNotes.map(n => n.id === note.id ? { ...n, downloadCount: (n.downloadCount || 0) + 1 } : n));
    if ((note as any).contentUrl) window.open((note as any).contentUrl, '_blank');
  };

  const filtered = notes.filter(n => !filter || n.subject.includes(filter) || n.title.includes(filter));

  return (
    <div className="p-6">
      {/* Header de la sección */}
      <div className="mb-8">
        <h2 className="text-3xl font-bold text-foreground mb-2">
          Apuntes Disponibles
        </h2>
        <p className="text-muted-foreground">
          Descubre y accede a los mejores apuntes compartidos por la comunidad universitaria
        </p>
        <div className="mt-4 flex items-center space-x-4 text-sm text-muted-foreground">
          <span className="flex items-center space-x-2">
            <div className="w-2 h-2 bg-primary rounded-full"></div>
            <span>{filtered.length} apuntes disponibles</span>
          </span>
        </div>
      </div>

      {/* Grid de tarjetas */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-2 xl:grid-cols-3 gap-8">
        {filtered.map((note, index) => (
          <div 
            key={note.id} 
            className="animate-slide-up"
            style={{ 
              animationDelay: `${index * 100}ms`,
              animationFillMode: 'both'
            }}
          >
            <NoteCard note={note} onRatingChange={handleRatingChange} onDownload={handleDownload} onView={handleView} />
          </div>
        ))}
      </div>
    </div>
  );
};

export default NotesGrid;