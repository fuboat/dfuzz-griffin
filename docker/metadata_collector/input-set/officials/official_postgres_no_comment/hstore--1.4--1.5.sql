


\echo Use "ALTER EXTENSION hstore UPDATE TO '1.5'" to load this file. \quit

ALTER OPERATOR 
       RESTRICT = scalarlesel,
       JOIN = scalarlejoinsel
);

ALTER OPERATOR 
       RESTRICT = scalargesel,
       JOIN = scalargejoinsel
);
