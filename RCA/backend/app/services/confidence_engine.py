from app.models.schemas import ConfidenceBreakdown


class ConfidenceEngine:
    def compute(
        self,
        similarity: float,
        coverage: float,
        agent_consensus: float,
        feedback_impact: float,
    ) -> tuple[float, ConfidenceBreakdown]:
        bounded = {
            "similarity": max(0.0, min(1.0, similarity)),
            "coverage": max(0.0, min(1.0, coverage)),
            "agent_consensus": max(0.0, min(1.0, agent_consensus)),
            "feedback_impact": max(0.0, min(1.0, feedback_impact)),
        }
        confidence = (
            0.4 * bounded["similarity"]
            + 0.3 * bounded["coverage"]
            + 0.2 * bounded["agent_consensus"]
            + 0.1 * bounded["feedback_impact"]
        )
        return (
            confidence,
            ConfidenceBreakdown(
                similarity=bounded["similarity"],
                coverage=bounded["coverage"],
                agent_consensus=bounded["agent_consensus"],
                feedback_impact=bounded["feedback_impact"],
            ),
        )
