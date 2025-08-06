xquery version "3.1";

(:~
 : This is the place to import your own XQuery modules for either:
 :
 : 1. custom API request handling functions
 : 2. custom templating functions to be called from one of the HTML templates
 :)
module namespace api="http://teipublisher.com/api/custom";

(: Add your own module imports here :)
import module namespace rutil="http://e-editiones.org/roaster/util";
import module namespace config="http://www.tei-c.org/tei-simple/config" at "config.xqm";

declare namespace tei="http://www.tei-c.org/ns/1.0";


(:~
 : Keep this. This function does the actual lookup in the imported modules.
 :)
declare function api:lookup($name as xs:string, $arity as xs:integer) {
    try {
        function-lookup(xs:QName($name), $arity)
    } catch * {
        ()
    }
};

declare function api:sections($request as map(*)) {
    <ul>{
        let $doc := config:get-document($request?parameters?id)
        let $category := $doc//tei:catDesc
        let $collection := collection($config:data-root || '/about')//tei:teiHeader[ft:query(., 'category:' || $category)]
        for $section in $collection
        order by $section//tei:catDesc/@n
        return 
            <li><a href="{util:document-name($section)}" style="text-decoration:none;color:inherit">{$section//tei:title[1]/string()}</a></li>
    }</ul>
};