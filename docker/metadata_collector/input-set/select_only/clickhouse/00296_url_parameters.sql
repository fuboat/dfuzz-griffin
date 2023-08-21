SELECT
    extractURLParameters('http://bigmir.net/?a=b&c=d'),
    extractURLParameters('http://bigmir.net/?a=b&c=d
    extractURLParameters('http://bigmir.net/?a&c=d
    extractURLParameters('http://bigmir.net/?a=b&c=d
    extractURLParameters('http://bigmir.net/?a=b&c=d
    extractURLParameters('http://bigmir.net/?a=b&c=d
    extractURLParameters('http://bigmir.net/?a=b&c=d
    extractURLParameters('//bigmir.net/?a=b&c=d'),
    extractURLParameters('//bigmir.net/?a=b&c=d
    extractURLParameters('//bigmir.net/?a&c=d
    extractURLParameters('//bigmir.net/?a=b&c=d
    extractURLParameters('//bigmir.net/?a=b&c=d
    extractURLParameters('//bigmir.net/?a=b&c=d
    extractURLParameters('//bigmir.net/?a=b&c=d

SELECT
    extractURLParameterNames('http://bigmir.net/?a=b&c=d'),
    extractURLParameterNames('http://bigmir.net/?a=b&c=d
    extractURLParameterNames('http://bigmir.net/?a&c=d
    extractURLParameterNames('http://bigmir.net/?a=b&c=d
    extractURLParameterNames('http://bigmir.net/?a=b&c=d
    extractURLParameterNames('http://bigmir.net/?a=b&c=d
    extractURLParameterNames('http://bigmir.net/?a=b&c=d
    extractURLParameterNames('//bigmir.net/?a=b&c=d'),
    extractURLParameterNames('//bigmir.net/?a=b&c=d
    extractURLParameterNames('//bigmir.net/?a&c=d
    extractURLParameterNames('//bigmir.net/?a=b&c=d
    extractURLParameterNames('//bigmir.net/?a=b&c=d
    extractURLParameterNames('//bigmir.net/?a=b&c=d
    extractURLParameterNames('//bigmir.net/?a=b&c=d

SELECT
    extractURLParameter('http://bigmir.net/?a=b&c=d', 'a'),
    extractURLParameter('http://bigmir.net/?a=b&c=d', 'c'),
    extractURLParameter('http://bigmir.net/?a=b&c=d
    extractURLParameter('http://bigmir.net/?a&c=d
    extractURLParameter('http://bigmir.net/?a&c=d
    extractURLParameter('http://bigmir.net/?a&c=d
    extractURLParameter('http://bigmir.net/?a=b&c=d
    extractURLParameter('http://bigmir.net/?a=b&c=d
    extractURLParameter('http://bigmir.net/?a=b&c=d
    extractURLParameter('http://bigmir.net/?a=b&c=d
    extractURLParameter('http://bigmir.net/?a=b&c=d
    extractURLParameter('http://bigmir.net/?a=b&c=d
    extractURLParameter('http://bigmir.net/?a=b&c=d
    extractURLParameter('http://bigmir.net/?a=b&c=d
    extractURLParameter('http://bigmir.net/?a=b&c=d
    extractURLParameter('http://bigmir.net/?a=b&c=d
    extractURLParameter('//bigmir.net/?a=b&c=d', 'a'),
    extractURLParameter('//bigmir.net/?a=b&c=d', 'c'),
    extractURLParameter('//bigmir.net/?a=b&c=d
    extractURLParameter('//bigmir.net/?a&c=d
    extractURLParameter('//bigmir.net/?a&c=d
    extractURLParameter('//bigmir.net/?a&c=d
    extractURLParameter('//bigmir.net/?a=b&c=d
    extractURLParameter('//bigmir.net/?a=b&c=d
    extractURLParameter('//bigmir.net/?a=b&c=d
    extractURLParameter('//bigmir.net/?a=b&c=d
    extractURLParameter('//bigmir.net/?a=b&c=d
    extractURLParameter('//bigmir.net/?a=b&c=d
    extractURLParameter('//bigmir.net/?a=b&c=d
    extractURLParameter('//bigmir.net/?a=b&c=d
    extractURLParameter('//bigmir.net/?a=b&c=d
    extractURLParameter('//bigmir.net/?a=b&c=d

SELECT
    cutURLParameter('http://bigmir.net/?a=b&c=d', 'a'),
    cutURLParameter('http://bigmir.net/?a=b&c=d', 'c'),
    cutURLParameter('http://bigmir.net/?a=b&c=d
    cutURLParameter('http://bigmir.net/?a&c=d
    cutURLParameter('http://bigmir.net/?a&c=d
    cutURLParameter('http://bigmir.net/?a&c=d
    cutURLParameter('http://bigmir.net/?a=b&c=d
    cutURLParameter('http://bigmir.net/?a=b&c=d
    cutURLParameter('http://bigmir.net/?a=b&c=d
    cutURLParameter('http://bigmir.net/?a=b&c=d
    cutURLParameter('http://bigmir.net/?a=b&c=d
    cutURLParameter('http://bigmir.net/?a=b&c=d
    cutURLParameter('http://bigmir.net/?a=b&c=d
    cutURLParameter('http://bigmir.net/?a=b&c=d
    cutURLParameter('http://bigmir.net/?a=b&c=d
    cutURLParameter('http://bigmir.net/?a=b&c=d
    cutURLParameter('//bigmir.net/?a=b&c=d', 'a'),
    cutURLParameter('//bigmir.net/?a=b&c=d', 'c'),
    cutURLParameter('//bigmir.net/?a=b&c=d
    cutURLParameter('//bigmir.net/?a&c=d
    cutURLParameter('//bigmir.net/?a&c=d
    cutURLParameter('//bigmir.net/?a&c=d
    cutURLParameter('//bigmir.net/?a=b&c=d
    cutURLParameter('//bigmir.net/?a=b&c=d
    cutURLParameter('//bigmir.net/?a=b&c=d
    cutURLParameter('//bigmir.net/?a=b&c=d
    cutURLParameter('//bigmir.net/?a=b&c=d
    cutURLParameter('//bigmir.net/?a=b&c=d
    cutURLParameter('//bigmir.net/?a=b&c=d
    cutURLParameter('//bigmir.net/?a=b&c=d
    cutURLParameter('//bigmir.net/?a=b&c=d
    cutURLParameter('//bigmir.net/?a=b&c=d


SELECT
    extractURLParameters(materialize('http://bigmir.net/?a=b&c=d')),
    extractURLParameters(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameters(materialize('http://bigmir.net/?a&c=d
    extractURLParameters(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameters(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameters(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameters(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameters(materialize('//bigmir.net/?a=b&c=d')),
    extractURLParameters(materialize('//bigmir.net/?a=b&c=d
    extractURLParameters(materialize('//bigmir.net/?a&c=d
    extractURLParameters(materialize('//bigmir.net/?a=b&c=d
    extractURLParameters(materialize('//bigmir.net/?a=b&c=d
    extractURLParameters(materialize('//bigmir.net/?a=b&c=d
    extractURLParameters(materialize('//bigmir.net/?a=b&c=d

SELECT
    extractURLParameterNames(materialize('http://bigmir.net/?a=b&c=d')),
    extractURLParameterNames(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameterNames(materialize('http://bigmir.net/?a&c=d
    extractURLParameterNames(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameterNames(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameterNames(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameterNames(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameterNames(materialize('//bigmir.net/?a=b&c=d')),
    extractURLParameterNames(materialize('//bigmir.net/?a=b&c=d
    extractURLParameterNames(materialize('//bigmir.net/?a&c=d
    extractURLParameterNames(materialize('//bigmir.net/?a=b&c=d
    extractURLParameterNames(materialize('//bigmir.net/?a=b&c=d
    extractURLParameterNames(materialize('//bigmir.net/?a=b&c=d
    extractURLParameterNames(materialize('//bigmir.net/?a=b&c=d

SELECT
    extractURLParameter(materialize('http://bigmir.net/?a=b&c=d'), 'a'),
    extractURLParameter(materialize('http://bigmir.net/?a=b&c=d'), 'c'),
    extractURLParameter(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameter(materialize('http://bigmir.net/?a&c=d
    extractURLParameter(materialize('http://bigmir.net/?a&c=d
    extractURLParameter(materialize('http://bigmir.net/?a&c=d
    extractURLParameter(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameter(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameter(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameter(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameter(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameter(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameter(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameter(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameter(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameter(materialize('http://bigmir.net/?a=b&c=d
    extractURLParameter(materialize('//bigmir.net/?a=b&c=d'), 'a'),
    extractURLParameter(materialize('//bigmir.net/?a=b&c=d'), 'c'),
    extractURLParameter(materialize('//bigmir.net/?a=b&c=d
    extractURLParameter(materialize('//bigmir.net/?a&c=d
    extractURLParameter(materialize('//bigmir.net/?a&c=d
    extractURLParameter(materialize('//bigmir.net/?a&c=d
    extractURLParameter(materialize('//bigmir.net/?a=b&c=d
    extractURLParameter(materialize('//bigmir.net/?a=b&c=d
    extractURLParameter(materialize('//bigmir.net/?a=b&c=d
    extractURLParameter(materialize('//bigmir.net/?a=b&c=d
    extractURLParameter(materialize('//bigmir.net/?a=b&c=d
    extractURLParameter(materialize('//bigmir.net/?a=b&c=d
    extractURLParameter(materialize('//bigmir.net/?a=b&c=d
    extractURLParameter(materialize('//bigmir.net/?a=b&c=d
    extractURLParameter(materialize('//bigmir.net/?a=b&c=d
    extractURLParameter(materialize('//bigmir.net/?a=b&c=d

SELECT
    cutURLParameter(materialize('http://bigmir.net/?a=b&c=d'), 'a'),
    cutURLParameter(materialize('http://bigmir.net/?a=b&c=d'), 'c'),
    cutURLParameter(materialize('http://bigmir.net/?a=b&c=d
    cutURLParameter(materialize('http://bigmir.net/?a&c=d
    cutURLParameter(materialize('http://bigmir.net/?a&c=d
    cutURLParameter(materialize('http://bigmir.net/?a&c=d
    cutURLParameter(materialize('http://bigmir.net/?a=b&c=d
    cutURLParameter(materialize('http://bigmir.net/?a=b&c=d
    cutURLParameter(materialize('http://bigmir.net/?a=b&c=d
    cutURLParameter(materialize('http://bigmir.net/?a=b&c=d
    cutURLParameter(materialize('http://bigmir.net/?a=b&c=d
    cutURLParameter(materialize('http://bigmir.net/?a=b&c=d
    cutURLParameter(materialize('http://bigmir.net/?a=b&c=d
    cutURLParameter(materialize('http://bigmir.net/?a=b&c=d
    cutURLParameter(materialize('http://bigmir.net/?a=b&c=d
    cutURLParameter(materialize('http://bigmir.net/?a=b&c=d
    cutURLParameter(materialize('//bigmir.net/?a=b&c=d'), 'a'),
    cutURLParameter(materialize('//bigmir.net/?a=b&c=d'), 'c'),
    cutURLParameter(materialize('//bigmir.net/?a=b&c=d
    cutURLParameter(materialize('//bigmir.net/?a&c=d
    cutURLParameter(materialize('//bigmir.net/?a&c=d
    cutURLParameter(materialize('//bigmir.net/?a&c=d
    cutURLParameter(materialize('//bigmir.net/?a=b&c=d
    cutURLParameter(materialize('//bigmir.net/?a=b&c=d
    cutURLParameter(materialize('//bigmir.net/?a=b&c=d
    cutURLParameter(materialize('//bigmir.net/?a=b&c=d
    cutURLParameter(materialize('//bigmir.net/?a=b&c=d
    cutURLParameter(materialize('//bigmir.net/?a=b&c=d
    cutURLParameter(materialize('//bigmir.net/?a=b&c=d
    cutURLParameter(materialize('//bigmir.net/?a=b&c=d
    cutURLParameter(materialize('//bigmir.net/?a=b&c=d
    cutURLParameter(materialize('//bigmir.net/?a=b&c=d
 