import { useState } from "react";
import { useNavigate } from "react-router";
import TextField from "../components/TextField";
import Button from "../components/Button";

export default function LoginPage() {
  const navigate = useNavigate();
  const [username, setUsername] = useState("");

  function handleSubmit(event) {
    event.preventDefault();
    // TODO: slå brugeren op i backenden, når det endpoint findes
    navigate("/");
  }

  return (
    <main className="flex min-h-[70vh] items-center justify-center px-4 py-12">
      <form
        onSubmit={handleSubmit}
        className="flex w-full max-w-[509px] flex-col gap-9 rounded-xl bg-(--color-bg-placeholder) p-8 sm:p-15"
      >
        <h1 className="text-4xl font-bold text-(color:--color-text-primary)">Log ind</h1>

        <TextField
          label="Brugernavn"
          type="text"
          value={username}
          onChange={(e) => setUsername(e.target.value)}
          autoComplete="username"
          required
        />

        <div className="flex justify-end">
          <Button type="submit">Log ind</Button>
        </div>
      </form>
    </main>
  );
}