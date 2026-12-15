import { useEffect, useState } from "react";
import { useNavigate } from "react-router";
import Button from "./Button";
import { createLoan } from "../api/loanApi";
import { dateInDays, formatDate, FORMAT_LABELS } from "../utils/format";

const LOAN_DAYS = 30;

// "Lån pladen?" – asks for confirmation, then shows either an error or a success state
export default function ConfirmLoanModal({ album, copy, borrowerId, onClose, onLoaned }) {
  const navigate = useNavigate();
  const [status, setStatus] = useState("confirm"); // "confirm" | "sending" | "error" | "success"
  const [errorMessage, setErrorMessage] = useState("");
  const [loan, setLoan] = useState(null);

  // Close the modal with the Escape key
  useEffect(() => {
    function handleKey(event) {
      if (event.key === "Escape") onClose();
    }
    window.addEventListener("keydown", handleKey);
    return () => window.removeEventListener("keydown", handleKey);
  }, [onClose]);

  async function handleConfirm() {
    setStatus("sending");
    try {
      const newLoan = await createLoan({ borrowerId, albumCopyId: copy.id });
      setLoan(newLoan);
      setStatus("success");
      onLoaned(newLoan);
    } catch (error) {
      setErrorMessage(error.message);
      setStatus("error");
    }
  }

  return (
    <div
      role="dialog"
      aria-modal="true"
      aria-labelledby="loan-title"
      onClick={onClose}
      className="fixed inset-0 z-50 flex items-center justify-center bg-inkblack-950/40 p-(--space-lg)"
    >
      <div
        onClick={(event) => event.stopPropagation()}
        className="w-full max-w-[520px] rounded-md bg-(--color-bg-page) p-(--space-3xl)"
      >
        {status === "success" ? (
          <>
            <div aria-hidden="true" className="w-12 h-12 rounded-full border border-green-300 bg-(--color-bg-success)" />
            <h2 id="loan-title" className="mt-(--space-lg) text-xl font-semibold text-(--color-text-primary)">
              Pladen er lånt
            </h2>

            <div className="mt-(--space-xl) rounded-sm bg-(--color-bg-surface) p-(--space-lg) text-sm text-(--color-text-primary) flex flex-col gap-(--space-xs)">
              <p className="text-base font-medium">{album.title}</p>
              <p>Eksemplar: {FORMAT_LABELS[copy.format]}</p>
              <p>Afleveres: {formatDate(loan.due_date)}</p>
            </div>

            <p className="mt-(--space-lg) text-sm text-(--color-text-primary)">
              Du kan forlænge og aflevere lånet under Mine lån.
            </p>

            <div className="mt-(--space-2xl) flex justify-end gap-(--space-md)">
              <Button variant="outline" size="sm" onClick={onClose}>
                Luk
              </Button>
              <Button size="sm" onClick={() => navigate("/profile")}>
                Gå til Mine lån
              </Button>
            </div>
          </>
        ) : (
          <>
            <h2 id="loan-title" className="text-xl font-semibold text-(--color-text-primary)">
              Lån pladen?
            </h2>

            {status === "error" && (
              <p
                role="alert"
                className="mt-(--space-lg) rounded-sm border border-brown-200 bg-(--color-bg-danger) px-(--space-lg) py-(--space-sm) text-sm text-(--color-text-primary)"
              >
                Kan ikke lånes: {errorMessage}
              </p>
            )}

            <div className="mt-(--space-xl) rounded-sm bg-(--color-bg-surface) p-(--space-lg) text-sm text-(--color-text-primary) flex flex-col gap-(--space-xs)">
              <p className="text-base font-medium">{album.title}</p>
              <p>Kunstner: {album.artist}</p>
              <p>Eksemplar: {FORMAT_LABELS[copy.format]}</p>
              <p>Afleveres senest: {formatDate(dateInDays(LOAN_DAYS))} ({LOAN_DAYS} dage)</p>
            </div>

            <div className="mt-(--space-2xl) flex justify-end gap-(--space-md)">
              {status === "error" ? (
                <Button variant="outline" size="sm" onClick={onClose}>
                  Tilbage til pladen
                </Button>
              ) : (
                <>
                  <Button variant="outline" size="sm" onClick={onClose}>
                    Annuller
                  </Button>
                  <Button size="sm" onClick={handleConfirm} disabled={status === "sending"}>
                    {status === "sending" ? "Låner..." : "Bekræft lån"}
                  </Button>
                </>
              )}
            </div>
          </>
        )}
      </div>
    </div>
  );
}
