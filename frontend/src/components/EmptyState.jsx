export default function EmptyState({ title, text }) {
  return (
    <div className="flex w-full flex-col items-center gap-3 rounded-md border border-dashed border-(color:--color-border-default) px-10 py-18 text-center">
      <div className="size-16 rounded-full bg-(--color-bg-placeholder)" />
      <h2 className="text-xl font-semibold text-(color:--color-text-primary)">{title}</h2>
      <p className="text-sm text-(color:--color-text-muted)">{text}</p>
    </div>
  );
}