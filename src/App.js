import React, { useState } from 'react';
import './App.css';

function App() {
  const [count, setCount] = useState(0);

  return (
    <div className="App">
      <header className="App-header">
        <h1>🐳 React + Docker</h1>
        <p>Счётчик кликов</p>
        <h2>{count}</h2>
        <div className="button-group">
          <button onClick={() => setCount(count + 1)}>➕ Нажми меня</button>
          <button onClick={() => setCount(0)} className="reset-button">🔄 Сброс</button>
        </div>
        <p className="container-note">Приложение работает внутри контейнера!</p>
      </header>
    </div>
  );
}

export default App;