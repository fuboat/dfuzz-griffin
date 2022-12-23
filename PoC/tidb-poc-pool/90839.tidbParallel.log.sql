select  
  (select student_id from students)
     as c0, 
  subq_0.c1 as c1, 
  32 as c2
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          28 as c2
        from 
          students as ref_0
        where ref_0.student_id is NULL) as subq_0
    right join (select  
          ref_2.student_id3 as c0, 
          case when EXISTS (
              select  
                  ref_3.student_id as c0, 
                  ref_3.student_id as c1, 
                  ref_1.ttt as c2
                from 
                  students as ref_3
                where (ref_1.student_id4 |
-- 1392740049
 ref_1.xxxxxxxx) 
                  and (EXISTS (
                    select  
                        ref_4.ttt as c0, 
                        ref_1.student_id4 as c1, 
                        ref_4.xxxxxxxx as c2, 
                        ref_2.student_id2 as c3, 
                        ref_4.student_id4 as c4
                      from 
                        students3 as ref_4
                      where ref_1.ttt <
-- 706043324
 ref_4.ttt))) then ref_2.student_id3 else ref_2.student_id3 end
             as c1, 
          ref_1.ttt as c2
        from 
          students3 as ref_1
            inner join students as ref_2
            on ((((1<>1)) 
                  or (ref_2.student_id MOD
-- 1276673168
 ref_2.student_id)) 
                or ((ref_1.xxxxxxxx <>
-- 1065103348
 ref_1.ttt) 
                  and (ref_2.student_id is not NULL)))
        where ref_1.ttt ||
-- 1124311574
 ref_2.student_id2) as subq_1
    on ((select student_id4 from students3)
           is not NULL)
where ((subq_0.c2 <=
-- 1143408282
 subq_1.c2) 
    or (compress
-- 98760957
(
        (select xxxxxxxx from students3)
          ) %
-- 511702305
 TIME_FORMAT
-- 353828929
(
        null,
        VALUES
-- 998171884
(
          subq_0.c2)))) 
  or (case when (1=1) then coalesce(null,
        (select xxxxxxxx from students3)
          ) else coalesce(null,
        (select xxxxxxxx from students3)
          ) end
       XOR
-- 553160358
 null)