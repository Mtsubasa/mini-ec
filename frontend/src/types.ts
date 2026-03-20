export type Product = {
    id: string;
    name: string;
    description: string;
    priceYen: number;
    imageUrl: string;
    inStock: boolean;
  };
  
  export type ProductsResponse = {
    items: Product[];
    total: number;
  };
  
  export type CartItem = {
    itemId: string;
    productId: string;
    name: string;
    priceYen: number;
    qty: number;
    subtotalYen: number;
  };
  
  export type Cart = {
    cartId: string;
    items: CartItem[];
    totalYen: number;
  };
  
  export type ApiError = {
    error: {
      code: string;
      message: string;
      details?: Record<string, unknown>;
    };
  };
  
  export type CreateOrderRequest = {
    customer: { name: string; email: string };
    shipping: { address1: string; city: string; postalCode: string };
  };
  
  export type CreateOrderResponse = {
    orderId: string;
    totalYen: number;
    createdAt: string;
  };