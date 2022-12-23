select  
  ref_13.student_id2 as c0, 
  case when EXISTS (
      select  
          ref_3.student_id3 as c0, 
          ref_9.xxxxxxxx as c1, 
          ref_3.student_id2 as c2, 
          ref_13.student_id3 as c3, 
          ref_6.student_id4 as c4, 
          84 as c5, 
          ref_14.xxxxxxxx as c6, 
          ref_10.ttt as c7, 
          ref_8.ttt as c8, 
          ref_9.xxxxxxxx as c9, 
          ref_8.student_id4 as c10
        from 
          students3 as ref_14
        where ref_9.student_id4 &&
-- 1166024100
 ref_10.xxxxxxxx) then ref_8.ttt else ref_8.ttt end
     as c1, 
  REPEAT
-- 1668924221
(
    ref_9.ttt,
    ref_10.ttt) as c2, 
  ref_7.student_id3 as c3
from 
  students3 as ref_0
    left join students3 as ref_1
            right join students as ref_2
                inner join students as ref_3
                on (EXISTS (
                    select  
                        ref_3.student_id as c0, 
                        ref_3.student_id as c1, 
                        ref_3.student_id as c2, 
                        ref_2.student_id as c3, 
                        ref_4.student_id3 as c4, 
                        ref_2.student_id as c5
                      from 
                        students as ref_4
                      where (select ttt from students3)
                           AND
-- 649826567
 null))
              left join students as ref_5
              on (ref_2.student_id is not NULL)
            on (ref_1.student_id4 = ref_3.student_id )
          inner join students3 as ref_6
          on (ref_1.xxxxxxxx /
-- 1673155181
 ref_1.xxxxxxxx)
        inner join students as ref_7
          inner join students3 as ref_8
              left join students3 as ref_9
              on (ref_9.ttt AND
-- 649826567
 ref_8.xxxxxxxx)
            inner join students3 as ref_10
            on ((1=1))
          on (ref_7.student_id3 =
-- 2009589844
 ref_9.student_id4)
        on (ref_2.student_id2 LIKE
-- 1326254146
 ref_5.student_id2)
      left join students3 as ref_11
          inner join students as ref_12
          on (ref_11.student_id4 = ref_12.student_id )
        inner join students as ref_13
        on (ref_11.student_id4 <=
-- 687579920
 ref_11.ttt)
      on (ref_12.student_id3 <=
-- 687579920
 case when 78 is NULL then ref_8.ttt else ref_8.ttt end
            )
    on ((select ttt from students3)
           ||
-- 942232734
 ref_5.student_id2)
where (VALUES
-- 529950122
(
      ref_6.xxxxxxxx) XOR
-- 1351049773
 case when ref_10.xxxxxxxx &&
-- 674087531
 ref_9.ttt then (select ttt from students3)
         else (select ttt from students3)
         end
      ) 
  and ((select xxxxxxxx from students3)
       *
-- 1307347180
 ref_1.ttt)