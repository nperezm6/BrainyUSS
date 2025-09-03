import React, { useState } from 'react';
import { Send, Bot, User, Minimize2, Maximize2 } from 'lucide-react';
import { ChatMessage } from '../types/Note';

const ChatSidebar = () => {
  const [messages, setMessages] = useState<ChatMessage[]>([
    {
      id: '1',
      text: '¡Hola! Soy tu asistente académico. ¿En qué puedo ayudarte hoy?',
      sender: 'bot',
      timestamp: new Date()
    }
  ]);
  const [inputValue, setInputValue] = useState('');
  const [isMinimized, setIsMinimized] = useState(false);

  const handleSendMessage = () => {
    if (!inputValue.trim()) return;

    const userMessage: ChatMessage = {
      id: Date.now().toString(),
      text: inputValue,
      sender: 'user',
      timestamp: new Date()
    };

    setMessages(prev => [...prev, userMessage]);

    // Simular respuesta del bot
    setTimeout(() => {
      const botMessage: ChatMessage = {
        id: (Date.now() + 1).toString(),
        text: getBotResponse(inputValue),
        sender: 'bot',
        timestamp: new Date()
      };
      setMessages(prev => [...prev, botMessage]);
    }, 1000);

    setInputValue('');
  };

  const getBotResponse = (userInput: string): string => {
    const input = userInput.toLowerCase();
    
    if (input.includes('matemáticas') || input.includes('cálculo')) {
      return 'Te puedo ayudar con matemáticas. Revisa los apuntes de "Fundamentos de Cálculo Diferencial" que tienen excelentes ejercicios resueltos.';
    } else if (input.includes('programación') || input.includes('código')) {
      return 'Para programación, te recomiendo los apuntes de "Programación Orientada a Objetos en Java" y "Algoritmos y Estructuras de Datos".';
    } else if (input.includes('machine learning') || input.includes('ia')) {
      return 'Los apuntes de "Machine Learning: Redes Neuronales" son excelentes para empezar con IA. Incluyen implementaciones prácticas.';
    } else if (input.includes('base') && input.includes('datos')) {
      return 'Para bases de datos, consulta "Diseño de Bases de Datos Relacionales" que cubre normalización y SQL avanzado.';
    } else {
      return 'Puedo ayudarte a encontrar apuntes específicos, resolver dudas sobre materias, o recomendarte recursos según tu carrera. ¿Qué necesitas?';
    }
  };

  const handleKeyPress = (e: React.KeyboardEvent) => {
    if (e.key === 'Enter' && !e.shiftKey) {
      e.preventDefault();
      handleSendMessage();
    }
  };

  return (
    <div className={`bg-card border-l border-border flex flex-col transition-all duration-300 ${
      isMinimized ? 'w-16' : 'w-80'
    } h-screen sticky top-0`}>
      {/* Header del chat */}
      <div className="p-4 border-b border-border flex items-center justify-between">
        {!isMinimized && (
          <div className="flex items-center space-x-2">
            <div className="w-8 h-8 bg-gradient-to-br from-secondary to-primary rounded-full flex items-center justify-center">
              <Bot className="w-4 h-4 text-white" />
            </div>
            <div>
              <h3 className="font-semibold text-foreground">Asistente Académico</h3>
              <p className="text-xs text-muted-foreground">En línea</p>
            </div>
          </div>
        )}
        <button 
          onClick={() => setIsMinimized(!isMinimized)}
          className="p-1 text-muted-foreground hover:text-foreground transition-colors"
        >
          {isMinimized ? <Maximize2 className="w-4 h-4" /> : <Minimize2 className="w-4 h-4" />}
        </button>
      </div>

      {!isMinimized && (
        <>
          {/* Área de mensajes */}
          <div className="flex-1 overflow-y-auto p-4 space-y-4 custom-scrollbar">
            {messages.map((message) => (
              <div
                key={message.id}
                className={`flex ${message.sender === 'user' ? 'justify-end' : 'justify-start'}`}
              >
                <div className={`flex items-start space-x-2 max-w-[85%] ${
                  message.sender === 'user' ? 'flex-row-reverse space-x-reverse' : ''
                }`}>
                  <div className={`w-6 h-6 rounded-full flex items-center justify-center ${
                    message.sender === 'user' 
                      ? 'bg-primary' 
                      : 'bg-secondary'
                  }`}>
                    {message.sender === 'user' ? (
                      <User className="w-3 h-3 text-white" />
                    ) : (
                      <Bot className="w-3 h-3 text-white" />
                    )}
                  </div>
                  <div className={`p-3 rounded-lg ${
                    message.sender === 'user'
                      ? 'bg-primary text-primary-foreground'
                      : 'bg-accent text-foreground'
                  }`}>
                    <p className="text-sm leading-relaxed">{message.text}</p>
                  </div>
                </div>
              </div>
            ))}
          </div>

          {/* Input de mensaje */}
          <div className="p-4 border-t border-border">
            <div className="flex space-x-2">
              <input
                type="text"
                value={inputValue}
                onChange={(e) => setInputValue(e.target.value)}
                onKeyPress={handleKeyPress}
                placeholder="Escribe tu pregunta..."
                className="flex-1 bg-input border border-border rounded-lg px-3 py-2 text-foreground placeholder-muted-foreground focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent text-sm"
              />
              <button
                onClick={handleSendMessage}
                disabled={!inputValue.trim()}
                className="bg-primary hover:bg-primary/90 disabled:bg-muted disabled:cursor-not-allowed text-primary-foreground p-2 rounded-lg transition-all duration-200 hover:shadow-lg hover:shadow-primary/25"
              >
                <Send className="w-4 h-4" />
              </button>
            </div>
          </div>
        </>
      )}
    </div>
  );
};

export default ChatSidebar;