import React, { useState } from 'react';
import { mockNotes } from '../data/mockNotes';
import NoteCard from './NoteCard';
import { Note } from '../types/Note';

const NotesGrid = () => {
  const [notes, setNotes] = useState<Note[]>(mockNotes);

  const handleRatingChange = (noteId: string, newRating: number) => {
    setNotes(prevNotes =>
      prevNotes.map(note =>
        note.id === noteId ? { ...note, rating: newRating } : note
      )
    );
  };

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
            <span>{notes.length} apuntes disponibles</span>
          </span>
        </div>
      </div>

      {/* Grid de tarjetas */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-2 xl:grid-cols-3 gap-8">
        {notes.map((note, index) => (
          <div 
            key={note.id} 
            className="animate-slide-up"
            style={{ 
              animationDelay: `${index * 100}ms`,
              animationFillMode: 'both'
            }}
          >
            <NoteCard note={note} onRatingChange={handleRatingChange} />
          </div>
        ))}
      </div>
    </div>
  );
};

export default NotesGrid;