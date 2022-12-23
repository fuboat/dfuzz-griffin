select  
  subq_0.c1 as c0
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_1.ttt as c1, 
        ref_2.student_id2 as c2
      from 
        students3 as ref_0
              inner join students3 as ref_1
              on (((1<>1)) 
                  and (ref_0.student_id4 >=
-- 1872469679
 ref_1.ttt))
            right join students as ref_2
            on ((ref_0.xxxxxxxx MOD
-- 1368676368
 null) 
                or (ref_0.ttt <>
-- 1780345318
 ref_2.student_id3))
          right join students as ref_3
            left join students3 as ref_4
              inner join students3 as ref_5
              on (ref_4.student_id4 = ref_5.student_id4 )
            on (ref_3.student_id3 ^
-- 434614255
 (select ttt from students3)
                  )
          on (EXISTS (
              select  
                  ref_1.xxxxxxxx as c0, 
                  39 as c1, 
                  49 as c2, 
                  ref_6.student_id as c3, 
                  17 as c4, 
                  ref_1.xxxxxxxx as c5, 
                  ref_5.xxxxxxxx as c6, 
                  ref_6.student_id as c7, 
                  ref_3.student_id2 as c8, 
                  ref_5.student_id4 as c9, 
                  ref_2.student_id3 as c10, 
                  ref_2.student_id as c11, 
                  ref_4.student_id4 as c12, 
                  ref_0.student_id4 as c13, 
                  ref_0.ttt as c14, 
                  ref_4.xxxxxxxx as c15
                from 
                  students as ref_6
                where 97 is not NULL))
      where ref_2.student_id2 is NULL) as subq_0
where case when case when subq_0.c1 AND
-- 1612595853
 subq_0.c0 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         ||
-- 1576223060
 subq_0.c1 then case when subq_0.c2 is NULL then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       else case when subq_0.c2 is NULL then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       end
     LIKE
-- 1143932915
 VALUES
-- 383986452
(
    subq_0.c0)