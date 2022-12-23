WITH 
jennifer_0 AS (select  
    subq_0.c4 as c0, 
    subq_0.c0 as c1, 
    subq_1.c0 as c2, 
    (select student_id3 from students)
       as c3
  from 
    (select  
            ref_0.student_id as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id3 as c3, 
            ref_0.student_id as c4
          from 
            students as ref_0
          where null LIKE
-- 596465195
 null) as subq_0
      inner join (select  
            ref_1.student_id as c0, 
            ref_1.student_id2 as c1, 
            ref_2.student_id4 as c2
          from 
            students as ref_1
              inner join students3 as ref_2
              on ((1<>1))
          where ref_2.ttt LIKE
-- 1479250269
 ref_2.xxxxxxxx) as subq_1
      on (subq_1.c2 /
-- 1960539718
 (select ttt from students3)
            )
  where (select student_id4 from students3)
       OR
-- 1990185898
 case when null %
-- 687848099
 (select xxxxxxxx from students3)
           then (select ttt from students3)
         else (select ttt from students3)
         end
      )
select  
    subq_2.c2 as c0, 
    98 as c1, 
    subq_2.c2 as c2, 
    subq_2.c0 as c3, 
    64 as c4, 
    16 as c5, 
    33 as c6, 
    case when (subq_2.c1 is not NULL) 
        and (subq_2.c0 <>
-- 1522008328
 (select student_id from students)
            ) then subq_2.c3 else subq_2.c3 end
       as c7
  from 
    (select  
          VALUES
-- 5516073
(
            ref_6.ttt) as c0, 
          ref_3.student_id2 as c1, 
          ref_6.xxxxxxxx as c2, 
          ref_6.xxxxxxxx as c3, 
          ref_6.xxxxxxxx as c4, 
          ref_4.c3 as c5
        from 
          students as ref_3
                inner join jennifer_0 as ref_4
                on ((select ttt from students3)
                       MOD
-- 1873928187
 null)
              right join jennifer_0 as ref_5
              on ((((1=1)) 
                    or ((select student_id4 from students3)
                         is NULL)) 
                  or ((select xxxxxxxx from students3)
                       >=
-- 1681614270
 ref_5.c3))
            inner join students3 as ref_6
            on (ref_5.c3 is not NULL)
        where ref_6.student_id4 <
-- 1413510974
 ref_6.student_id4) as subq_2
  where (subq_2.c3 /
-- 1848022578
 (select student_id4 from students3)
        ) 
    or (((case when 75 /
-- 2086983807
 subq_2.c5 then subq_2.c0 else subq_2.c0 end
             |
-- 516889788
 subq_2.c4) 
        and (subq_2.c0 <=
-- 1640002429
 subq_2.c4)) 
      and (subq_2.c4 XOR
-- 1755649752
 subq_2.c5))
