*******************************************************************************;
**************** 80-character banner for column width reference ***************;
* (set window width to banner width to calibrate line length to 80 characters *;
*******************************************************************************;

* environmental setup;

*
[Jenner bundle note] The original script pulls in the sibling data
preparation file via percent-include of a relative path -- since a bundle
here is one self-contained script, that file logic is inlined below verbatim
(with its own proc http fetch replaced by a 24-row synthetic sample, same as
the data-preparation bundle in this PR), then the analyses below run
unmodified.
;

*******************************************************************************;
**************** 80-character banner for column width reference ***************;
* (set window width to banner width to calibrate line length to 80 characters *;
*******************************************************************************;

*
[Dataset Name] IMDB 5000 Movie Dataset

[Experimental Unit] 5000+ movies from IMDB website

[Number of Observations] 5,043

[Number of Features] 29

[Data Source] https://www.kaggle.com/deepmatrix/imdb-5000-movie-dataset/downloads/imdb-5000-movie-dataset.zip

[Data Dictionary] https://www.kaggle.com/deepmatrix/imdb-5000-movie-dataset,
"genre" field generated from first genre in the "genres" field and added

[Unique ID Schema] The column "movie_imdb_link" is a primary key

[Jenner bundle note] The original script pulls movie_metadata_edit.xls over
HTTP with proc http + proc import (dbms=xls) into &dsn.=movie_data. That step
is replaced below by a small synthetic sample built inline with a DATA step,
matching the same 12-column analytic schema this script keeps. Every
downstream PROC FORMAT / PROC SORT / PROC MEANS / PROC FREQ step below is
unchanged from the original.
;


*environmental setup;

*create output format;

proc format;
	value $country_bins
	"USA"="USA"
	other="Not_USA"
	;
	value budget_bins
		low-6000000="Q1 budget"
		6000001-20000000="Q2 budget"
		20000001-45000000="Q3 budget"
		45000001-high="Q4 budget"
	;
	value gross_bins
		low-5333658="Q1 gross"
		5333659-25517500="Q2 gross"
		25517501-62318875="Q3 gross"
		62318876-high="Q4 gross"
	;
	value imdb_score_bins
		low-<5.8="Q1 imdb_score"
		5.8-<6.6="Q2 imdb_score"
		6.6-<7.2="Q3 imdb_score"
		7.2-high="Q4 imdb_score"
	;
	value grossfmt
		low - <5333658.00			= "Gross Q1"
		5333658.00 - <25517500.00	= "Gross Q2"
		25517500.00 - <62318875.00	= "Gross Q3"
		62318875.00 - high			= "Gross Q4"
	;
run;


* [Jenner bundle note] proc http fetch of movie_metadata_edit.xls replaced
with an inline synthetic sample of the same 12-column analytic schema;

data movie_analytic_file;
	retain
		movie_imdb_link
		movie_title
		country
		title_year
		duration
		genre
		budget
		gross
		imdb_score
		actor_1_name
		actor_2_name
		actor_3_name
	;
	infile datalines dlm='|';
	length movie_imdb_link $60 movie_title $60 country $20 genre $20
		actor_1_name $30 actor_2_name $30 actor_3_name $30;
	input movie_imdb_link $ movie_title $ country $ title_year duration genre $
		budget gross imdb_score actor_1_name $ actor_2_name $ actor_3_name $;
	datalines;
http://www.imdb.com/title/tt9000001/|Skyline Protocol|USA|2009|178|Action|237000000|760505847|7.9|Nora Fenwick|Tobias Ray|Marisol Cade
http://www.imdb.com/title/tt9000002/|Harbor of Kings|UK|2007|169|Adventure|300000000|309404152|7.1|Declan Ash|Priya Malhotra|Simon Blackwood
http://www.imdb.com/title/tt9000003/|The Quiet Static|USA|2015|148|Drama|12000000|20074175|6.8|Renata Voss|Marcus Lindqvist|Anya Petrov
http://www.imdb.com/title/tt9000004/|Iron Season|USA|2012|164|Action|250000000|448130642|8.5|Wade Cormier|Elin Solberg|Jonas Ferreira
http://www.imdb.com/title/tt9000005/|Little Orchard|USA|2010|95|Comedy|8000000|25517500|6.2|Bianca Nkemelu|Owen Whitfield|Sara Delgado
http://www.imdb.com/title/tt9000006/|Copper Hills|France|2012|132|Drama|4000000|3200000|6.6|Louis Trentin|Odile Fournier|Marc Rousseau
http://www.imdb.com/title/tt9000007/|Nightfall Rally|USA|2007|156|Action|258000000|336530303|6.2|Kellan Ford|James Osei|Kirsten Wray
http://www.imdb.com/title/tt9000008/|Paperwhite Garden|USA|2010|100|Family|3000000|4200000|7.8|Bradley Munn|Donna Achebe|Miles Castellan
http://www.imdb.com/title/tt9000009/|Ash and Ember|USA|2015|141|Action|250000000|458991599|7.5|Priya Chandrasekar|Robert Elkhorn|Scarlet Johanssen
http://www.imdb.com/title/tt9000010/|The Long Reprieve|UK|2009|153|Adventure|250000000|301956980|7.5|Alan Ridgeway|Daniela Cruz|Rupert Glenn
http://www.imdb.com/title/tt9000011/|Winterlight|Canada|2016|183|Action|250000000|330249062|6.9|Henrik Vall|Lauren Cobb|Alan Purview
http://www.imdb.com/title/tt9000012/|Meridian Falls|USA|2005|121|Comedy|2000000|9500000|5.5|Nina Osgood|Trevor Lam|Petra Simmons
http://www.imdb.com/title/tt9000013/|Bright Static|USA|2013|108|Comedy|25000000|62318876|6.0|Corey Blanchard|Yuki Amano|Delphine Roy
http://www.imdb.com/title/tt9000014/|The Salt Line|USA|2008|118|Drama|15000000|18500000|7.2|Marguerite Toussaint|Ivan Petrenko|Lola Marchetti
http://www.imdb.com/title/tt9000015/|Windward Bound|USA|2014|99|Family|5000000|45000000|4.9|Owen Castellano|Fiona Drake|Theo Ngata
http://www.imdb.com/title/tt9000016/|Hollow Meridian|USA|2011|145|Action|200000000|620000000|8.1|Dmitri Volkov|Aisha Rahman|Connor Blythe
http://www.imdb.com/title/tt9000017/|The Amber Hour|France|2006|110|Drama|6000000|5333658|5.8|Camille Duval|Rasheed Toure|Ingrid Solheim
http://www.imdb.com/title/tt9000018/|Quiet Harbor|USA|2016|102|Comedy|45000001|90000000|6.6|Bea Whitcombe|Nolan Ferris|Simone Achterberg
http://www.imdb.com/title/tt9000019/|Redshift Canyon|USA|2013|137|Adventure|90000000|150000000|7.3|Julian Okonkwo|Ester Vranken|Marcus Deleon
http://www.imdb.com/title/tt9000020/|The Last Cartographer|UK|2012|128|Drama|20000001|25000000|6.3|Piotr Kaminski|Nadia Farouk|Tomas Riedel
http://www.imdb.com/title/tt9000021/|Ferris and Fable|USA|2009|88|Family|3500000|4900000|7.0|Greta Lindholm|Isiah Cobbler|Marnie Vance
http://www.imdb.com/title/tt9000022/|The Static Hour|USA|2015|152|Action|62318876|205000000|6.9|Tariq Osman|Willa Fenmore|Beatriz Solano
http://www.imdb.com/title/tt9000023/|Coldwater Junction|USA|2007|119|Comedy|5000000|5100000|5.2|Hollis Prentice|Zara Okafor|Dean Vasquez
http://www.imdb.com/title/tt9000024/|The Orchard Line|USA|2011|133|Drama|30000000|25517501|7.6|Imogen Castellanos|Rafael Nunes|Petra Lindqvist
run;


*Data manipulation steps;

*
Use data step to store the reformatted "country" variable into a dataset;
data new_country_data;
	set movie_analytic_file;
	format country country_bins.;
run;

*
Use proc means to compute the five-number summary for both "budget" and
"gross" to bin those two variables based on quartiles;
proc means min q1 median q3 max data=movie_analytic_file noprint;
	var
		budget
		gross
	;
	output out=budget_gross_summary;
run;

*
Use proc means to obtain five-number summary of "imdb_score" to bin its
values, and then store the reformatted variables into a new analysis-ready
dataset by a data step;
proc means min q1 median q3 max data=movie_analytic_file noprint;
	var imdb_score;
	output out=imdb_score_summary;
run;
data new_imdb_score_data;
	set movie_analytic_file;
		keep movie_imdb_link movie_title imdb_score gross;
		format imdb_score imdb_score_bins.;
run;
*All data manipulation steps above will be used as part of data analysis by LW;


*
Use PROC MEANS to compute the mean, median, standrard deviation, min, and max
by genre and output the results to a summary dataset and use PROC SORT
to extract and sort just the means from the summary. Also use PROC SORT
to sort the original data by gross.
This will be used as part of data analysis by ME.
;
proc means data=Movie_analytic_file maxdec = 2 mean median std min max noprint;
	var gross;
	class genre;
	output out=gross_sumstat;
run;
proc sort data=gross_sumstat(where=(_STAT_="MEAN")) out=gross_mean_sorted;
    by descending gross;
run;
proc sort data=Movie_analytic_file out=sorted_by_gross;
	by descending gross;
run;

*
Use PROC MEANS to compute q1, median, and q3. The numbers are then used
to hard code the format statements. Then use PROC FREQ to get a two-way
table of counts by actor and gross (which has been binned into quartiles)
and output to a file. Use PROC SORT to sort by count descending only rows
where the gross was in the 4th quartile.
This will be used as part of data analysis by ME.
;
proc means data=Movie_analytic_file q1 median q3 noprint;
	var gross;
	output out=gross_summary;
run;
proc freq data=Movie_analytic_file order=freq noprint;
	tables actor_1_name * gross / nopercent norow nocol out=grossQ_by_actor;
	format gross grossfmt.;
run;
proc sort data=grossQ_by_actor(where=(gross>=62318875)) out=grossQ_by_actor_sorted;
    by descending count;
run;


title1
'Research Question: Do some genres do better than others in theaters (i.e. have the highest gross)?';

title2
'Rationale: Action movies are thought to be the highest grossing movies. Does the data support this?';

footnote1
'The genre "family" has the highest average gross but it should be noted that the genre only contains 3 movies and the standard deviation is very high.';

footnote2
'The "action" genre is actually fourth in average gross.';

*
Methodology: Use PROC MEANS with CLASS genre

Limitations: This is a fairly small dataset. The "family" genre only
has 3 movies with values for the gross. Additionally, films can be classified
as having more than on genre. This analysis only looks at the first one listed.

Possible Follow-up Steps: Limit the output of PROC MEANS to genres where
n > 5.
;

proc print noobs data=gross_mean_sorted(obs=4);
    var genre gross;
	format gross dollar12.0;
	label gross="mean gross";
run;
title;
footnote;

title1
'Movies titles from the top 4 genres order by gross';
footnote1
'The top ten highest grossing films are all action films';


proc print data=sorted_by_gross(obs=20);
	var genre movie_title gross;
	format gross dollar12.0;
	where genre in ("Family", "Adventure", "Animation", "Action");
run;
title;
footnote;


title1
'Research Question: Are there actors whose movies consistently do well?';

title2
'Rationale: Hollywood tends to reuse actors who are considered "hot" at the moment. Does this payoff?';

footnote1
'The report displays the number of movies by actor where the gross was in the top 25 percent';

footnote2
'The names on the top ten list are not surprising. There may be some basis for thinking that getting certain actors will result in a box office hit.';

*
Methodology:
1) Use PROC MEAN on the gross variable to find the quartiles
2) Use PROC FREQ to count gross quartiles by actor

