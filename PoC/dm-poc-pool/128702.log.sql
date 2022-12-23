WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7, 
    case when subq_0.c0 >=
-- 1825680229
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
       as c8, 
    subq_0.c0 as c9, 
    43 as c10
  from 
    (select  
          ref_0.student_id as c0
        from 
          students as ref_0
        where cast(null as DOUBLE) LIKE
-- 126769166
 cast(null as TEXT)) as subq_0
  where EXISTS (
    select  
        cast(nullif(subq_1.c0,
          (select student_id from students)
            ) as DOUBLE) as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2
      from 
        (select  
              subq_0.c0 as c0
            from 
              students as ref_1
            where (1<>1)) as subq_1
      where (1<>1))), 

jennifer_1 AS (select  
    case when subq_2.c0 MOD
-- 1016300961
 case when (select student_id2 from students)
               LIKE
-- 1336720835
 subq_2.c0 then subq_2.c0 else subq_2.c0 end
           then subq_2.c0 else subq_2.c0 end
       as c0, 
    subq_2.c0 as c1, 
    (select student_id from students)
       as c2
  from 
    (select  
          case when ((1<>1)) 
              or ((ref_2.student_id2 LIKE
-- 1404678859
 ref_2.student_id2) 
                or (EXISTS (
                  select  
                      ref_3.student_id2 as c0, 
                      ref_3.student_id as c1
                    from 
                      students as ref_3
                    where ref_3.student_id2 LIKE
-- 1336720835
 ref_3.student_id))) then ref_2.student_id else ref_2.student_id end
             as c0
        from 
          students as ref_2
        where ref_2.student_id !=
-- 545089965
 cast(null as DOUBLE)) as subq_2
  where subq_2.c0 <>
-- 1704858606
 case when (subq_2.c0 is NULL) 
        or ((EXISTS (
            select  
                subq_2.c0 as c0, 
                subq_2.c0 as c1
              from 
                students as ref_4
              where subq_2.c0 LIKE
-- 604209675
 (select student_id from students)
                  )) 
          or (subq_2.c0 is NULL)) then subq_2.c0 else subq_2.c0 end
      )
select  
    subq_4.c2 as c0
  from 
    (select  
          (select student_id from students)
             as c0, 
          86 as c1, 
          subq_3.c2 as c2
        from 
          (select  
                ref_5.c2 as c0, 
                ref_5.c2 as c1, 
                ref_6.c1 as c2, 
                (select student_id2 from students)
                   as c3
              from 
                jennifer_1 as ref_5
                  inner join jennifer_1 as ref_6
                  on (cast(null as DOUBLE) =
-- 303256490
 ref_6.c0)
              where (1<>1)) as subq_3
        where subq_3.c0 =
-- 303256490
 subq_3.c2) as subq_4
  where (subq_4.c2 =
-- 303256490
 subq_4.c2) 
    or (subq_4.c0 LIKE
-- 604209675
 subq_4.c0)
