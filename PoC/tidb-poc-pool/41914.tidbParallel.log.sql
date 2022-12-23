select  
  subq_0.c2 as c0
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_1.student_id3 as c1, 
        ref_3.student_id as c2
      from 
        students as ref_0
            right join students as ref_1
              right join students as ref_2
              on (((1=1)) 
                  and ((select xxxxxxxx from students3)
                       <
-- 889023311
 (select xxxxxxxx from students3)
                      ))
            on (ref_0.student_id3 = ref_1.student_id )
          right join students as ref_3
          on (ref_2.student_id is not NULL)
      where (((EXISTS (
              select  
                  ref_4.ttt as c0, 
                  ref_0.student_id as c1, 
                  (select student_id2 from students)
                     as c2
                from 
                  students3 as ref_4
                where (ref_4.xxxxxxxx <=
-- 2113903881
 ref_3.student_id3) 
                  and (ref_2.student_id3 <
-- 740759355
 null))) 
            or (ref_3.student_id3 is not NULL)) 
          or (ref_2.student_id2 MOD
-- 1877565100
 null)) 
        or (EXISTS (
          select  
              (select xxxxxxxx from students3)
                 as c0, 
              ref_5.ttt as c1, 
              ref_0.student_id as c2, 
              23 as c3
            from 
              students3 as ref_5
            where ref_5.student_id4 is not NULL))) as subq_0
where VALUES
-- 6555366
(
    subq_0.c0) ||
-- 431530126
 nullif(subq_0.c0,
    coalesce(subq_0.c1,
      subq_0.c2))