Limitations: The same actor can also be in the actor_2_name or actor_3_name field.
This analysis does not take that information into consideration.

Possible Follow-up Steps: Do the same analysis for actor_2_name and actor_3_name
then merge the results. It was also be interesting to see the percentage of the
actors films that were in the fourth quartile.
;

proc print noobs data=grossQ_by_actor_sorted(obs=10) label;
	var actor_1_name gross count;
	label actor_1_name='Actor 1'
		gross='Gross'
		count='Count';
run;
title;
footnote;


title1
'Research Question: Are movies getting more expensive to make (i.e. Budget over time)?';

title2
'Rationale: To help movie studios budget future movies.';
footnote1
'Also see chart "Average Budget by Year"';

*
Methodology: Use PROC MEANS to get the mean with VAR budget CLASS title_year.
Then chart the results.

Limitations: The budget data is not adjusted for inflation.

Possible Follow-up Steps: The budget should be adjusted for inflation.
;
proc means data=Movie_analytic_file maxdec = 2;
	var budget;
	class title_year;
	output out=budget_sumstat
		mean=AvgBudget;
run;

title "Average Budget by Year";
footnote1
'The budget seems to be increasing exponentially over time.';

proc gplot data=budget_sumstat;
   plot AvgBudget*title_year;
run;
quit;
title;
footnote;
