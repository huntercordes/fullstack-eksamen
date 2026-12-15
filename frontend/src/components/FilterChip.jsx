function CheckIcon() {
  return (
    <svg viewBox="0 0 24 24" width="18" height="18" fill="currentColor" aria-hidden="true">
      <path d="M9 16.17 4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" />
    </svg>
  );
}

export default function FilterChip({ label, selected = false, onClick }) {
  return (
    <button
      type="button"
      onClick={onClick}
      aria-pressed={selected}
      className={`inline-flex h-8 items-center gap-2 rounded-md border text-sm font-medium text-(color:--color-text-primary) transition ${
        selected
          ? "border-transparent bg-(--color-bg-secondary) pr-4 pl-2"
          : "border-(color:--color-border-default) bg-transparent px-4 hover:bg-(--color-bg-surface)"
      }`}
    >
      {selected && <CheckIcon />}
      {label}
    </button>
  );
}