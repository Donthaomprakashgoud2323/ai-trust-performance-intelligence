let
    Source = Csv.Document(File.Contents("AI_Interactions_500_Simulated.csv"),[Delimiter=",", Columns=14, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(PromotedHeaders,{{"date", type date},{"response_time_sec", type number},{"accuracy_score", Int64.Type},{"hallucination_flag", Int64.Type},{"helpful_flag", Int64.Type},{"user_rating", Int64.Type},{"prompt_tokens", Int64.Type},{"response_tokens", Int64.Type}})
in
    Typed
