import React, { useState } from 'react';
import axios from 'axios';
import SearchBar from './components/SearchBar';
import RecipeGrid from './components/RecipeGrid';

const API_URL = 'http://localhost:8080/api/recipes';

function App() {
  const [recipes, setRecipes] = useState([]);
  const [error, setError] = useState(null);

  const handleSearch = async (query) => {
    if (query.length < 3) {
      setRecipes([]);
      return;
    }
    try {
      const response = await axios.get(`${API_URL}/search`, { params: { query } });
      setRecipes(response.data);
      setError(null);
    } catch (err) {
      setError('Failed to fetch recipes. Is the backend running?');
      setRecipes([]);
    }
  };

  return (
    <div className="min-h-screen bg-gray-100">
      <header className="bg-white shadow">
        <div className="max-w-7xl mx-auto py-6 px-4 sm:px-6 lg:px-8">
          <h1 className="text-3xl font-bold text-gray-900">Recipe Search</h1>
        </div>
      </header>
      <main>
        <div className="max-w-7xl mx-auto py-6 sm:px-6 lg:px-8">
          <SearchBar onSearch={handleSearch} />
          {error && <p className="text-red-500 text-center mt-4">{error}</p>}
          <RecipeGrid recipes={recipes} />
        </div>
      </main>
    </div>
  );
}

export default App;