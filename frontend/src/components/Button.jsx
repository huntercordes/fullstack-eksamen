const variants = {
  primary:
    "bg-(--button-bg-primary) text-(color:--button-text-inverse) border-(color:--button-border-strong) hover:opacity-90",
  secondary:
    "bg-(--color-bg-secondary) text-(color:--color-text-primary) border-transparent hover:opacity-90",
  danger:
    "bg-(--color-bg-danger) text-(color:--color-text-danger) border-transparent hover:opacity-90",
  outline:
    "bg-(--button-bg-page) text-(color:--color-text-primary) border-(color:--button-border-default) hover:bg-(--color-bg-surface)",
};

const sizes = {
  sm: "px-3 py-1.5 text-sm",
  md: "px-5 py-2.5 text-[15px]",
  lg: "px-6 py-3 text-base",
};

export default function Button({
  children,
  type = "button",
  variant = "primary",
  size = "md",
  className = "",
  ...props
}) {
  return (
    <button
      type={type}
      className={`inline-flex items-center justify-center rounded-sm border font-medium transition focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-(color:--color-text-link) disabled:cursor-not-allowed disabled:opacity-50 ${variants[variant]} ${sizes[size]} ${className}`}
      {...props}
    >
      {children}
    </button>
  );
}