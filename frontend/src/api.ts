import type {
    ProductsResponse,
    Cart,
    ApiError,
    CreateOrderRequest,
    CreateOrderResponse,
  } from "./types";
  
  const API_BASE = import.meta.env.VITE_API_BASE ?? "http://localhost:8080";
  
  async function request<T>(path: string, init?: RequestInit): Promise<T> {
    const res = await fetch(`${API_BASE}${path}`, {
      ...init,
      headers: {
        "Content-Type": "application/json",
        ...(init?.headers ?? {}),
      },
    });
  
    const text = await res.text();
    const data = text ? JSON.parse(text) : null;
  
    if (!res.ok) {
      const err = (data ?? { error: { code: "UNKNOWN", message: "unknown error" } }) as ApiError;
      throw err;
    }
  
    return data as T;
  }
  
  export const api = {
    products: (q?: string) =>
      request<ProductsResponse>(`/products${q ? `?q=${encodeURIComponent(q)}` : ""}`),
  
    cartGet: () => request<Cart>(`/cart`),
  
    cartAdd: (productId: string, qty: number) =>
      request<{ itemId: string }>(`/cart/items`, {
        method: "POST",
        body: JSON.stringify({ productId, qty }),
      }),
  
    cartUpdateQty: (itemId: string, qty: number) =>
      request<{ ok: true }>(`/cart/items/${encodeURIComponent(itemId)}`, {
        method: "PATCH",
        body: JSON.stringify({ qty }),
      }),
  
    cartDeleteItem: (itemId: string) =>
      request<{ ok: true }>(`/cart/items/${encodeURIComponent(itemId)}`, { method: "DELETE" }),
  
    cartClear: () => request<{ ok: true }>(`/cart`, { method: "DELETE" }),
  
    createOrder: (body: CreateOrderRequest) =>
      request<CreateOrderResponse>(`/orders`, { method: "POST", body: JSON.stringify(body) }),
  };