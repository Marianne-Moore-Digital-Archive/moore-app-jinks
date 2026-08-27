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
        <pb-table-grid source="api/table/{$id}" resizable="resizable" limit="25" css-path="{$config:context-path}/resources/css/gridjs">
            {for $column in $table/tei:row[@role eq 'label']/tei:cell
            let $label := $column/string()
            return 
                <pb-table-column label="{$label}" property="{replace($label, '\s+', '_')}" sort=""></pb-table-column>
            }
        </pb-table-grid>
    };

declare function pmf:nav-page($page as element(), $direction as xs:string) {
    let $document := root($page)
    let $pb := $document/id($page/@xml:id)
    return
    switch($direction)
        case 'next' return $pb/following::tei:pb[1]/@xml:id
        case 'prev' return $pb/preceding::tei:pb[1]/@xml:id
        default return ()
    };
    
declare function pmf:navigation($doc as node(), $page as element()) {
    let $pb := $doc//tei:pb[@xml:id eq $page/@xml:id]
    let $next := $pb/following::tei:pb[1]/@xml:id 
    let $prev := $pb/preceding::tei:pb[1]/@xml:id
    return 
    <span role="group" class="light">
    {
        if ($prev) then
            <a href="?page={$prev}">
                    <svg xmlns="http://www.w3.org/2000/svg" class="ionicon" viewBox="0 0 512 512">
                        <path fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="48" d="M328 112L184 256l144 144"/>
                    </svg>
            </a>
        else 
            <svg xmlns="http://www.w3.org/2000/svg" class="ionicon" viewBox="0 0 512 512">
                        <path fill="none" stroke="lightgrey" stroke-linecap="round" stroke-linejoin="round" stroke-width="48" d="M328 112L184 256l144 144"/>
            </svg>
    }
    
    {
         if ($next) then
            <a href="?page={$next}">
                    <svg xmlns="http://www.w3.org/2000/svg" class="ionicon" viewBox="0 0 512 512">
                        <path fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="48" d="M184 112l144 144-144 144"/>
                    </svg>
            </a>
        else 
            <svg xmlns="http://www.w3.org/2000/svg" class="ionicon" viewBox="0 0 512 512">
                <path fill="none" stroke="lightgrey" stroke-linecap="round" stroke-linejoin="round" stroke-width="48" d="M184 112l144 144-144 144"/>
            </svg>
            }
 </span>
    };