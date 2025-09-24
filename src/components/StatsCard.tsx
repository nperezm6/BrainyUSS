import React from 'react';
import { TrendingUp, BookOpen, Users, Award } from 'lucide-react';

const StatsCard = () => {
  const stats = [
    {
      label: 'Apuntes Disponibles',
      value: '1,247',
      change: '+12%',
      icon: BookOpen,
      color: 'text-blue-400'
    },
    {
      label: 'Estudiantes Activos',
      value: '8,432',
      change: '+8%',
      icon: Users,
      color: 'text-emerald-400'
    },
    {
      label: 'Descargas Totales',
      value: '23,891',
      change: '+24%',
      icon: TrendingUp,
      color: 'text-purple-400'
    },
    {
      label: 'Apuntes Destacados',
      value: '156',
      change: '+5%',
      icon: Award,
      color: 'text-yellow-400'
    }
  ];

  return (
    <div className="grid grid-cols-2 lg:grid-cols-4 gap-4 mb-6">
      {stats.map((stat, index) => (
        <div key={index} className="bg-card border border-border rounded-lg p-4 hover:shadow-lg transition-all duration-200">
          <div className="flex items-center justify-between mb-2">
            <stat.icon className={`w-5 h-5 ${stat.color}`} />
            <span className="text-xs text-emerald-400 font-medium">{stat.change}</span>
          </div>
          <div>
            <p className="text-2xl font-bold text-foreground">{stat.value}</p>
            <p className="text-xs text-muted-foreground">{stat.label}</p>
          </div>
        </div>
      ))}
    </div>
  );
};

export default StatsCard;