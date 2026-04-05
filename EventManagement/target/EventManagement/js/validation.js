/**
 * Client-side validation for forms in the Event Management application
 */
document.addEventListener('DOMContentLoaded', function() {
    // Get all forms that need validation
    const forms = document.querySelectorAll('form[novalidate]');
    
    // Add validation to each form
    forms.forEach(form => {
        // Add submit event handler
        form.addEventListener('submit', validateForm);
        
        // Add blur event handlers to form fields for real-time validation
        const fields = form.querySelectorAll('input, select, textarea');
        fields.forEach(field => {
            field.addEventListener('blur', function() {
                validateField(this);
            });
            
            // Special case for date fields to validate when changed
            if (field.type === 'date' || field.type === 'datetime-local') {
                field.addEventListener('change', function() {
                    validateField(this);
                });
            }
        });
    });
    
    /**
     * Validates the entire form on submit
     */
    function validateForm(event) {
        const form = event.target;
        let isValid = true;
        
        // Validate all fields
        const fields = form.querySelectorAll('input, select, textarea');
        fields.forEach(field => {
            if (!validateField(field)) {
                isValid = false;
            }
        });
        
        // If form is not valid, prevent submission
        if (!isValid) {
            event.preventDefault();
            event.stopPropagation();
            
            // Scroll to the first invalid field
            const firstInvalidField = form.querySelector('.is-invalid');
            if (firstInvalidField) {
                firstInvalidField.focus();
                firstInvalidField.scrollIntoView({
                    behavior: 'smooth',
                    block: 'center'
                });
            }
        }
    }
    
    /**
     * Validates a single form field
     * @param {HTMLElement} field - The field to validate
     * @returns {boolean} - Whether the field is valid
     */
    function validateField(field) {
        // Skip hidden fields or fields with readonly attribute
        if (field.type === 'hidden' || field.readOnly) {
            return true;
        }
        
        let isValid = true;
        let errorMessage = '';
        
        // Clear existing validation state
        field.classList.remove('is-invalid');
        field.classList.remove('is-valid');
        
        // Remove any existing feedback elements
        const existingFeedback = field.parentNode.querySelector('.invalid-feedback');
        if (existingFeedback) {
            existingFeedback.remove();
        }
        
        // Required field validation
        if (field.hasAttribute('required') && !field.value.trim()) {
            isValid = false;
            errorMessage = 'This field is required.';
        } 
        // Additional validations based on field type or name
        else if (field.value.trim()) {
            switch (field.type) {
                case 'email':
                    if (!isValidEmail(field.value)) {
                        isValid = false;
                        errorMessage = 'Please enter a valid email address.';
                    }
                    break;
                    
                case 'number':
                    const min = field.hasAttribute('min') ? parseFloat(field.getAttribute('min')) : null;
                    const max = field.hasAttribute('max') ? parseFloat(field.getAttribute('max')) : null;
                    const value = parseFloat(field.value);
                    
                    if (isNaN(value)) {
                        isValid = false;
                        errorMessage = 'Please enter a valid number.';
                    } else if (min !== null && value < min) {
                        isValid = false;
                        errorMessage = 'Value must be at least ' + min + '.';
                    } else if (max !== null && value > max) {
                        isValid = false;
                        errorMessage = 'Value must be at most ' + max + '.';
                    }
                    break;
                    
                case 'date':
                case 'datetime-local':
                    if (field.name === 'eventDate' && new Date(field.value) < new Date()) {
                        isValid = false;
                        errorMessage = 'Event date must be in the future.';
                    }
                    break;
            }
            
            // Custom field validations
            if (field.name === 'eventName' && field.value.length < 3) {
                isValid = false;
                errorMessage = 'Event name must be at least 3 characters long.';
            } else if (field.name === 'location' && field.value.length < 3) {
                isValid = false;
                errorMessage = 'Location must be at least 3 characters long.';
            } else if (field.name === 'userName' && field.value.length < 2) {
                isValid = false;
                errorMessage = 'Name must be at least 2 characters long.';
            }
        }
        
        // Add validation state classes and feedback
        if (!isValid) {
            field.classList.add('is-invalid');
            
            // Add feedback message if not already present from server-side validation
            if (!field.parentNode.querySelector('.invalid-feedback')) {
                const feedback = document.createElement('div');
                feedback.className = 'invalid-feedback';
                feedback.textContent = errorMessage;
                field.parentNode.appendChild(feedback);
            }
        } else if (field.value.trim()) {
            field.classList.add('is-valid');
        }
        
        return isValid;
    }
    
    /**
     * Validates an email address
     * @param {string} email - The email to validate
     * @returns {boolean} - Whether the email is valid
     */
    function isValidEmail(email) {
        const emailRegex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
        return emailRegex.test(email);
    }
});
