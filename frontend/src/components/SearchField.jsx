export default function SearchField({
  value,
  onChange,
  placeholder = "Søg efter album eller kunstner...",
}) {
  return (
    <input
      type="search"
      value={value}
      onChange={(e) => onChange(e.target.value)}
      placeholder={placeholder}
      aria-label="Søg"
      className="w-full max-w-[480px] rounded-sm border border-inkblack-300 bg-transparent px-3.5 py-2.5 text-sm text-(color:--color-text-primary) outline-none placeholder:text-(color:--color-text-muted) focus:border-(color:--color-text-link) focus:ring-1 focus:ring-(color:--color-text-link)"
    />
  );
}