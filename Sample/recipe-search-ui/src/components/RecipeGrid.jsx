import React, { useState, useMemo } from 'react';

const RecipeCard = ({ recipe }) => (
  <div className="bg-white rounded-lg shadow-md overflow-hidden transform hover:scale-105 transition-transform duration-300">
    <img src={recipe.image} alt={recipe.name} className="w-full h-48 object-cover" />
    <div className="p-4">
      <h3 className="text-lg font-semibold">{recipe.name}</h3>
      <p className="text-gray-600">{recipe.cuisine}</p>
      <div className="mt-2">
        <span className="text-sm font-medium text-gray-800">Cook Time: {recipe.cookTimeMinutes} mins</span>
      </div>
      <div className="mt-2 flex flex-wrap gap-2">
        {recipe.tags.map(tag => (
          <span key={tag} className="px-2 py-1 bg-gray-200 text-gray-800 text-xs rounded-full">{tag}</span>
        ))}
      </div>
    </div>
  </div>
);

const RecipeGrid = ({ recipes }) => {
  const [sortOrder, setSortOrder] = useState('asc');
  const [selectedTags, setSelectedTags] = useState([]);

  const allTags = useMemo(() => {
    const tags = new Set();
    recipes.forEach(recipe => {
      recipe.tags.forEach(tag => tags.add(tag));
    });
    return Array.from(tags);
  }, [recipes]);

  const handleTagChange = (tag) => {
    setSelectedTags(prev =>
      prev.includes(tag) ? prev.filter(t => t !== tag) : [...prev, tag]
    );
  };

  const sortedAndFilteredRecipes = useMemo(() => {
    let filtered = recipes;
    if (selectedTags.length > 0) {
      filtered = recipes.filter(recipe =>
        selectedTags.every(tag => recipe.tags.includes(tag))
      );
    }

    return filtered.sort((a, b) => {
      if (sortOrder === 'asc') {
        return a.cookTimeMinutes - b.cookTimeMinutes;
      } else {
        return b.cookTimeMinutes - a.cookTimeMinutes;
      }
    });
  }, [recipes, sortOrder, selectedTags]);

  if (recipes.length === 0) {
    return <p className="text-center text-gray-500 mt-8">No recipes found. Try a different search!</p>;
  }

  return (
    <div>
      <div className="flex justify-between items-center mb-4 mt-8">
        <div>
          <label htmlFor="sort-order" className="mr-2 font-medium">Sort by Cook Time:</label>
          <select
            id="sort-order"
            value={sortOrder}
            onChange={(e) => setSortOrder(e.target.value)}
            className="border border-gray-300 rounded-md px-2 py-1"
          >
            <option value="asc">Ascending</option>
            <option value="desc">Descending</option>
          </select>
        </div>
      </div>

      <div className="mb-4">
        <p className="font-medium mb-2">Filter by Tags:</p>
        <div className="flex flex-wrap gap-2">
          {allTags.map(tag => (
            <button
              key={tag}
              onClick={() => handleTagChange(tag)}
              className={`px-3 py-1 text-sm rounded-full transition-colors ${
                selectedTags.includes(tag)
                  ? 'bg-blue-500 text-white'
                  : 'bg-gray-200 text-gray-800 hover:bg-gray-300'
              }`}
            >
              {tag}
            </button>
          ))}
        </div>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-6">
        {sortedAndFilteredRecipes.map(recipe => (
          <RecipeCard key={recipe.id} recipe={recipe} />
        ))}
      </div>
    </div>
  );
};

export default RecipeGrid;