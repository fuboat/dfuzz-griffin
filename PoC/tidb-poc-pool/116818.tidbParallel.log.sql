select  
  subq_1.c1 as c0
from 
  (select  
        71 as c0, 
        subq_0.c4 as c1, 
        ref_3.xxxxxxxx as c2
      from 
        (select  
                ref_0.student_id as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id3 as c3, 
                ref_0.student_id3 as c4, 
                ref_0.student_id as c5
              from 
                students as ref_0
              where (ref_0.student_id3 &&
-- 362740180
 null) 
                or ((select ttt from students3)
                     AND
-- 1021697246
 50)) as subq_0
          inner join students as ref_1
            left join students as ref_2
                inner join students3 as ref_3
                on (EXISTS (
                    select  
                        ref_4.ttt as c0, 
                        ref_4.ttt as c1, 
                        ref_4.xxxxxxxx as c2, 
                        ref_3.ttt as c3, 
                        ref_2.student_id2 as c4, 
                        ref_2.student_id2 as c5, 
                        ref_4.xxxxxxxx as c6, 
                        ref_4.xxxxxxxx as c7
                      from 
                        students3 as ref_4
                      where ((1<>1)) 
                        and ((1<>1))))
              right join students3 as ref_5
              on ((ref_2.student_id3 is not NULL) 
                  or (ref_2.student_id2 <
-- 145142792
 ref_3.xxxxxxxx))
            on (((1=1)) 
                or (ref_3.ttt *
-- 972929446
 99))
          on (subq_0.c3 = ref_1.student_id )
      where VALUES
-- 2114598437
(
          ref_5.xxxxxxxx) !=
-- 865543722
 ref_5.xxxxxxxx) as subq_1
where (case when subq_1.c1 ||
-- 419037682
 subq_1.c2 then case when subq_1.c0 is not NULL then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when subq_1.c0 is not NULL then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
       <=
-- 281887950
 subq_1.c2) 
  and (subq_1.c2 is NULL)