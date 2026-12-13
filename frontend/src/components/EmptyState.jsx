import { Link } from "react-router";

// Tom tilstand – stiplet boks med ikon, tekst og knap (fra Figma: "Profilside (ingen lån)")
export default function EmptyState({ title, text, linkTo, linkText }) {
  return (
    <div className="flex flex-col items-center text-center gap-(--space-sm) py-(--space-4xl) px-(--space-2xl) rounded-md border border-dashed border-inkblack-300">
      <div aria-hidden="true" className="w-16 h-16 mb-(--space-sm) rounded-full bg-(--color-bg-placeholder)" />
      <p className="text-xl font-semibold text-(--color-text-primary)">{title}</p>
      {text && <p className="text-sm text-(--color-text-muted)">{text}</p>}
      {linkTo && (
        <Link
          to={linkTo}
          className="mt-(--space-sm) px-(--space-lg) py-(--space-sm) rounded-sm text-sm font-medium bg-(--button-bg-primary) text-(--button-text-inverse) hover:bg-brown-700"
        >
          {linkText}
        </Link>
      )}
    </div>
  );
}