#import "@local/zhaw-cheatsheets:0.1.0": cheatsheet

// 4 Seiten zugelassen
#show: cheatsheet.with(title: "Datenbanken")
#set raw(syntaxes: "ednf.sublime-syntax")

#include "content/relationalAlgebra.typ"
#include "content/entityRelationship.typ"
#include "content/normalization.typ"
#include "content/sqlDdlDml.typ"
#include "content/sqlQueries.typ"
#include "content/sqlAggregation.typ"
#include "content/sqlSubqueries.typ"
#include "content/sqlOuterJoins.typ"
#include "content/sqlNull.typ"
