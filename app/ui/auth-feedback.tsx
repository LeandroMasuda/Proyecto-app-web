type AuthFeedbackProps = {
  error?: string;
  message?: string;
};

export function AuthFeedback({ error, message }: AuthFeedbackProps) {
  if (error) {
    return (
      <p
        className="rounded-xl border border-red-200 bg-red-50 px-4 py-3 text-sm text-red-800"
        role="alert"
      >
        {error}
      </p>
    );
  }

  if (message) {
    return (
      <p
        className="rounded-xl border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-900"
        role="status"
      >
        {message}
      </p>
    );
  }

  return null;
}
