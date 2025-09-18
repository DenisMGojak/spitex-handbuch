// Avatar Generator for Person Cards
function generateAvatar(name) {
    // Extract initials from name
    const nameParts = name.split(' ');
    let initials = '';
    
    // Get first letter of first name and first letter of last name
    if (nameParts.length >= 2) {
        initials = nameParts[0].charAt(0) + nameParts[nameParts.length - 1].charAt(0);
    } else if (nameParts.length === 1) {
        initials = nameParts[0].charAt(0) + nameParts[0].charAt(1);
    }
    
    return initials.toUpperCase();
}

// Function to add avatars to all person cards
function addAvatarsToPersonCards() {
    const personCards = document.querySelectorAll('.person-card');
    
    personCards.forEach(card => {
        // Check if avatar already exists
        if (card.querySelector('.person-avatar')) {
            return;
        }
        
        const nameElement = card.querySelector('.person-name');
        if (!nameElement) return;
        
        const name = nameElement.textContent.trim();
        const initials = generateAvatar(name);
        
        // Create avatar element
        const avatar = document.createElement('div');
        avatar.className = 'person-avatar';
        avatar.textContent = initials;
        
        // Create info wrapper
        const infoWrapper = document.createElement('div');
        infoWrapper.className = 'person-info';
        
        // Move existing content to info wrapper
        const roleElement = card.querySelector('.person-role');
        if (roleElement) {
            infoWrapper.appendChild(roleElement);
        }
        infoWrapper.appendChild(nameElement);
        
        // Clear card and add new structure
        card.innerHTML = '';
        card.appendChild(avatar);
        card.appendChild(infoWrapper);
    });
}

// Run when DOM is loaded
document.addEventListener('DOMContentLoaded', function() {
    addAvatarsToPersonCards();
});