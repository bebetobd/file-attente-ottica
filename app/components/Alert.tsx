export function ErrorAlert({ message, onClose }: { message: string; onClose?: () => void }) {
  return (
    <div className="bg-red-50 border border-red-200 rounded-lg p-4 flex items-start gap-3">
      <div className="text-red-600 text-xl mt-0.5">⚠️</div>
      <div className="flex-1">
        <p className="text-red-800 font-medium">Erreur</p>
        <p className="text-red-700 text-sm mt-1">{message}</p>
      </div>
      {onClose && (
        <button onClick={onClose} className="text-red-500 hover:text-red-700">
          ✕
        </button>
      )}
    </div>
  );
}

export function SuccessAlert({ message, onClose }: { message: string; onClose?: () => void }) {
  return (
    <div className="bg-green-50 border border-green-200 rounded-lg p-4 flex items-start gap-3">
      <div className="text-green-600 text-xl mt-0.5">✓</div>
      <div className="flex-1">
        <p className="text-green-800 font-medium">Succès</p>
        <p className="text-green-700 text-sm mt-1">{message}</p>
      </div>
      {onClose && (
        <button onClick={onClose} className="text-green-500 hover:text-green-700">
          ✕
        </button>
      )}
    </div>
  );
}
