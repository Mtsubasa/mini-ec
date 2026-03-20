import { useEffect, useState } from "react";
import { api } from "../api";
import type { ApiError, Cart } from "../types";

function yen(n: number) {
  return new Intl.NumberFormat("ja-JP").format(n);
}

export default function CartPage() {
  const [cart, setCart] = useState<Cart | null>(null);
  const [err, setErr] = useState<string>("");
  const [loading, setLoading] = useState(false);

  async function load() {
    setLoading(true);
    setErr("");
    try {
      const res = await api.cartGet();
      setCart(res);
    } catch (e) {
      const ae = e as ApiError;
      setErr(ae?.error?.message ?? "Failed to load cart");
      setCart(null);
    } finally {
      setLoading(false);
    }
  }

  async function updateQty(itemId: string, qty: number) {
    setErr("");
    try {
      await api.cartUpdateQty(itemId, qty);
      await load();
    } catch (e) {
      const ae = e as ApiError;
      setErr(ae?.error?.message ?? "Failed to update qty");
    }
  }

  async function removeItem(itemId: string) {
    setErr("");
    try {
      await api.cartDeleteItem(itemId);
      await load();
    } catch (e) {
      const ae = e as ApiError;
      setErr(ae?.error?.message ?? "Failed to delete item");
    }
  }

  async function clear() {
    setErr("");
    try {
      await api.cartClear();
      await load();
    } catch (e) {
      const ae = e as ApiError;
      setErr(ae?.error?.message ?? "Failed to clear cart");
    }
  }

  useEffect(() => {
    load();
  }, []);

  return (
    <div>
      <h3>Cart</h3>

      <div style={{ display: "flex", gap: 8, marginBottom: 12 }}>
        <button onClick={load} disabled={loading} style={{ padding: "8px 12px" }}>
          {loading ? "Loading..." : "Refresh"}
        </button>
        <button onClick={clear} disabled={!cart || cart.items.length === 0} style={{ padding: "8px 12px" }}>
          Clear cart
        </button>
      </div>

      {err && (
        <div style={{ background: "#ffecec", padding: 10, borderRadius: 8, marginBottom: 12 }}>
          <b>Error:</b> {err}
        </div>
      )}

      {!cart ? (
        <div style={{ opacity: 0.7 }}>No cart data.</div>
      ) : cart.items.length === 0 ? (
        <div style={{ opacity: 0.7 }}>Cart is empty.</div>
      ) : (
        <div style={{ display: "grid", gap: 10 }}>
          {cart.items.map((it) => (
            <div key={it.itemId} style={{ border: "1px solid #ddd", borderRadius: 12, padding: 12 }}>
              <div style={{ display: "flex", justifyContent: "space-between", gap: 12 }}>
                <div>
                  <div style={{ fontWeight: 700 }}>{it.name}</div>
                  <div style={{ fontSize: 12, opacity: 0.7 }}>productId: {it.productId}</div>
                  <div style={{ marginTop: 6 }}>
                    ¥{yen(it.priceYen)} × {it.qty} = <b>¥{yen(it.subtotalYen)}</b>
                  </div>
                </div>

                <div style={{ display: "flex", gap: 8, alignItems: "center" }}>
                  <input
                    type="number"
                    min={1}
                    max={99}
                    value={it.qty}
                    onChange={(e) => updateQty(it.itemId, Number(e.target.value))}
                    style={{ width: 70, padding: 6 }}
                  />
                  <button onClick={() => removeItem(it.itemId)} style={{ padding: "8px 10px" }}>
                    Remove
                  </button>
                </div>
              </div>
            </div>
          ))}

          <div style={{ textAlign: "right", fontSize: 18 }}>
            Total: <b>¥{yen(cart.totalYen)}</b>
          </div>
        </div>
      )}
    </div>
  );
}