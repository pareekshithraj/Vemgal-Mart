// VemgalMart API Service
class VemgalMartAPI {
    constructor() {
        this.baseURL = 'http://localhost:8080/api';
        this.token = localStorage.getItem('authToken');
    }

    // Set authentication token
    setToken(token) {
        this.token = token;
        localStorage.setItem('authToken', token);
    }

    // Get authentication headers
    getAuthHeaders() {
        const headers = {
            'Content-Type': 'application/json'
        };
        if (this.token) {
            headers['Authorization'] = `Bearer ${this.token}`;
        }
        return headers;
    }

    // Generic API call method
    async apiCall(endpoint, options = {}) {
        const url = `${this.baseURL}${endpoint}`;
        const config = {
            headers: this.getAuthHeaders(),
            ...options
        };

        try {
            const response = await fetch(url, config);
            
            if (!response.ok) {
                const errorData = await response.json().catch(() => ({ message: 'Network error' }));
                throw new Error(errorData.message || `HTTP ${response.status}`);
            }

            return await response.json();
        } catch (error) {
            console.error('API Error:', error);
            throw error;
        }
    }

    // Authentication APIs
    async login(email, password) {
        const response = await this.apiCall('/auth/login', {
            method: 'POST',
            body: JSON.stringify({ email, password })
        });
        
        if (response.token) {
            this.setToken(response.token);
        }
        
        return response;
    }

    async register(userData) {
        return await this.apiCall('/auth/register', {
            method: 'POST',
            body: JSON.stringify(userData)
        });
    }

    async getCurrentUser() {
        return await this.apiCall('/auth/me');
    }

    // Product APIs
    async getProducts(page = 0, size = 12, search = '', categoryId = null, sortBy = '', sortDir = '') {
        let endpoint = `/products?page=${page}&size=${size}`;
        
        if (search) endpoint += `&search=${encodeURIComponent(search)}`;
        if (categoryId) endpoint += `&categoryId=${categoryId}`;
        if (sortBy) endpoint += `&sortBy=${sortBy}`;
        if (sortDir) endpoint += `&sortDir=${sortDir}`;
        
        return await this.apiCall(endpoint);
    }

    async getProductById(id) {
        return await this.apiCall(`/products/${id}`);
    }

    async getProductsByCategory(categoryId) {
        return await this.apiCall(`/products/category/${categoryId}`);
    }

    async searchProducts(query, page = 0, size = 12) {
        return await this.apiCall(`/products/search?query=${encodeURIComponent(query)}&page=${page}&size=${size}`);
    }

    async getFeaturedProducts() {
        return await this.apiCall('/products/featured');
    }

    // Category APIs
    async getCategories() {
        return await this.apiCall('/categories');
    }

    async getCategoryById(id) {
        return await this.apiCall(`/categories/${id}`);
    }

    // Order APIs
    async getOrders(page = 0, size = 10) {
        return await this.apiCall(`/orders?page=${page}&size=${size}`);
    }

    async getOrdersByUser(userId) {
        return await this.apiCall(`/orders/user/${userId}`);
    }

    async getOrderById(id) {
        return await this.apiCall(`/orders/${id}`);
    }

    async createOrder(orderData) {
        return await this.apiCall('/orders', {
            method: 'POST',
            body: JSON.stringify(orderData)
        });
    }

    async updateOrderStatus(id, status) {
        return await this.apiCall(`/orders/${id}/status?status=${status}`, {
            method: 'PUT'
        });
    }

    async getOrdersByStatus(status) {
        return await this.apiCall(`/orders/status/${status}`);
    }

    // Cart Management (using localStorage for now)
    getCart() {
        const cart = localStorage.getItem('cart');
        return cart ? JSON.parse(cart) : [];
    }

    addToCart(product, quantity = 1) {
        const cart = this.getCart();
        const existingItem = cart.find(item => item.id === product.id);
        
        if (existingItem) {
            existingItem.quantity += quantity;
        } else {
            cart.push({
                id: product.id,
                name: product.name,
                price: product.price,
                image: product.imageUrl,
                quantity: quantity
            });
        }
        
        localStorage.setItem('cart', JSON.stringify(cart));
        return cart;
    }

    removeFromCart(productId) {
        const cart = this.getCart();
        const updatedCart = cart.filter(item => item.id !== productId);
        localStorage.setItem('cart', JSON.stringify(updatedCart));
        return updatedCart;
    }

    updateCartQuantity(productId, quantity) {
        const cart = this.getCart();
        const item = cart.find(item => item.id === productId);
        
        if (item) {
            if (quantity <= 0) {
                return this.removeFromCart(productId);
            } else {
                item.quantity = quantity;
            }
        }
        
        localStorage.setItem('cart', JSON.stringify(cart));
        return cart;
    }

    clearCart() {
        localStorage.removeItem('cart');
        return [];
    }

    getCartTotal() {
        const cart = this.getCart();
        return cart.reduce((total, item) => total + (item.price * item.quantity), 0);
    }

    getCartItemCount() {
        const cart = this.getCart();
        return cart.reduce((count, item) => count + item.quantity, 0);
    }

    // Wishlist Management (using localStorage for now)
    getWishlist() {
        const wishlist = localStorage.getItem('wishlist');
        return wishlist ? JSON.parse(wishlist) : [];
    }

    addToWishlist(product) {
        const wishlist = this.getWishlist();
        if (!wishlist.find(item => item.id === product.id)) {
            wishlist.push({
                id: product.id,
                name: product.name,
                price: product.price,
                image: product.imageUrl,
                addedAt: new Date().toISOString()
            });
            localStorage.setItem('wishlist', JSON.stringify(wishlist));
        }
        return wishlist;
    }

    removeFromWishlist(productId) {
        const wishlist = this.getWishlist();
        const updatedWishlist = wishlist.filter(item => item.id !== productId);
        localStorage.setItem('wishlist', JSON.stringify(updatedWishlist));
        return updatedWishlist;
    }

    isInWishlist(productId) {
        const wishlist = this.getWishlist();
        return wishlist.some(item => item.id === productId);
    }

    // Utility methods
    formatPrice(price) {
        return new Intl.NumberFormat('en-IN', {
            style: 'currency',
            currency: 'INR'
        }).format(price);
    }

    formatDate(dateString) {
        return new Date(dateString).toLocaleDateString('en-IN', {
            year: 'numeric',
            month: 'long',
            day: 'numeric'
        });
    }

    // Error handling
    handleError(error) {
        console.error('API Error:', error);
        
        if (error.message.includes('401')) {
            // Unauthorized - redirect to login
            localStorage.removeItem('authToken');
            window.location.href = 'login.html';
        } else if (error.message.includes('403')) {
            // Forbidden
            alert('You do not have permission to perform this action.');
        } else if (error.message.includes('404')) {
            // Not found
            alert('The requested resource was not found.');
        } else if (error.message.includes('500')) {
            // Server error
            alert('Server error. Please try again later.');
        } else {
            // Generic error
            alert(error.message || 'An unexpected error occurred.');
        }
    }
}

// Create global API instance
window.api = new VemgalMartAPI();

// Export for module usage
if (typeof module !== 'undefined' && module.exports) {
    module.exports = VemgalMartAPI;
}
