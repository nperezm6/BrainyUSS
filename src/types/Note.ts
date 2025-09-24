export interface Note {
  id: string;
  title: string;
  subject: string;
  subjectColor: string;
  description: string;
  rating: number;
  author: string;
  downloadCount: number;
  createdAt: string;
}

export interface ChatMessage {
  id: string;
  text: string;
  sender: 'user' | 'bot';
  timestamp: Date;
}