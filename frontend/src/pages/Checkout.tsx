import { useState } from "react";
import { api } from "../api";
import type { ApiError, CreateOrderRequest } from "../types";

export default function Checkout() {
  const [name, setName] = useState("Taro Yamada");
  const [email, setEmail] = useState("taro@example.com");
  const [address1, setAddress1] = useState("1-2-3");
  const [city, setCity] = useState("Fukuoka");
  const [postalCode, setPostalCode] = useState("812-0000");
  const [result, setResult] = useState<string>("");
  const [err, setErr] = useState<string>("");
  const [loading, setLoading] = useState(false);

  async function submit() {
    setLoading(true);
    setErr("");
    setResult("");

    const body: CreateOrderRequest = {
      customer: { name, email },
      shipping: { address1, city, postalCode },
    };

    try {
      const res = await api.createOrder(body);
      setResult(`Order created! orderId=${res.orderId}, totalYen=${res.totalYen}, createdAt=${res.createdAt}`);
    } catch (e) {
      const ae = e as ApiError;
      setErr(ae?.error?.message ?? "Failed to create order");
    } finally {
      setLoading(false);
    }
  }

  return (
    <div>
      <h3>Checkout</h3>

      {err && (
        <div style={{ background: "#ffecec", padding: 10, borderRadius: 8, marginBottom: 12 }}>
          <b>Error:</b> {err}
        </div>
      )}
      {result && (
        <div style={{ background: "#eaffea", padding: 10, borderRadius: 8, marginBottom: 12 }}>
          <b>OK:</b> {result}
        </div>
      )}

      <div style={{ display: "grid", gap: 10, maxWidth: 520 }}>
        <label>
          Name
          <input value={name} onChange={(e) => setName(e.target.value)} style={{ width: "100%", padding: 8 }} />
        </label>

        <label>
          Email
          <input value={email} onChange={(e) => setEmail(e.target.value)} style={{ width: "100%", padding: 8 }} />
        </label>

        <label>
          Address1
          <input value={address1} onChange={(e) => setAddress1(e.target.value)} style={{ width: "100%", padding: 8 }} />
        </label>

        <label>
          City
          <input value={city} onChange={(e) => setCity(e.target.value)} style={{ width: "100%", padding: 8 }} />
        </label>

        <label>
          Postal Code
          <input
            value={postalCode}
            onChange={(e) => setPostalCode(e.target.value)}
            style={{ width: "100%", padding: 8 }}
          />
        </label>

        <button onClick={submit} disabled={loading} style={{ padding: "10px 12px", borderRadius: 10 }}>
          {loading ? "Submitting..." : "Create order"}
        </button>
      </div>
    </div>
  );
}