// script.js - Client-side validation and confirmation for Agent Management

// Helper: Show error message near an element
function showError(inputElement, message) {
    let error = inputElement.nextElementSibling;
    if (!error || !error.classList.contains('error-msg')) {
        error = document.createElement('div');
        error.className = 'error-msg';
        error.style.color = '#d32f2f';
        error.style.fontSize = '0.85rem';
        error.style.marginTop = '4px';
        inputElement.parentNode.insertBefore(error, inputElement.nextSibling);
    }
    error.textContent = message;
    inputElement.style.borderColor = '#d32f2f';
}

// Helper: Clear error for an element
function clearError(inputElement) {
    let error = inputElement.nextElementSibling;
    if (error && error.classList.contains('error-msg')) {
        error.remove();
    }
    inputElement.style.borderColor = '#ccc';
}

// Validation for Add Agent form
function validateAddAgentForm() {
    let isValid = true;

    // ID: must be numeric and positive
    const idField = document.querySelector('input[name="id"]');
    const idValue = idField.value.trim();
    if (!idValue || isNaN(idValue) || parseInt(idValue) <= 0) {
        showError(idField, 'ID must be a positive number.');
        isValid = false;
    } else {
        clearError(idField);
    }

    // Name: not empty
    const nameField = document.querySelector('input[name="name"]');
    if (!nameField.value.trim()) {
        showError(nameField, 'Name is required.');
        isValid = false;
    } else {
        clearError(nameField);
    }

    // Age: numeric, between 1 and 120
    const ageField = document.querySelector('input[name="age"]');
    const ageValue = ageField.value.trim();
    if (!ageValue || isNaN(ageValue) || parseInt(ageValue) < 1 || parseInt(ageValue) > 120) {
        showError(ageField, 'Age must be a number between 1 and 120.');
        isValid = false;
    } else {
        clearError(ageField);
    }

    // Date of Birth: not empty and not in the future
    const dobField = document.querySelector('input[name="dob"]');
    const dobValue = dobField.value;
    if (!dobValue) {
        showError(dobField, 'Date of Birth is required.');
        isValid = false;
    } else {
        const selectedDate = new Date(dobValue);
        const today = new Date();
        today.setHours(0, 0, 0, 0);
        if (selectedDate > today) {
            showError(dobField, 'Date of Birth cannot be in the future.');
            isValid = false;
        } else {
            clearError(dobField);
        }
    }

    return isValid;
}

// Validation & confirmation for Edit Agent form (only ID & Age)
function validateEditForm() {
    const idField = document.querySelector('input[name="id"]');
    const idValue = idField.value.trim();
    if (!idValue || isNaN(idValue) || parseInt(idValue) <= 0) {
        showError(idField, 'Valid numeric ID is required.');
        return false;
    }
    clearError(idField);

    const ageField = document.querySelector('input[name="age"]');
    const ageValue = ageField.value.trim();
    if (ageValue && (isNaN(ageValue) || parseInt(ageValue) < 1 || parseInt(ageValue) > 120)) {
        showError(ageField, 'Age must be a number between 1 and 120.');
        return false;
    }
    clearError(ageField);

    return confirm('Are you sure you want to edit this agent?');
}

// Confirmation for Remove Agent
function confirmRemove() {
    const idField = document.querySelector('input[name="id"]');
    const idValue = idField.value.trim();
    if (!idValue || isNaN(idValue) || parseInt(idValue) <= 0) {
        showError(idField, 'Valid numeric ID is required.');
        return false;
    }
    clearError(idField);
    return confirm(`Remove agent with ID ${idValue}? This action cannot be undone.`);
}

// Validation for Search form
function validateSearch() {
    const idField = document.querySelector('input[name="id"]');
    const idValue = idField.value.trim();
    if (!idValue || isNaN(idValue) || parseInt(idValue) <= 0) {
        showError(idField, 'Please enter a valid numeric ID to search.');
        return false;
    }
    clearError(idField);
    return true;
}

// Optional: Display a welcome message in console
console.log('Agent Management System loaded – external JS active.');