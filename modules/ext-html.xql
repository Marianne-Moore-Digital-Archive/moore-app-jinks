xquery version "3.1";

module namespace pmf="https://teipublisher.com/apps/marianne-moore/custom";
import module namespace config="http://www.tei-c.org/tei-simple/config" at "config.xqm";

declare namespace tei="http://www.tei-c.org/ns/1.0";

declare function pmf:display-genres($rend as xs:string, $text) {
    let $allGenres := ('verse', 'conv', 'prose', 'read')
    let $defaultGenre := $text/@rend
    let $lineGenres := tokenize($rend, '\s+')
    let $lineGenresCorrected := if ($lineGenres = $defaultGenre) then remove($lineGenres, index-of($lineGenres, $defaultGenre)) else $lineGenres
    for $genre in $allGenres 
        let $status := if ($genre = $lineGenresCorrected) then 'active' else 'disabled'
        return 
            <span class="{$genre} {$status}"/>
};

declare function pmf:replaces-spaces($text as text()) {
    replace($text, ' ', ' ')
    };

declare function pmf:breadcrumbs($pb as element()) {
    let $tokens := tokenize($pb/@facs, '_')
    let $title := replace($tokens[1], 'nb', 'Notebook ') || '.' || $tokens[2] || '.' || $tokens[3]
    let $pageNumber := pmf:page-number($pb)
    return $title || ', ' || $pageNumber
    };
    
declare function pmf:page-number($pb as element()) {
    let $tokens := tokenize($pb/@facs, '_')
    let $page := $tokens[4] => number() => format-number('0')
    let $side := substring($tokens[5], 1, 1)
    return 
        'p. ' || $page || $side
    };

declare function pmf:create-table($table as element()) {
    let $id := $table/@xml:id
    return
(:         css-path="{$config:context-path}/resources/css/gridjs":)
        <pb-table-grid source="api/table/{$id}" resizable="resizable">
            {for $column in $table/tei:row[@role eq 'label']/tei:cell
            let $label := $column/string()
            return 
                <pb-table-column label="{$label}" property="{replace($label, '\s+', '_')}" sort="sort"></pb-table-column>
            }
        </pb-table-grid>
    };