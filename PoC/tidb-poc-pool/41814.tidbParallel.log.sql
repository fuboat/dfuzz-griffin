WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    case when (null &
-- 1975960378
 subq_0.c3) 
        or (subq_0.c0 *
-- 1117142618
 (select ttt from students3)
            ) then BIN
-- 978587665
(
        case when EXISTS (
            select  
                ref_4.ttt as c0, 
                ref_4.xxxxxxxx as c1, 
                subq_0.c1 as c2, 
                subq_1.c3 as c3, 
                subq_1.c1 as c4, 
                subq_0.c1 as c5, 
                subq_1.c0 as c6, 
                ref_4.xxxxxxxx as c7, 
                subq_0.c2 as c8, 
                subq_1.c1 as c9, 
                ref_4.ttt as c10, 
                subq_0.c3 as c11, 
                ref_4.student_id4 as c12, 
                subq_0.c0 as c13, 
                subq_0.c0 as c14, 
                ref_4.xxxxxxxx as c15
              from 
                students3 as ref_4
              where 82 is not NULL) then (select ttt from students3)
             else (select ttt from students3)
             end
          ) else BIN
-- 978587665
(
        case when EXISTS (
            select  
                ref_4.ttt as c0, 
                ref_4.xxxxxxxx as c1, 
                subq_0.c1 as c2, 
                subq_1.c3 as c3, 
                subq_1.c1 as c4, 
                subq_0.c1 as c5, 
                subq_1.c0 as c6, 
                ref_4.xxxxxxxx as c7, 
                subq_0.c2 as c8, 
                subq_1.c1 as c9, 
                ref_4.ttt as c10, 
                subq_0.c3 as c11, 
                ref_4.student_id4 as c12, 
                subq_0.c0 as c13, 
                subq_0.c0 as c14, 
                ref_4.xxxxxxxx as c15
              from 
                students3 as ref_4
              where 82 is not NULL) then (select ttt from students3)
             else (select ttt from students3)
             end
          ) end
       as c1, 
    subq_1.c3 as c2, 
    subq_0.c3 as c3
  from 
    (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id as c2, 
            ref_2.xxxxxxxx as c3
          from 
            students as ref_0
              left join students3 as ref_1
                right join students3 as ref_2
                on (ref_2.xxxxxxxx <=
-- 707900973
 ref_2.student_id4)
              on (ref_2.student_id4 is NULL)
          where ref_2.student_id4 &&
-- 1947346619
 ref_1.ttt) as subq_0
      right join (select  
            ref_3.student_id3 as c0, 
            ref_3.student_id2 as c1, 
            ref_3.student_id as c2, 
            ref_3.student_id2 as c3
          from 
            students as ref_3
          where (select ttt from students3)
               ||
-- 1421186593
 null) as subq_1
      on ((subq_1.c3 >
-- 1682085273
 subq_0.c2) 
          and ((subq_0.c3 XOR
-- 712633417
 subq_0.c0) 
            and ((1<>1))))
  where subq_0.c1 is NULL)
select  
    subq_2.c1 as c0, 
    subq_2.c4 as c1
  from 
    (select  
          ref_6.c2 as c0, 
          ref_6.c0 as c1, 
          ref_6.c3 as c2, 
          (select student_id from students)
             as c3, 
          ref_5.student_id3 as c4, 
          (select xxxxxxxx from students3)
             as c5
        from 
          students as ref_5
            inner join jennifer_0 as ref_6
            on (ref_6.c2 &
-- 1918502651
 ref_6.c0)
        where ((ref_6.c0 is not NULL) 
            and (ref_6.c3 >=
-- 739273303
 ref_6.c3)) 
          and (ref_6.c3 >
-- 648031326
 ref_6.c3)) as subq_2
  where (coalesce((select ttt from students3)
          ,
        coalesce(null,
          (select ttt from students3)
            )) <
-- 1504569917
 nullif(VALUES
-- 2070199088
(
          subq_2.c3),
        null)) 
    and (subq_2.c2 >=
-- 1775473788
 subq_2.c4)
