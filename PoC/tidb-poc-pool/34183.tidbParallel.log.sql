WITH 
jennifer_0 AS (select  
    VALUES
-- 1675439379
(
      subq_1.c7) as c0, 
    subq_1.c2 as c1, 
    subq_0.c2 as c2, 
    subq_1.c3 as c3, 
    subq_0.c0 as c4, 
    subq_0.c4 as c5
  from 
    (select  
            ref_0.student_id as c0, 
            ref_0.student_id3 as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id2 as c3, 
            ref_0.student_id3 as c4, 
            ref_0.student_id as c5, 
            ref_0.student_id as c6
          from 
            students as ref_0
          where (select ttt from students3)
               AND
-- 78012497
 null) as subq_0
      right join (select  
            ref_2.student_id4 as c0, 
            ref_2.student_id4 as c1, 
            ref_1.student_id3 as c2, 
            ref_2.ttt as c3, 
            ref_1.student_id3 as c4, 
            ref_1.student_id as c5, 
            ref_2.xxxxxxxx as c6, 
            ref_2.ttt as c7, 
            ref_1.student_id3 as c8
          from 
            students as ref_1
              left join students3 as ref_2
              on (ref_2.xxxxxxxx is NULL)
          where (ref_2.xxxxxxxx &&
-- 1572276965
 ref_1.student_id3) 
            or (ref_1.student_id is not NULL)) as subq_1
      on (case when subq_1.c7 ||
-- 765326717
 subq_1.c6 then subq_1.c6 else subq_1.c6 end
             |
-- 345367818
 subq_1.c3)
  where subq_1.c6 AND
-- 816504794
 subq_1.c7)
select  
    coalesce(case when subq_3.c0 is not NULL then subq_3.c1 else subq_3.c1 end
        ,
      69) as c0, 
    coalesce(subq_2.c2,
      subq_2.c2) as c1, 
    subq_3.c0 as c2, 
    subq_3.c1 as c3, 
    subq_2.c1 as c4, 
    subq_2.c2 as c5, 
    24 as c6, 
    subq_3.c0 as c7
  from 
    (select  
            ref_3.c2 as c0, 
            (select student_id2 from students)
               as c1, 
            ref_3.c0 as c2, 
            (select student_id2 from students)
               as c3, 
            ref_3.c4 as c4
          from 
            jennifer_0 as ref_3
          where (select xxxxxxxx from students3)
               <=
-- 707900973
 ref_3.c5) as subq_2
      right join (select  
            ref_8.c1 as c0, 
            ref_4.student_id3 as c1
          from 
            students as ref_4
                right join students as ref_5
                on ((select xxxxxxxx from students3)
                       |
-- 345367818
 (select ttt from students3)
                      )
              inner join students3 as ref_6
                right join students3 as ref_7
                  left join jennifer_0 as ref_8
                  on ((1=1))
                on (ref_6.xxxxxxxx is not NULL)
              on (ref_4.student_id2 = ref_8.c1 )
          where ref_8.c0 is NULL) as subq_3
      on (subq_2.c3 = subq_3.c0 )
  where subq_2.c0 is NULL
