select  
  subq_0.c17 as c0, 
  subq_0.c4 as c1
from 
  (select  
        (select student_id from students)
           as c0, 
        ref_3.student_id3 as c1, 
        case when ref_1.student_id3 /
-- 1239036029
 ref_0.ttt then ref_6.student_id4 else ref_6.student_id4 end
           as c2, 
        (select student_id2 from students)
           as c3, 
        VALUES
-- 782630773
(
          ref_6.ttt) as c4, 
        ref_7.student_id as c5, 
        ref_1.student_id3 as c6, 
        ref_7.student_id3 as c7, 
        ref_8.xxxxxxxx as c8, 
        ref_8.ttt as c9, 
        ref_0.ttt as c10, 
        ref_8.student_id4 as c11, 
        ref_2.xxxxxxxx as c12, 
        CHAR
-- 379366797
(
          ref_0.ttt,
          ref_7.student_id2) as c13, 
        ref_8.xxxxxxxx as c14, 
        ref_1.student_id2 as c15, 
        ref_7.student_id2 as c16, 
        ref_2.ttt as c17, 
        ref_4.student_id2 as c18, 
        ref_5.student_id3 as c19, 
        ref_4.student_id as c20, 
        ref_3.student_id2 as c21, 
        ref_8.xxxxxxxx as c22, 
        ref_6.student_id4 as c23, 
        ref_2.xxxxxxxx as c24, 
        ref_3.student_id2 as c25, 
        (select xxxxxxxx from students3)
           as c26, 
        ref_4.student_id3 as c27, 
        ref_3.student_id3 as c28
      from 
        students3 as ref_0
              left join students as ref_1
                left join students3 as ref_2
                on (23 |
-- 2033505236
 ref_2.xxxxxxxx)
              on (ref_2.xxxxxxxx <=
-- 7684930
 ref_0.xxxxxxxx)
            left join students as ref_3
                inner join students as ref_4
                on ((select student_id4 from students3)
                       is not NULL)
              inner join students as ref_5
              on ((select xxxxxxxx from students3)
                     &&
-- 1600028624
 (select xxxxxxxx from students3)
                    )
            on (ref_1.student_id = ref_5.student_id )
          right join students3 as ref_6
            inner join students as ref_7
              inner join students3 as ref_8
              on ((ref_8.xxxxxxxx MOD
-- 1665204916
 ref_7.student_id2) 
                  or (ref_8.ttt is NULL))
            on (null |
-- 1894519218
 ref_8.ttt)
          on (ref_3.student_id = ref_8.student_id4 )
      where ref_7.student_id2 XOR
-- 1930772757
 null) as subq_0
where case when (1<>1) then subq_0.c4 else subq_0.c4 end
     XOR
-- 941804289
 subq_0.c13