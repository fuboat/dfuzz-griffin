select  
  ref_3.student_id3 as c0, 
  ST_MLineFromWKB
-- 406090632
(
    ref_2.student_id4,
    ref_2.xxxxxxxx) as c1, 
  subq_0.c1 as c2
from 
  students3 as ref_0
          right join students as ref_1
          on (ref_0.student_id4 = ref_1.student_id )
        inner join students3 as ref_2
        on (ref_1.student_id2 = ref_2.student_id4 )
      left join students as ref_3
        left join (select  
              ref_4.student_id as c0, 
              ref_4.student_id as c1
            from 
              students as ref_4
            where (select ttt from students3)
                 OR
-- 1212313108
 (select xxxxxxxx from students3)
                ) as subq_0
        on (ref_3.student_id !=
-- 522026658
 ref_3.student_id2)
      on (subq_0.c1 is NULL)
    right join (select  
          45 as c0, 
          67 as c1, 
          subq_1.c1 as c2, 
          subq_1.c0 as c3, 
          subq_1.c1 as c4, 
          64 as c5, 
          subq_1.c2 as c6, 
          subq_1.c0 as c7, 
          subq_1.c2 as c8, 
          case when EXISTS (
              select  
                  subq_1.c2 as c0, 
                  subq_1.c2 as c1, 
                  ref_6.student_id as c2
                from 
                  students as ref_6
                where null |
-- 818001815
 ref_6.student_id) then (select student_id3 from students)
               else (select student_id3 from students)
               end
             as c9, 
          subq_1.c2 as c10
        from 
          (select  
                ref_5.ttt as c0, 
                ref_5.ttt as c1, 
                (select ttt from students3)
                   as c2
              from 
                students3 as ref_5
              where (ref_5.xxxxxxxx >
-- 2145909828
 ref_5.ttt) 
                and (ref_5.ttt is NULL)) as subq_1
        where subq_1.c2 is not NULL) as subq_2
    on ((nullif(subq_2.c3,
            subq_2.c8) &&
-- 1980579123
 ref_3.student_id) 
        or ((((ref_1.student_id3 OR
-- 2136726230
 ref_2.ttt) 
              or ((subq_2.c2 AND
-- 440954108
 subq_2.c4) 
                or (subq_0.c1 |
-- 88792900
 ref_0.xxxxxxxx))) 
            or (ref_1.student_id3 AND
-- 668513279
 subq_2.c2)) 
          or (((1=1)) 
            or (null >
-- 1918140462
 ref_1.student_id3))))
where ((1<>1)) 
  and (ref_1.student_id is NULL)