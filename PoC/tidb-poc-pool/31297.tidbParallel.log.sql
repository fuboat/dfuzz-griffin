select  
  subq_0.c1 as c0, 
  case when case when EXISTS (
          select  
              ref_11.student_id3 as c0
            from 
              students as ref_11
            where ref_11.student_id3 is NULL) then coalesce(null,
          coalesce((select xxxxxxxx from students3)
              ,
            null)) else coalesce(null,
          coalesce((select xxxxxxxx from students3)
              ,
            null)) end
         %
-- 690403859
 nullif((select student_id from students)
          ,
        59) then subq_0.c2 else subq_0.c2 end
     as c1, 
  subq_0.c1 as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4
from 
  (select  
        ref_3.student_id2 as c0, 
        ref_2.student_id2 as c1, 
        ref_5.student_id4 as c2
      from 
        students as ref_0
              left join students as ref_1
              on ((ref_0.student_id &&
-- 726973027
 null) 
                  and ((select xxxxxxxx from students3)
                       >=
-- 2039164108
 81))
            inner join students as ref_2
              left join students as ref_3
              on ((select xxxxxxxx from students3)
                     <
-- 1194147127
 ref_3.student_id)
            on (ref_1.student_id = ref_3.student_id )
          inner join students as ref_4
              inner join students3 as ref_5
              on ((1<>1))
            right join students as ref_6
                inner join students as ref_7
                on ((select ttt from students3)
                       >
-- 1813977021
 ref_6.student_id3)
              left join students as ref_8
                inner join students as ref_9
                  right join students3 as ref_10
                  on (ref_9.student_id2 <=
-- 2010275061
 ref_10.xxxxxxxx)
                on (ref_8.student_id is not NULL)
              on (ref_7.student_id3 = ref_8.student_id )
            on (ref_4.student_id3 <>
-- 597577926
 ref_9.student_id2)
          on (ref_5.xxxxxxxx *
-- 164116154
 ref_5.xxxxxxxx)
      where ref_0.student_id is not NULL) as subq_0
where (VALUES
-- 1274239761
(
      subq_0.c1) LIKE
-- 1625679695
 subq_0.c0) 
  or ((1=1))