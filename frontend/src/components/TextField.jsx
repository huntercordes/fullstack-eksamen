import { useId } from "react";

export default function TextField({ label, trailing, className = "", ...props }) {
  const id = useId();

  return (
    <div
      className={`flex h-14 w-full items-center rounded-lg bg-(--color-bg-surface) pl-4 focus-within:ring-2 focus-within:ring-(color:--color-text-link) ${className}`}
    >
      <div className="flex min-w-0 flex-1 flex-col justify-center py-1">
        <label htmlFor={id} className="text-xs leading-4 tracking-wide text-(color:--color-text-muted)">
          {label}
        </label>
        <input
          id={id}
          className="w-full bg-transparent text-base leading-6 text-(color:--color-text-primary) outline-none placeholder:text-(color:--color-text-muted)"
          {...props}
        />
      </div>
      {trailing}
    </div>
  );
}