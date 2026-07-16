## Description of the data found in `review_data.csv`


Each row is a single study as extracted from OpenAlex. All logical column are encoded as 0/1.

- Fields directly taken from OpenAlex export (refer to their documentation for precise meaning)
  - `authorships.author.display_name` (character)
  - `display_name` (character)
  - `id` (character)
  - `abstract` (character)
  - `cited_by_count` (integer)
  - `doi` (character)
  - `primary_location.source.display_name` (character)
  - `primary_location.source.id` (character)
  - `primary_location.source.issn_l` (character)
  - `type` (character)
- `is_research` - does the entry represent a full research output? Abstracts, peer review and code without accompanying discussion is excluded. (logical)
-  `access_fulltext` - were we able to access the full text of the research (logical)
- `duplicate` - is the result a duplicat of a different row (logical)
- `perform_multiverse` - does the study describe a new multiverse analysis on real data performed for that study? Simulation studies do not count. If the results of a single analysis is not inference, but rather a metric with clear worse/better values, we do not count this as a multiverse. If 0, no further column should be filled. If multiple multiverses, report the first one (by occcurence)
  (logical)
- `classification_note` - note for reasons for classifying the output as research/performing multiverse (character)
- `multiverse_inferential` - inferential or persuasive use of multiverse (logical)
- `multiverse_reflective` -  reflective use of multivers (logical). Study is considered reflective if either:
   a) the multiverse targets a specific claim made by someone else, where one of the universes corresponds to a previously reported analysis
   b) if the study first performs a single analysis and then performs multiverse as sensitivity analysis
   c) if the study makes no claims about inferences one should make about the substantial scientific question and instead focuses on discussing variability across the universes
- `multiverse_size` - number of universes included (integer)
- `all_results_identical` - do authors claim that all the universes provide qualitatively identical results. We do not evaluate if those claim are correct. (logical)
- `results_differences_explained` - authors do not claim the results are qualitatively identical AND authors discuss which choices in the multiverse are the most responsible for qualitative differences. We do not evaluate if those claim are correct. (logical)
- `any_analysis_evaluation` - any attempt at evaluating which universes are better fit to the data than others (logical)
- `interpretation_frequency` - frequency (probabilistic) interpretation of the multiverse. Averages or other summaries that take frequency into account imply frequency interpretation (notably min/max does not imply frequency interpretation but rather a possibilistic one) (logical)
- `interpretation_possibilistic` - possibilistic interpretation. Both frequency and possibilistic interpretation may coexist. (logical)
- `results_traceable_to_universes` - Can a reader track which specific universe specifications produced which specific results for at least one outcome? Reporting a specification curve resolves yes as any other method that lets user do this (e.g. a Shiny app), no matter how (in)convenient. (logical)
- `visualisation_untraceable` - at least one visualization/table where results are not traceable to individual universes (logical)
- `visualisation_untraceable_qualitative_differences` - at least one visualisation/table where results are not traceable to universes AND we see qualitative differences in results between universes that are indistinguishible in the visualisation. (logical) Qualitative differences include: 
   - Some CIs reject 0, others do not
   - Some CIs fully negative others fully positive
   - Bayes factors in the oposite direction
   - Anything else that affects the main conclusion drawn from the analysis"
