let
    // Update this path to the location of the CSV file on your computer.
    CsvFilePath = "C:\\YOUR_PROJECT_FOLDER\\data\\AI_Interactions_500_Simulated.csv",

    Source = Csv.Document(
        File.Contents(CsvFilePath),
        [
            Delimiter = ",",
            Encoding = 65001,
            QuoteStyle = QuoteStyle.Csv
        ]
    ),

    PromotedHeaders = Table.PromoteHeaders(
        Source,
        [PromoteAllScalars = true]
    ),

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
    )
in
    TypedColumns
