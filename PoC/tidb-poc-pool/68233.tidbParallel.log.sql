select  
  ref_6.xxxxxxxx as c0
from 
  students as ref_0
          inner join students as ref_1
          on (ref_0.student_id3 = ref_1.student_id )
        right join students3 as ref_2
            inner join students3 as ref_3
              inner join students as ref_4
              on (ref_4.student_id3 ||
-- 1215828993
 ref_3.ttt)
            on (68 XOR
-- 1983228458
 ref_4.student_id3)
          right join students as ref_5
          on (ref_4.student_id3 = ref_5.student_id )
        on (ref_1.student_id3 = ref_5.student_id )
      left join students3 as ref_6
        inner join students3 as ref_7
        on (ref_6.student_id4 LIKE
-- 1455590964
 ref_7.xxxxxxxx)
      on ((1<>1))
    left join (select  
            ref_8.student_id as c0, 
            ref_8.student_id as c1, 
            ref_8.student_id2 as c2, 
            ref_8.student_id2 as c3, 
            ref_8.student_id2 as c4, 
            ref_8.student_id3 as c5, 
            6 as c6, 
            ref_8.student_id as c7
          from 
            students as ref_8
          where (1=1)) as subq_0
      left join (select  
            ref_9.xxxxxxxx as c0, 
            ref_9.student_id4 as c1
          from 
            students3 as ref_9
                left join students3 as ref_10
                on (ref_9.ttt = ref_10.ttt )
              inner join students as ref_11
              on (((1=1)) 
                  and ((ref_9.ttt XOR
-- 1745790417
 ref_11.student_id3) 
                    and ((1=1))))
          where EXISTS (
            select  
                ref_11.student_id3 as c0, 
                ref_9.ttt as c1
              from 
                students as ref_12
              where 2 is not NULL)) as subq_1
      on (subq_0.c6 = subq_1.c1 )
    on (ref_0.student_id is NULL)
where VALUES
-- 782630773
(
    ref_6.ttt) !=
-- 1957747793
 ref_1.student_id2