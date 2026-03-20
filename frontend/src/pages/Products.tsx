import { useEffect, useMemo, useState } from "react";
import { api } from "../api";
import type { ApiError, Product } from "../types";

function yen(n: number) {
  return new Intl.NumberFormat("ja-JP").format(n);
}

export default function Products() {
  const [q, setQ] = useState("");
  const [items, setItems] = useState<Product[]>([]);
  const [loading, setLoading] = useState(false);
  const [err, setErr] = useState<string>("");

  const canSearch = useMemo(() => q.trim().length === 0 || q.trim().length >= 1, [q]);

  async function load() {
    setLoading(true);
    setErr("");
    try {
      const res = await api.products(q.trim() || undefined);
      setItems(res.items);
    } catch (e) {
      const ae = e as ApiError;
      setErr(ae?.error?.message ?? "Failed to load products");
      setItems([]);
    } finally {
      setLoading(false);
    }
  }

  async function addToCart(productId: string) {
    setErr("");
    try {
      await api.cartAdd(productId, 1);
      alert("Added to cart!");
    } catch (e) {
      const ae = e as ApiError;
      setErr(ae?.error?.message ?? "Failed to add to cart");
    }
  }

  useEffect(() => {
    load();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  return (
    <div>
      <h3>Products</h3>

      <div style={{ display: "flex", gap: 8, marginBottom: 12 }}>
        <input
          value={q}
          onChange={(e) => setQ(e.target.value)}
          placeholder="Search (q)"
          style={{ flex: 1, padding: 8 }}
        />
        <button onClick={load} disabled={loading || !canSearch} style={{ padding: "8px 12px" }}>
          {loading ? "Loading..." : "Search"}
        </button>
      </div>

      {err && (
        <div style={{ background: "#ffecec", padding: 10, borderRadius: 8, marginBottom: 12 }}>
          <b>Error:</b> {err}
        </div>
      )}

      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fill, minmax(240px, 1fr))", gap: 12 }}>
        {items.map((p) => (
          <div key={p.id} style={{ border: "1px solid #ddd", borderRadius: 12, padding: 12 }}>
            <div style={{ aspectRatio: "4 / 3", background: "#f6f6f6", borderRadius: 10, overflow: "hidden" }}>
              {p.imageUrl ? (
                <img src={p.imageUrl} alt={p.name} style={{ width: "100%", height: "100%", objectFit: "cover" }} />
              ) : (
                <div style={{ padding: 10, opacity: 0.6 }}>No image</div>
              )}
            </div>

            <div style={{ marginTop: 10 }}>
              <div style={{ fontWeight: 700 }}>{p.name}</div>
              <div style={{ fontSize: 12, opacity: 0.8, minHeight: 32 }}>{p.description}</div>
              <div style={{ marginTop: 6 }}>
                <b>¥{yen(p.priceYen)}</b>{" "}
                <span style={{ fontSize: 12, opacity: 0.7 }}>{p.inStock ? "In stock" : "Out of stock"}</span>
              </div>

              <button
                onClick={() => addToCart(p.id)}
                disabled={!p.inStock}
                style={{ marginTop: 10, width: "100%", padding: "8px 12px", borderRadius: 10 }}
              >
                Add to cart
              </button>
            </div>
          </div>
        ))}
      </div>

      {!loading && items.length === 0 && <div style={{ opacity: 0.7, marginTop: 12 }}>No products.</div>}
    </div>
  );
}