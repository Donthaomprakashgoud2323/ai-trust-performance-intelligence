let
    // Public repository CSV source. Refresh downloads the latest committed dataset.
    CsvUrl = "https://raw.githubusercontent.com/Donthaomprakashgoud2323/ai-trust-performance-intelligence/main/data/AI_Interactions_500_Simulated.csv",
    Source = Csv.Document(
        Web.Contents(CsvUrl),
        [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    TypedColumns = Table.TransformColumnTypes(
        PromotedHeaders,
        {
            {"interaction_id", type text},
            {"date", type date},
            {"product", type text},
            {"model", type text},
            {"use_case", type text},
            {"prompt_category", type text},
            {"response_time_sec", type number},
            {"accuracy_score", Int64.Type},
            {"hallucination_flag", Int64.Type},
            {"helpful_flag", Int64.Type},
            {"user_rating", Int64.Type},
            {"feedback_sentiment", type text},
            {"prompt_tokens", Int64.Type},
            {"response_tokens", Int64.Type}
        },
        "en-US"
    ),
    ValidatedColumns = Table.SelectColumns(
        TypedColumns,
        {
            "interaction_id", "date", "product", "model", "use_case",
            "prompt_category", "response_time_sec", "accuracy_score",
            "hallucination_flag", "helpful_flag", "user_rating",
            "feedback_sentiment", "prompt_tokens", "response_tokens"
        }
    )
in
    ValidatedColumns
