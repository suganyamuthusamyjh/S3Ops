type IncidentSearchProps = {
  incidentId: string;
  onIncidentIdChange: (value: string) => void;
  onSearch: () => void;
  loading: boolean;
};

export default function IncidentSearch(props: IncidentSearchProps) {
  const { incidentId, onIncidentIdChange, onSearch, loading } = props;

  return (
    <div>
      <h2>Find Incident</h2>
      <div className="search-row">
        <input
          type="text"
          placeholder="Enter incident number e.g. INC00001"
          value={incidentId}
          onChange={(event) => onIncidentIdChange(event.target.value)}
        />
        <button className="primary" onClick={onSearch} disabled={loading}>
          {loading ? "Loading..." : "Fetch"}
        </button>
      </div>
    </div>
  );
}
