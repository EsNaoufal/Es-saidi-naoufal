// Jeu de Memory pour les soft skills
class MemoryGame {
    constructor() {
        this.skills = [
            { name: 'Professionalisation', icon: '💼', description: 'Capacité à adopter une attitude professionnelle' },
            { name: 'Travail d\'équipe', icon: '👥', description: 'Collaboration efficace avec les collègues' },
            { name: 'Autonomie', icon: '🎯', description: 'Capacité à travailler de manière indépendante' },
            { name: 'Rigueur', icon: '📋', description: 'Précision et méthode dans le travail' },
            { name: 'Confiance en soi', icon: '💪', description: 'Assurance dans ses capacités' },
            { name: 'Communiquer', icon: '💬', description: 'Transmission claire d\'informations' },
            { name: 'S\'adapter', icon: '🔄', description: 'Flexibilité face aux changements' },
            { name: 'Python', icon: '🐍', description: 'Maîtrise du langage de programmation Python' }
        ];
        
        this.cards = [...this.skills, ...this.skills];
        this.flippedCards = [];
        this.matchedPairs = 0;
        this.attempts = 0;
        this.discoveredSkills = [];
        
        this.init();
    }
    
    init() {
        this.shuffle();
        this.createBoard();
        this.updateStats();
    }
    
    shuffle() {
        for (let i = this.cards.length - 1; i > 0; i--) {
            const j = Math.floor(Math.random() * (i + 1));
            [this.cards[i], this.cards[j]] = [this.cards[j], this.cards[i]];
        }
    }
    
    createBoard() {
        const gameBoard = document.getElementById('memory-game');
        gameBoard.innerHTML = '';
        
        this.cards.forEach((skill, index) => {
            const card = document.createElement('div');
            card.className = 'memory-card';
            card.dataset.index = index;
            card.innerHTML = `
                <div class="card-face card-back">?</div>
                <div class="card-face card-front">
                    <div class="skill-icon">${skill.icon}</div>
                    <div class="skill-name">${skill.name}</div>
                </div>
            `;
            card.addEventListener('click', () => this.flipCard(card, index));
            gameBoard.appendChild(card);
        });
    }
    
    flipCard(card, index) {
        if (this.flippedCards.length === 2 || card.classList.contains('flipped') || card.classList.contains('matched')) {
            return;
        }
        
        card.classList.add('flipped');
        this.flippedCards.push({ card, index, skill: this.cards[index] });
        
        if (this.flippedCards.length === 2) {
            this.attempts++;
            this.updateStats();
            setTimeout(() => this.checkMatch(), 1000);
        }
    }
    
    checkMatch() {
        const [first, second] = this.flippedCards;
        
        if (first.skill.name === second.skill.name) {
            first.card.classList.add('matched');
            second.card.classList.add('matched');
            this.matchedPairs++;
            this.addDiscoveredSkill(first.skill);
            
            if (this.matchedPairs === this.skills.length) {
                setTimeout(() => this.showVictory(), 500);
            }
        } else {
            first.card.classList.remove('flipped');
            second.card.classList.remove('flipped');
        }
        
        this.flippedCards = [];
        this.updateStats();
    }
    
    addDiscoveredSkill(skill) {
        if (!this.discoveredSkills.find(s => s.name === skill.name)) {
            this.discoveredSkills.push(skill);
            this.updateDiscoveredSkills();
        }
    }
    
    updateDiscoveredSkills() {
        const skillsList = document.getElementById('skills-list');
        skillsList.innerHTML = '';
        
        this.discoveredSkills.forEach(skill => {
            const skillItem = document.createElement('div');
            skillItem.className = 'skill-item';
            skillItem.innerHTML = `
                <div class="skill-icon">${skill.icon}</div>
                <h3>Compétence : ${skill.name}</h3>
                <p>${skill.description}</p>
            `;
            skillsList.appendChild(skillItem);
        });
    }
    
    updateStats() {
        document.getElementById('attempts').textContent = this.attempts;
        document.getElementById('pairs-found').textContent = this.matchedPairs;
    }
    
    showVictory() {
        document.getElementById('victory-message').style.display = 'block';
    }
    
    restart() {
        this.flippedCards = [];
        this.matchedPairs = 0;
        this.attempts = 0;
        this.discoveredSkills = [];
        document.getElementById('victory-message').style.display = 'none';
        document.getElementById('skills-list').innerHTML = '';
        this.init();
    }
}

// Initialiser le jeu
document.addEventListener('DOMContentLoaded', () => {
    const game = new MemoryGame();
    
    document.getElementById('restart-btn').addEventListener('click', () => {
        game.restart();
    });
});
