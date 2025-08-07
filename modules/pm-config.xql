
xquery version "3.1";

module namespace pm-config="http://www.tei-c.org/tei-simple/pm-config";

import module namespace pm-about-web="http://www.tei-c.org/pm/models/about/web/module" at "../transform/about-web-module.xql";
import module namespace pm-moore-web="http://www.tei-c.org/pm/models/moore/web/module" at "../transform/moore-web-module.xql";
import module namespace pm-moore-print="http://www.tei-c.org/pm/models/moore/print/module" at "../transform/moore-print-module.xql";
import module namespace pm-moore-latex="http://www.tei-c.org/pm/models/moore/latex/module" at "../transform/moore-latex-module.xql";
import module namespace pm-moore-epub="http://www.tei-c.org/pm/models/moore/epub/module" at "../transform/moore-epub-module.xql";
import module namespace pm-moore-fo="http://www.tei-c.org/pm/models/moore/fo/module" at "../transform/moore-fo-module.xql";
import module namespace pm-teipublisher-web="http://www.tei-c.org/pm/models/teipublisher/web/module" at "../transform/teipublisher-web-module.xql";
import module namespace pm-teipublisher-print="http://www.tei-c.org/pm/models/teipublisher/print/module" at "../transform/teipublisher-print-module.xql";
import module namespace pm-teipublisher-latex="http://www.tei-c.org/pm/models/teipublisher/latex/module" at "../transform/teipublisher-latex-module.xql";
import module namespace pm-teipublisher-epub="http://www.tei-c.org/pm/models/teipublisher/epub/module" at "../transform/teipublisher-epub-module.xql";
import module namespace pm-teipublisher-fo="http://www.tei-c.org/pm/models/teipublisher/fo/module" at "../transform/teipublisher-fo-module.xql";
import module namespace pm-dta-web="http://www.tei-c.org/pm/models/dta/web/module" at "../transform/dta-web-module.xql";
import module namespace pm-dta-print="http://www.tei-c.org/pm/models/dta/print/module" at "../transform/dta-print-module.xql";
import module namespace pm-dta-latex="http://www.tei-c.org/pm/models/dta/latex/module" at "../transform/dta-latex-module.xql";
import module namespace pm-dta-epub="http://www.tei-c.org/pm/models/dta/epub/module" at "../transform/dta-epub-module.xql";
import module namespace pm-dta-fo="http://www.tei-c.org/pm/models/dta/fo/module" at "../transform/dta-fo-module.xql";

declare variable $pm-config:web-transform := function($xml as node()*, $parameters as map(*)?, $odd as xs:string?) {
    switch ($odd)
    case "about.odd" return pm-about-web:transform($xml, $parameters)
case "moore.odd" return pm-moore-web:transform($xml, $parameters)
case "teipublisher.odd" return pm-teipublisher-web:transform($xml, $parameters)
case "dta.odd" return pm-dta-web:transform($xml, $parameters)
    default return pm-moore-web:transform($xml, $parameters)
            
    
};
            


declare variable $pm-config:print-transform := function($xml as node()*, $parameters as map(*)?, $odd as xs:string?) {
    switch ($odd)
    case "moore.odd" return pm-moore-print:transform($xml, $parameters)
case "teipublisher.odd" return pm-teipublisher-print:transform($xml, $parameters)
case "dta.odd" return pm-dta-print:transform($xml, $parameters)
    default return pm-moore-print:transform($xml, $parameters)
            
    
};
            


declare variable $pm-config:latex-transform := function($xml as node()*, $parameters as map(*)?, $odd as xs:string?) {
    switch ($odd)
    case "moore.odd" return pm-moore-latex:transform($xml, $parameters)
case "teipublisher.odd" return pm-teipublisher-latex:transform($xml, $parameters)
case "dta.odd" return pm-dta-latex:transform($xml, $parameters)
    default return pm-moore-latex:transform($xml, $parameters)
            
    
};
            


declare variable $pm-config:epub-transform := function($xml as node()*, $parameters as map(*)?, $odd as xs:string?) {
    switch ($odd)
    case "moore.odd" return pm-moore-epub:transform($xml, $parameters)
case "teipublisher.odd" return pm-teipublisher-epub:transform($xml, $parameters)
case "dta.odd" return pm-dta-epub:transform($xml, $parameters)
    default return pm-moore-epub:transform($xml, $parameters)
            
    
};
            


declare variable $pm-config:fo-transform := function($xml as node()*, $parameters as map(*)?, $odd as xs:string?) {
    switch ($odd)
    case "moore.odd" return pm-moore-fo:transform($xml, $parameters)
case "teipublisher.odd" return pm-teipublisher-fo:transform($xml, $parameters)
case "dta.odd" return pm-dta-fo:transform($xml, $parameters)
    default return pm-moore-fo:transform($xml, $parameters)
            
    
};
            


declare variable $pm-config:tei-transform := function($xml as node()*, $parameters as map(*)?, $odd as xs:string?) {
    error(QName("http://www.tei-c.org/tei-simple/pm-config", "error"), "No default ODD found for output mode tei")
    
};
            
    